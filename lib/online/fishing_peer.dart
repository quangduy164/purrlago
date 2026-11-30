import 'player_name.dart';
import 'visual_state.dart';
import 'dart:math' as math;
import 'package:flutter/painting.dart';

import '../fishing/fishing_boat.dart';
import '../fishing/fishing_controller.dart';
import '../fishing/fishing_player.dart';
import '../fishing/fishing_river.dart';
import '../game/cats/cat_breed.dart';
import '../game/constants.dart';

/// Only visible state crosses the network. No inventory or rewards here.
class FishingPeerSnapshot {
  const FishingPeerSnapshot(
      {required this.cat,
      required this.location,
      required this.position,
      required this.facingRight,
      required this.pose,
      required this.boat,
      required this.boatPosition,
      required this.boatRight,
      required this.rowing,
      required this.stamp,
      this.display = const {}});

  final String cat;
  final FishingPlayerLocation location;
  final Offset position, boatPosition;
  final bool facingRight, boatRight, rowing;
  final FishingPlayerPose pose;
  final FishingBoat boat;
  final int stamp;
  final Map<String, dynamic> display;

  String get displayName {
    final value = display['name'];
    if (value is! String) return CatBreed.of(cat).name;
    final name = value.replaceAll(RegExp(r'[\x00-\x1f\x7f]'), '').trim();
    if (name.isEmpty) return CatBreed.of(cat).name;
    return String.fromCharCodes(name.runes.take(40));
  }

  static int framesFor(String action) => switch (action) {
        'idle' => framesIdle,
        'walk' => framesWalk,
        'run' => framesRun,
        'jump' => framesJump,
        'roll' => framesRoll,
        'row' => framesRow,
        'sleep' => framesSleep,
        'panic' => framesPanic,
        'fish-cast' => framesFishCast,
        'fish-wait' => framesFishWait,
        'fish-reel' => framesFishReel,
        'fish-hold' => framesFishHold,
        'drop-wrong' => framesDropWrong,
        _ => 0,
      };

  factory FishingPeerSnapshot.local(FishingController c, int stamp) {
    final p = c.player, r = c.river;
    return FishingPeerSnapshot(
        cat: p.cat,
        location: p.location,
        position: p.position,
        facingRight: p.facingRight,
        pose: p.pose,
        boat: r.boatStyle,
        boatPosition: r.boat,
        boatRight: r.boatFacingRight,
        rowing:
            r.rowing && !r.island.ashore && !r.cabin.inside && !r.cave.inside,
        stamp: stamp,
        display: {
          'name': PlayerName.current,
          'animating': p.pose.$1 != 'fish-reel' || c.pulling,
          'pose': c.phase.name,
          // Float position relative to the cat (10-unit steps, so reeling
          // sends only occasional packets) and the rod, for remote rod art.
          if (c.fishingPose != null) ...{
            'spot': [
              ((c.spot.dx - p.position.dx) / 10).round() * 10,
              ((c.spot.dy - p.position.dy) / 10).round() * 10,
            ],
            'rod': c.rod.name,
          },
          if (c.showcase != null) 'showcase': c.showcase!.toJson()
        });
  }

  // Whole units: under a pixel on screen, and "1234" is far shorter on the
  // wire than "1234.5678901". Peers interpolate between packets anyway.
  Map<String, Object> toJson() => {
        'cat': cat,
        'location': location.name,
        'x': position.dx.round(),
        'y': position.dy.round(),
        'right': facingRight,
        'action': pose.$1,
        'frame': pose.$3,
        'boat': boat.name,
        'bx': boatPosition.dx.round(),
        'by': boatPosition.dy.round(),
        'boatRight': boatRight,
        'rowing': rowing,
        'stamp': stamp,
        if (display.isNotEmpty) 'display': VisualState.encode(display),
      };

