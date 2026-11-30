import 'dart:async';

import 'package:flutter/painting.dart';

import '../fishing/fishing_boat.dart';
import '../fishing/fishing_controller.dart';
import '../fishing/fishing_island.dart';
import '../fishing/fishing_player.dart';
import '../fishing/fishing_river.dart';
import 'fishing_boat_rides.dart';
import 'fishing_peer.dart';
import 'fishing_world.dart';

/// Adapts confirmed network seats to the existing local crew and controller.
class FishingBoatRideController {
  FishingBoatRideController(this.controller, this.world);
  final FishingController controller;
  final FishingWorld world;
  FishingRiverRound get river => controller.river;
  FishingBoatRide? _riding;
  FishingBoat? _personalBoat;
  bool _syncing = false;
  final _members = <String, FishingPlayerState>{};
  Set<String> get localCrew => {
        if (_riding != null && (!_drivingShared || _ownerSeated))
          _riding!.driver,
        if (world.rides.ownPassenger case final ride?) ride.passenger,
      };
  bool get sharing => _riding != null || world.rides.ownPassenger != null;
  String? get candidate {
    if (!world.online ||
        sharing ||
        !controller.canSail ||
        river.island.ashore ||
        river.cabin.inside ||
        river.cave.inside) {
      return null;
    }
    String? best;
    var distance = 220.0;
    final occupied = {for (final r in world.rides.active) r.driver};
    for (final peer in world.peers.values) {
      if (peer.connection == null ||
          peer.target.boat != FishingBoat.swan ||
          occupied.contains(peer.uid)) {
        continue;
      }
      // A passenger's duplicated presence is not another available boat.
      if (world.rides.active.any((r) => r.passenger == peer.uid)) continue;
      final d = (peer.boatPosition - controller.angler).distance;
      if (d < distance) {
        best = peer.uid;
        distance = d;
      }
    }
    return best;
  }

  Future<bool> board(String uid) async {
    if (sharing || !controller.canSail) return false;
    final peer = world.peers[uid];
    if (peer == null ||
        peer.connection == null ||
        (peer.target.boatPosition - controller.angler).distance > 220) {
      return false;
    }
    controller.cancelNavigation();
    controller.hideFish();
    final result = await world.rides.board(uid, peer.connection!);
    if (result) sync();
    return result;
  }

  String? boatAt(Offset screen) {
    final uid = candidate;
    if (uid == null) return null;
    final peer = world.peers[uid]!;
    return (river.toWorld(screen) - peer.boatPosition).distance <= 90
        ? uid
        : null;
  }

  void _clearCrew() {
    for (final member
        in river.crew.seats.whereType<FishingPlayerState>().toList()) {
      river.crew.leave(member.id);
    }
    river.crew.board(controller.player);
    _members.clear();
  }

  FishingPlayerState _member(
      String uid, FishingPeerSnapshot state, FishingPeer? peer) {
    final member =
        _members.putIfAbsent(uid, () => FishingPlayerState(id: 'online:$uid'));
    member.cat = state.cat;
    member.facingRight = state.facingRight;
    member.pose = peer?.pose ?? state.pose;
    return member;
  }

  /// Guest drives the swan while its owner is ashore / indoors.
  bool _drivingShared = false;

  /// While the guest drives: the owner came back and sits in the rear seat.
  bool _ownerSeated = false;

  /// Owner side: the swan is lent to the guest while the owner is away.
  bool _lent = false;

  /// Where the owner parked before lending; a far-away swan returns here.
  Offset? _homeSpot;

  /// A returning owner only joins the guest when the swan is this close to
  /// where it was parked; farther away the owner calls it back.
  static const _joinReach = 250.0;

