import 'dart:async';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../fishing/fishing_boat.dart';
import '../fishing/fishing_player.dart';
import 'fishing_peer.dart';

/// The driver's presence owns movement; this record reserves its one rear seat.
class FishingBoatRide {
  const FishingBoatRide(this.driver, this.driverConnection, this.passenger,
      this.passengerConnection);
  final String driver, driverConnection, passenger, passengerConnection;
  String get path => '$driver/$driverConnection';
}

/// Connection-scoped seat reservations, independent of personal saves/physics.
class FishingBoatRides extends ChangeNotifier {
  FishingBoatRides({required this.snapshot});
  final FishingPeerSnapshot? Function(String uid, String connection) snapshot;
  DatabaseReference? _root, _guestRef;
  StreamSubscription<DatabaseEvent>? _sub;
  String? uid, connection, error;
  bool ready = false, busy = false, _disposed = false;
  int _epoch = 0;
  final Map<String, FishingBoatRide> _rides = {};
  FishingBoatRide? passengerRide;

  // Rendering asks about seats ~10 times per peer per frame; evaluate the
  // active rides once per ~frame instead of re-checking every row each time.
  List<FishingBoatRide>? _activeCache;
  int _activeAt = 0;
  Iterable<FishingBoatRide> get active {
    final now = DateTime.now().millisecondsSinceEpoch;
    if (_activeCache == null || now - _activeAt > 10 || now < _activeAt) {
      _activeCache = _rides.values.where(isActive).toList(growable: false);
      _activeAt = now;
    }
    return _activeCache!;
  }
  FishingBoatRide? get ownPassenger => active
      .where((r) => r.driver == uid && r.driverConnection == connection)
      .firstOrNull;

  /// True while the guest holds the helm of [ride]'s swan: the owner is
  /// ashore/indoors, or came back and sat behind (`display.seated`).
  bool ownerAway(FishingBoatRide ride) {
    final owner = snapshot(ride.driver, ride.driverConnection);
    return owner?.location != FishingPlayerLocation.water ||
        owner?.display['seated'] == true;
  }

  /// Guest driving the swan an owner sits in (owner aboard, rear seat).
  FishingPeer? helmOf(String owner, Iterable<FishingPeer> peers) {
    final ride = active
        .where((r) =>
            r.driver == owner &&
            snapshot(r.driver, r.driverConnection)?.location ==
                FishingPlayerLocation.water &&
            ownerAway(r))
        .firstOrNull;
    return ride == null
        ? null
        : peers
            .where((p) =>
                p.uid == ride.passenger &&
                p.connection == ride.passengerConnection)
            .firstOrNull;
  }

  /// The owner's parked swan is being driven by a guest: draw the guest's boat
  /// only, never the owner's copy.
  bool lent(String owner) =>
      active.any((r) => r.driver == owner && ownerAway(r));

  /// Driver whose rear seat [passenger] sits in (owner aboard only).
  FishingPeer? driverOf(String passenger, Iterable<FishingPeer> peers) {
    final ride = active
        .where((r) => r.passenger == passenger && !ownerAway(r))
        .firstOrNull;
    return ride == null
        ? null
        : peers
            .where((p) =>
                p.uid == ride.driver && p.connection == ride.driverConnection)
            .firstOrNull;
  }

  Offset positionOf(FishingPeer peer, Iterable<FishingPeer> peers) {
    final driver = driverOf(peer.uid, peers) ?? helmOf(peer.uid, peers);
    return driver == null
        ? peer.position
        : driver.boatPosition +
            FishingBoat.swan
                .seatOffset(1, facingRight: driver.visual.boatRight);
  }

  bool contains(FishingBoatRide ride) {
    final row = _rides[ride.path];
    return row?.passenger == ride.passenger &&
        row?.passengerConnection == ride.passengerConnection;
  }

  bool isActive(FishingBoatRide ride) {
    final driver = snapshot(ride.driver, ride.driverConnection);
    final guest = snapshot(ride.passenger, ride.passengerConnection);
    // The owner may be ashore or indoors: the guest then drives the swan.
    return driver != null &&
        guest != null &&
        driver.boat == FishingBoat.swan &&
        guest.location == FishingPlayerLocation.water;
  }