  static FishingPeerSnapshot? parse(Object? value) {
    if (value is! Map) return null;
    final cat = value['cat'], action = value['action'];
    final location = FishingPlayerLocation.values
        .where((v) => v.name == value['location'])
        .firstOrNull;
    final boat =
        FishingBoat.values.where((v) => v.name == value['boat']).firstOrNull;
    // Web/Wasm can deliver Firebase integers as doubles (e.g. 12.0).
    int? whole(Object? n) => n is int
        ? n
        : n is double && n.isFinite && n == n.roundToDouble()
            ? n.toInt()
            : null;
    final frame = whole(value['frame']), stamp = whole(value['stamp']);
    bool coordinate(Object? n, double max) =>
        n is num && n.isFinite && n >= 0 && n <= max;
    if (cat is! String ||
        !CatBreed.all.any((b) => b.id == cat) ||
        action is! String ||
        framesFor(action) == 0 ||
        location == null ||
        boat == null ||
        frame == null ||
        frame < 0 ||
        frame >= framesFor(action) ||
        stamp == null ||
        stamp < 0 ||
        value['right'] is! bool ||
        value['boatRight'] is! bool ||
        value['rowing'] is! bool ||
        !coordinate(value['x'], FishingRiver.length) ||
        !coordinate(value['y'], FishingRiver.height) ||
        !coordinate(value['bx'], FishingRiver.length) ||
        !coordinate(value['by'], FishingRiver.height)) {
      return null;
    }
    return FishingPeerSnapshot(
        cat: cat,
        location: location,
        position: Offset(
            (value['x'] as num).toDouble(), (value['y'] as num).toDouble()),
        facingRight: value['right'] as bool,
        pose: (action, framesFor(action), frame),
        boat: boat,
        boatPosition: Offset(
            (value['bx'] as num).toDouble(), (value['by'] as num).toDouble()),
        boatRight: value['boatRight'] as bool,
        rowing: value['rowing'] as bool,
        stamp: stamp,
        display: VisualState.decode(value['display']) ?? const {});
  }
}

/// Interpolated display state; never feeds back into local physics.
class FishingPeer {
  FishingPeer(this.uid, this.target, {int? nowMs, this.connection})
      : position = target.position,
        boatPosition = target.boatPosition,
        _firstFrame = target.pose.$3,
        _visual = target,
        _samples = [target],
        _clock = (nowMs ?? target.stamp).toDouble();
  // Moving peers send every 125 ms; buffering ~2 packets keeps motion smooth
  // without the visible lag of a longer buffer (turns used to show ~0.5 s
  // late, more on web). Gaps beyond this just hold the last position.
  static const interpolationDelayMs = 150;
  static const _maxDelayMs = 900.0, _sendIntervalMs = 125.0;
  final String uid;
  final String? connection;
  FishingPeerSnapshot target;
  FishingPeerSnapshot _visual;
  FishingPeerSnapshot get visual => _visual;
  final List<FishingPeerSnapshot> _samples;
  double _clock;
  // Adaptive buffer: packets reach some players later than others (web's
  // JS Firebase on a busy main thread, clock-offset error). A fixed 300 ms
  // then runs dry between packets and the cat stops/starts. Track how late
  // packets arrive and render far enough back to always have the next one.
  double _lag = 0, _jitter = 0, _delay = interpolationDelayMs.toDouble();
  // Real gap between moving packets. The sender keeps one write in flight,
  // so on a slow link packets come every 250-375 ms, not 125: a buffer
  // sized for 125 ran dry before each packet and the cat stopped and went.
  double _interval = _sendIntervalMs;
  bool _measured = false;
  Offset position, boatPosition;
  double _animationTime = 0;
  double get animationClock => _animationTime;
  int _firstFrame;

  FishingPlayerPose get pose {
    final (action, frames, _) = visual.pose;
    if (visual.display['animating'] == false) return visual.pose;
    final fps = switch (action) {
      'idle' => 7.0,
      'walk' || 'run' => 10.0,
      'sleep' => 3.0,
      'fish-wait' || 'fish-reel' => 5.0,
      'fish-cast' => frames / .65,
      _ => 8.0,
    };
    if (action == 'row') {
      return (action, frames, rowingFrame((_animationTime / 1.65) % 1));
    }
    final frame = _firstFrame + (_animationTime * fps).floor();
    final once =
        const {'jump', 'roll', 'fish-cast', 'drop-wrong'}.contains(action);
    if (action == 'fish-hold' && visual.display['showcase'] != null) {
      return (action, frames, 1 + (_animationTime * 3).floor() % 2);
    }
    if (action == 'fish-hold') {
      return (
        action,
        frames,
        _animationTime < 1 && _firstFrame == 0
            ? 0
            : 1 +
                (((_animationTime - 1).clamp(0, double.infinity)) * 3).floor() %
                    (frames - 1)
      );
    }
    return (action, frames, once ? frame.clamp(0, frames - 1) : frame % frames);
  }