  void sync({bool latest = false}) {
    if (_syncing) return;
    _syncing = true;
    try {
      final seats = world.rides;
      final ride = seats.passengerRide;
      final away =
          river.island.ashore || river.cabin.inside || river.cave.inside;
      if (ride != null &&
          world.online &&
          !away &&
          seats.contains(ride) &&
          seats.isActive(ride)) {
        if (_riding?.path != ride.path) {
          _personalBoat = river.boatStyle;
          controller.cancelCast();
          river.stop();
          river.chasing = false;
          river.steering = Offset.zero;
          _clearCrew();
          river.crew.leave(controller.player.id);
          river.boatStyle = FishingBoat.swan;
          _riding = ride;
          _drivingShared = false;
          _ownerSeated = false;
        }
        final peer = world.peers[ride.driver];
        final state = world.snapshotFor(ride.driver, ride.driverConnection)!;
        if (state.location != FishingPlayerLocation.water ||
            state.display['seated'] == true) {
          // The owner got off (or came back and sat behind): the guest keeps
          // the helm of the same swan.
          if (!_drivingShared) {
            _drivingShared = true;
            controller.cancelCast();
            river.boat = latest
                ? state.boatPosition
                : peer?.boatPosition ?? state.boatPosition;
            _clearCrew();
            river.catFacingRight = null;
            river.sharedRowing = false;
          }
          // A returning owner sits behind the guest in this local boat.
          _ownerSeated = state.location == FishingPlayerLocation.water;
          if (_ownerSeated) {
            final owner = _member(
                ride.driver, latest ? state : peer?.visual ?? state, peer);
            if (river.crew.seatOf(owner.id) == null) river.crew.board(owner);
          } else if (_members.remove(ride.driver) case final owner?) {
            river.crew.leave(owner.id);
          }
          controller.syncLocalPlayer();
          return;
        }
        if (_drivingShared) {
          // Owner is back aboard: hand the helm back, guest takes the rear seat.
          _drivingShared = false;
          _ownerSeated = false;
          controller.cancelCast();
          river.stop();
          river.chasing = false;
          river.steering = Offset.zero;
          _clearCrew();
          river.crew.leave(controller.player.id);
        }
        final driver =
            _member(ride.driver, latest ? state : peer?.visual ?? state, peer);
        if (river.crew.seatOf(driver.id) == null) {
          river.crew.leave(controller.player.id);
          river.crew.board(driver);
        }
        if (river.crew.seatOf(controller.player.id) == null) {
          river.crew.board(controller.player);
        }
        river.boat = latest
            ? state.boatPosition
            : peer?.boatPosition ?? state.boatPosition;
        // Heading and position come from the same (interpolated) sample.
        final right = latest
            ? state.boatRight
            : peer?.visual.boatRight ?? state.boatRight;
        river.heading = Offset(right ? 1 : -1, 0);
        river.catFacingRight = right;
        river.sharedRowing =
            latest ? state.rowing : peer?.visual.rowing ?? state.rowing;
        controller.syncLocalPlayer();
        return;
      }
      if (_riding != null) {
        // The owner left for good (other boat, offline) or this rider went
        // ashore: the rider gets their own boat back beside the swan.
        final beside = world.online && !away;
        _riding = null;
        _drivingShared = false;
        _ownerSeated = false;
        controller.cancelCast();
        _clearCrew();
        river.boatStyle = _personalBoat ?? FishingBoat.basket;
        _personalBoat = null;
        if (beside) {
          river.boat = river.props.resolve(
              FishingRiver.constrain(river.boat + const Offset(100, 45)));
          river.stop();
        }
        river.catFacingRight = null;
        river.sharedRowing = false;
        if (seats.passengerRide != null) unawaited(seats.leave());
      }
      final passenger = seats.ownPassenger;
      // Getting off (shore, cabin) lends the swan; only a boat change or
      // going offline frees the seat.
      if (passenger != null &&
          (!world.online || river.boatStyle != FishingBoat.swan)) {
        unawaited(seats.releasePassenger());
      }
      final current = river.boatStyle == FishingBoat.swan && world.online
          ? passenger
          : null;
      if (current == null) {
        if (_members.isNotEmpty || _lent) _clearCrew();
        if (_lent) river.sharedRowing = false;
        _lent = false;
        _homeSpot = null;
        world.helmYielded = false;
      } else {
        for (final uid in _members.keys.toList()) {
          if (uid != current.passenger) {
            river.crew.leave(_members.remove(uid)!.id);
          }
        }
        final state =
            world.snapshotFor(current.passenger, current.passengerConnection)!;
        final guest = world.peers[current.passenger];
        final member = _member(current.passenger, state, guest);
        if (away || _lent) {
          // Whoever holds the helm keeps it: once the guest took over (owner
          // ashore/indoors), the owner's swan follows the guest, and a
          // returning owner sits in the rear seat until the ride ends.
          if (!_lent) _homeSpot = river.boat;
          _lent = true;
          final guestBoat = latest
              ? state.boatPosition
              : guest?.boatPosition ?? state.boatPosition;
          final returning = !away ||
              river.island.boardRequested ||
              river.island.phase == IslandVisitPhase.boarding;
          final home = _homeSpot;
          if (returning &&
              home != null &&
              (guestBoat - home).distance > _joinReach) {
            // Owner calls the swan back from far away: the guest is put in
            // their own boat where they are, the swan returns to its spot.
            river.boat = river.props.resolve(home);
            _lent = false;
            _homeSpot = null;
            world.helmYielded = false;
            river.sharedRowing = false;
            river.crew.leave(member.id);
            _members.remove(current.passenger);
            if (!away && river.crew.seatOf(controller.player.id) == null) {
              river.crew.board(controller.player);
            }
            unawaited(seats.releasePassenger());
            controller.syncLocalPlayer();
            return;
          }
          river.boat = latest
              ? state.boatPosition
              : guest?.boatPosition ?? state.boatPosition;
          river.heading = Offset(
              (latest
                      ? state.boatRight
                      : guest?.visual.boatRight ?? state.boatRight)
                  ? 1
                  : -1,
              0);
          river.sharedRowing =
              latest ? state.rowing : guest?.visual.rowing ?? state.rowing;
          if (river.crew.seatOf(member.id) != 0) {
            river.crew.leave(controller.player.id);
            river.crew.leave(member.id);
            river.crew.board(member);
            if (!away) river.crew.board(controller.player);
          }
          if (!away && river.crew.seatOf(controller.player.id) == null) {
            river.crew.board(controller.player);
          }
          if (!away) {
            controller.cancelNavigation();
            river.chasing = false;
          }
        } else {
          river.crew.board(member);
        }
        world.helmYielded = _lent && !away;
      }
      controller.syncLocalPlayer();
    } finally {
      _syncing = false;
    }
  }

  void leave() {
    controller.cancelCast();
    controller.cancelNavigation();
    _drivingShared = false;
    _ownerSeated = false;
    _lent = false;
    _homeSpot = null;
    world.helmYielded = false;
    if (_riding != null) {
      final boat = _personalBoat ?? FishingBoat.basket;
      _riding = null;
      _personalBoat = null;
      _clearCrew();
      river.boatStyle = boat;
      unawaited(world.rides.leave());
    } else {
      _clearCrew();
      unawaited(world.rides.releasePassenger());
    }
    // Return to a personal boat beside the shared hull, not across the map.
    river.boat = river.props
        .resolve(FishingRiver.constrain(river.boat + const Offset(100, 45)));
    river.catFacingRight = null;
    river.chasing = false;
    river.sharedRowing = false;
    controller.syncLocalPlayer();
  }

  void reset() {
    _riding = null;
    _drivingShared = false;
    _ownerSeated = false;
    _lent = false;
    _homeSpot = null;
    world.helmYielded = false;
    _clearCrew();
    if (_personalBoat != null) river.boatStyle = _personalBoat!;
    _personalBoat = null;
    river.sharedRowing = false;
  }
}
