import 'dart:async';

import 'package:flutter/painting.dart';

import '../fishing/fishing_boat.dart';
import '../fishing/fishing_controller.dart';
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
        if (_riding != null) _riding!.driver,
        if (world.rides.ownPassenger case final ride?) ride.passenger,
      };
  bool get sharing => _riding != null || world.rides.ownPassenger != null;
  String? get candidate {
    if (!world.online ||
        sharing ||
        !controller.canSail ||
        river.island.ashore ||
        river.cabin.inside ||
        river.cave.inside) return null;
    String? best;
    var distance = 220.0;
    final occupied = {for (final r in world.rides.active) r.driver};
    for (final peer in world.peers.values) {
      if (peer.connection == null ||
          peer.target.boat != FishingBoat.swan ||
          peer.target.location != FishingPlayerLocation.water ||
          occupied.contains(peer.uid)) continue;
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
        (peer.target.boatPosition - controller.angler).distance > 220)
      return false;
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
        }
        final peer = world.peers[ride.driver];
        final state = world.snapshotFor(ride.driver, ride.driverConnection)!;
        final driver =
            _member(ride.driver, latest ? state : peer?.visual ?? state, peer);
        if (river.crew.seatOf(driver.id) == null) river.crew.board(driver);
        if (river.crew.seatOf(controller.player.id) == null)
          river.crew.board(controller.player);
        river.boat = latest
            ? state.boatPosition
            : peer?.boatPosition ?? state.boatPosition;
        // Heading and position come from the same (interpolated) sample.
        final right =
            latest ? state.boatRight : peer?.visual.boatRight ?? state.boatRight;
        river.heading = Offset(right ? 1 : -1, 0);
        river.catFacingRight = right;
        river.sharedRowing =
            latest ? state.rowing : peer?.visual.rowing ?? state.rowing;
        controller.syncLocalPlayer();
        return;
      }
      if (_riding != null) {
        // The driver left (cabin, shore, other boat, offline): the rider gets
        // their own boat back beside the swan instead of keeping a copy of it.
        final beside = world.online && !away;
        _riding = null;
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
      if (passenger != null &&
          (!world.online || away || river.boatStyle != FishingBoat.swan)) {
        unawaited(seats.releasePassenger());
      }
      final current = !away && river.boatStyle == FishingBoat.swan
          ? seats.ownPassenger
          : null;
      if (current == null) {
        if (_members.isNotEmpty) _clearCrew();
      } else {
        for (final uid in _members.keys.toList()) {
          if (uid != current.passenger) {
            river.crew.leave(_members.remove(uid)!.id);
          }
        }
        final state =
            world.snapshotFor(current.passenger, current.passengerConnection)!;
        final member =
            _member(current.passenger, state, world.peers[current.passenger]);
        river.crew.board(member);
      }
      controller.syncLocalPlayer();
    } finally {
      _syncing = false;
    }
  }

  void leave() {
    controller.cancelCast();
    controller.cancelNavigation();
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
    _clearCrew();
    if (_personalBoat != null) river.boatStyle = _personalBoat!;
    _personalBoat = null;
    river.sharedRowing = false;
  }
}