  void accept(FishingPeerSnapshot next, {int? nowMs}) {
    // Roster changes can deliver the same snapshot again for another player.
    if (next.stamp <= target.stamp) return;
    if (nowMs != null) {
      final lag = (nowMs - next.stamp).clamp(-1000, 2000).toDouble();
      if (!_measured) {
        _lag = lag;
        _measured = true;
      }
      final diff = lag - _lag;
      _lag += diff * .1;
      _jitter += (diff.abs() - _jitter) * .1;
    }
    // Moving packets only (idle heartbeats are 1 s apart). Grow fast, shrink
    // slowly, so one quick pair does not shorten the buffer.
    final gap = (next.stamp - target.stamp).toDouble();
    if (gap > 0 && gap < 700) {
      _interval += (gap - _interval) * (gap > _interval ? .5 : .05);
    }
    if (next.location != target.location ||
        next.display['ride'] != target.display['ride'] ||
        next.display['seated'] != target.display['seated'] ||
        (next.position - target.position).distance > 600 ||
        (next.boatPosition - target.boatPosition).distance > 600) {
      _samples.clear();
      position = next.position;
      boatPosition = next.boatPosition;
      _selectVisual(next);
    }
    target = next;
    _samples.add(next);
    // Bound memory while a collection dialog pauses rendering.
    if (_samples.length > 16) _samples.removeAt(0);
  }

  void _selectVisual(FishingPeerSnapshot next) {
    if (next.cat != visual.cat ||
        next.location != visual.location ||
        next.pose.$1 != visual.pose.$1 ||
        next.display['animating'] != visual.display['animating'] ||
        next.display['pose'] != visual.display['pose']) {
      _animationTime = 0;
      _firstFrame = next.pose.$3;
    }
    _visual = next;
  }

  void update(double dt, {int? nowMs}) {
    if (!dt.isFinite || dt < 0) return;
    _animationTime += dt;
    _clock = math.max(_clock, nowMs?.toDouble() ?? _clock + dt * 1000);
    // Never below 150 ms; on a fast link the measured lag decides. Move
    // towards the wanted delay slowly so playback only speeds/slows ~20%.
    final want = _measured
        ? (_lag + _interval + 2 * _jitter + 30)
            .clamp(interpolationDelayMs.toDouble(), _maxDelayMs)
        : interpolationDelayMs.toDouble();
    final step = dt * 1000 * .2;
    _delay += (want - _delay).clamp(-step, step);
    final renderAt = _clock - _delay;
    while (_samples.length > 1 && _samples[1].stamp <= renderAt) {
      _samples.removeAt(0);
    }
    final from = _samples.first;
    if (_samples.length == 1) {
      _selectVisual(from);
      // Hold the endpoint if packets stop; never invent motion through terrain.
      position = from.position;
      boatPosition = from.boatPosition;
      return;
    }
    final to = _samples[1];
    bool traveling(FishingPeerSnapshot s) =>
        s.rowing || const {'walk', 'run'}.contains(s.pose.$1);
    // Idle heartbeats are 1 s apart: motion starts near the new packet,
    // not all the way back at the last idle heartbeat.
    final startsMoving = !traveling(from) && traveling(to);
    final fromStamp = startsMoving && to.stamp - from.stamp > 250
        ? to.stamp - 125
        : from.stamp;
    final t = ((renderAt - fromStamp) / (to.stamp - fromStamp)).clamp(0.0, 1.0);
    // Switch facing/pose halfway between packets, not only once the older
    // packet is fully consumed, so turns show up sooner.
    _selectVisual(t >= .5 || (startsMoving && t > 0) ? to : from);
    position = Offset.lerp(from.position, to.position, t)!;
    boatPosition = Offset.lerp(from.boatPosition, to.boatPosition, t)!;
  }
}