  void attach(DatabaseReference root, String player, String session) {
    _root = root;
    uid = player;
    connection = session;
    ready = false;
    error = null;
    final epoch = ++_epoch;
    _sub = root.onValue.listen((event) {
      if (_disposed || epoch != _epoch) return;
      _rides.clear();
      for (final driver in event.snapshot.children) {
        for (final seat in driver.children) {
          final value = seat.value;
          if (value is! Map ||
              value['uid'] is! String ||
              value['connection'] is! String ||
              value['stamp'] is! num ||
              driver.key == value['uid']) {
            continue;
          }
          final ride = FishingBoatRide(driver.key!, seat.key!,
              value['uid'] as String, value['connection'] as String);
          _rides[ride.path] = ride;
        }
      }
      ready = true;
      _notify();
    }, onError: (Object e) {
      if (_disposed || epoch != _epoch) return;
      ready = false;
      error = 'Chưa kết nối ghế thuyền. Cần áp dụng Rules mới của game.';
      debugPrint('Fishing boat seats: $e');
      _notify();
    });
  }

  Future<bool> board(String driver, String driverConnection) async {
    if (busy || passengerRide != null || driver == uid) return false;
    final root = _root, player = uid, session = connection;
    if (!ready || root == null || player == null || session == null) {
      error = 'Chưa kết nối ghế thuyền. Cần áp dụng Rules mới của game.';
      _notify();
      return false;
    }
    final epoch = _epoch;
    final ref = root.child('$driver/$driverConnection');
    busy = true;
    error = null;
    _notify();
    var armed = false, aborted = false;
    try {
      await ref.onDisconnect().remove().timeout(const Duration(seconds: 5));
      armed = true;
      if (_disposed || epoch != _epoch) return false;
      final write = ref.runTransaction((value) {
        if (value != null) {
          if (value is! Map) return Transaction.abort();
          final other = value['uid'], otherSession = value['connection'];
          if (other == player && otherSession == session) {
            return Transaction.success(value);
          }
          if (other is! String ||
              otherSession is! String ||
              snapshot(other, otherSession) != null) {
            return Transaction.abort();
          }
        }
        return Transaction.success({
          'uid': player,
          'connection': session,
          'stamp': ServerValue.timestamp,
        });
      }, applyLocally: false);
      TransactionResult result;
      try {
        result = await write.timeout(const Duration(seconds: 8));
      } on TimeoutException {
        // A timeout cannot cancel a transaction. Retain the single-flight lock
        // and clean a late commit instead of leaving an invisible occupied seat.
        error = 'Kết nối chậm, chưa lên thuyền được.';
        _notify();
        final late = await write;
        if (late.committed) await _remove(ref);
        return false;
      }
      if (!result.committed) {
        aborted = true;
        error = 'Ghế sau đã có người ngồi.';
        return false;
      }
      if (_disposed || epoch != _epoch) {
        await _remove(ref);
        return false;
      }
      _guestRef = ref;
      passengerRide =
          FishingBoatRide(driver, driverConnection, player, session);
      _rides[passengerRide!.path] = passengerRide!;
      return true;
    } catch (e) {
      if (!_disposed && epoch == _epoch) {
        error =
            'Chưa lên được thuyền. Ghế có thể đã đầy hoặc Rules chưa cập nhật.';
        debugPrint('Fishing boat boarding: $e');
      }
      return false;
    } finally {
      if (armed && aborted) {
        try {
          await ref.onDisconnect().cancel().timeout(const Duration(seconds: 3));
        } catch (e) {
          debugPrint('Fishing boat reservation cleanup: $e');
        }
      }
      if (!_disposed && epoch == _epoch) {
        busy = false;
        _notify();
      }
    }
  }

  Future<void> leave() async {
    final ref = _guestRef;
    final ride = passengerRide;
    _guestRef = null;
    passengerRide = null;
    if (ride != null) _rides.remove(ride.path);
    _notify();
    if (ref != null) await _remove(ref);
  }

  Future<void> releasePassenger() async {
    final root = _root, player = uid, session = connection;
    if (root == null || player == null || session == null) return;
    _rides.remove('$player/$session');
    _notify();
    await _remove(root.child('$player/$session'));
  }

  static Future<void> _remove(DatabaseReference ref) async {
    try {
      await ref.remove().timeout(const Duration(seconds: 3));
      await ref.onDisconnect().cancel().timeout(const Duration(seconds: 3));
    } catch (e) {
      debugPrint('Fishing boat seat cleanup: $e');
    }
  }

  Future<void> detach() async {
    ++_epoch;
    final sub = _sub, guest = _guestRef, root = _root;
    final ownPath =
        uid == null || connection == null ? null : '$uid/$connection';
    _sub = null;
    _root = _guestRef = null;
    uid = connection = null;
    passengerRide = null;
    ready = busy = false;
    _rides.clear();
    _notify();
    await sub?.cancel();
    await Future.wait([
      if (guest != null) _remove(guest),
      if (root != null && ownPath != null) _remove(root.child(ownPath)),
    ]);
  }

  void _notify() {
    _activeCache = null;
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(detach());
    super.dispose();
  }
}
