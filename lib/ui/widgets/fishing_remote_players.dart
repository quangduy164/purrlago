// design: art (scene drawing, keeps its own colours; see DESIGN.md)
import '../../fishing/fishing_showcase.dart';
import '../../game/constants.dart';
import 'fishing_showcase_view.dart';
import 'package:material_ui/material_ui.dart';

import '../../collection/fish_species.dart';
import '../../fishing/fishing_boat.dart';
import '../../fishing/fishing_controller.dart';
import '../../fishing/fishing_rod.dart';
import 'fishing_painter.dart';
import '../../fishing/fishing_player.dart';
import '../../fishing/fishing_river.dart';
import '../../online/fishing_peer.dart';
import '../../online/fishing_boat_rides.dart';
import 'cat_sprite.dart';
import 'fishing_boats.dart';
import 'fishing_oar_art.dart';
import '../design.dart';

/// Peers are display-only and never take part in local collision/rewards.
class FishingRemotePlayers extends StatelessWidget {
  const FishingRemotePlayers(
      {super.key,
      required this.round,
      required this.peers,
      this.serverNow,
      this.rides,
      this.crewPoint,
      this.hidden = const {}});
  final FishingRiverRound round;
  final Iterable<FishingPeer> peers;
  final int? serverNow;
  final FishingBoatRides? rides;
  final Set<String> hidden;

  /// World point of a peer seated in the local boat (drawn by the player
  /// layer); used to attach that peer's rod to the right seat.
  final Offset? Function(String uid)? crewPoint;

  /// Who drives the swan this peer sits in: the owner for a guest, or the
  /// guest holding the helm for an owner sitting behind.
  FishingPeer? _driver(FishingPeer peer) =>
      rides?.driverOf(peer.uid, peers) ?? rides?.helmOf(peer.uid, peers);
  Offset _point(FishingPeer peer) =>
      rides?.positionOf(peer, peers) ?? peer.position;

  /// Draw this peer's own boat: not while seated in someone's swan, not from
  /// stale seat packets, and not an owner's swan that a guest is driving.
  bool _ownBoat(FishingPeer peer) =>
      _driver(peer) == null &&
      peer.visual.display['ride'] == null &&
      !(rides?.lent(peer.uid) ?? false);
  FishingBoat _style(FishingPeer peer) =>
      _driver(peer) == null ? peer.visual.boat : FishingBoat.swan;
  bool _right(FishingPeer peer) => peer.pose.$1.startsWith('fish-')
      ? peer.visual.facingRight
      : _driver(peer)?.visual.boatRight ?? peer.visual.facingRight;
  int get _now => serverNow ?? DateTime.now().millisecondsSinceEpoch;
  FishingShowcase? _showcase(FishingPeer peer) =>
      FishingShowcase.parse(peer.visual.display['showcase'], _now);
  @override
  Widget build(BuildContext context) {
    final scale = round.scale;
    final view = Rect.fromLTWH(round.cameraLeft, round.cameraTop,
            round.visibleWidth, round.visibleHeight)
        .inflate(180);
    bool outdoors(FishingPeer p) =>
        (p.visual.location == FishingPlayerLocation.water ||
            p.visual.location == FishingPlayerLocation.land) &&
        view.contains(_point(p));
    final shown = peers.where((p) => !hidden.contains(p.uid)).toList();
    // A passenger is drawn inside its driver's swan: between back and front.
    FishingPeer? seatedIn(FishingPeer p) {
      final driver = _driver(p);
      return driver != null && shown.contains(driver) ? driver : null;
    }

    return IgnorePointer(
        child: Stack(clipBehavior: Clip.none, children: [
      for (final peer in shown)
        if (seatedIn(peer) == null) ...[
          if (_ownBoat(peer) && view.contains(peer.boatPosition))
            _boat(peer, false, scale),
          if (outdoors(peer)) _cat(peer, scale),
          for (final rider in shown)
            if (seatedIn(rider)?.uid == peer.uid && outdoors(rider))
              _cat(rider, scale),
          if (_ownBoat(peer) && view.contains(peer.boatPosition))
            _boat(peer, true, scale),
        ],
      // Rods of every fishing peer, including the partner in the local boat.
      for (final peer in peers)
        if ((hidden.contains(peer.uid)
                ? crewPoint?.call(peer.uid)
                : outdoors(peer)
                    ? _point(peer)
                    : null)
            case final point?)
          if (_rod(peer, point, scale) case final rod?) rod,
      for (final peer in shown) ...[
        if ((peer.visual.location == FishingPlayerLocation.water ||
                peer.visual.location == FishingPlayerLocation.land) &&
            view.contains(_point(peer)))
          _name(peer, scale),
        if ((peer.visual.location == FishingPlayerLocation.water ||
                peer.visual.location == FishingPlayerLocation.land) &&
            view.contains(peer.position))
          if (_showcase(peer) case final showcase?)
            FishingShowcaseView(
                showcase: showcase,
                cat: peer.visual.cat,
                point: round.toScreen(_point(peer)),
                catSize: (peer.visual.location == FishingPlayerLocation.land
                        ? 84
                        : 114) *
                    scale,
                land: peer.visual.location == FishingPlayerLocation.land,
                facingRight: _right(peer),
                frame: peer.pose.$1 == 'fish-hold' ? peer.pose.$3 : 1,
                scale: scale),
      ],
    ]));
  }

  Widget _cat(FishingPeer peer, double scale) {
    final p = round.toScreen(_point(peer));
    final land = peer.visual.location == FishingPlayerLocation.land;
    final size = (land ? 84 : 114) * scale;
    final expired =
        peer.visual.display.containsKey('showcase') && _showcase(peer) == null;
    final pose = expired && peer.pose.$1 == 'fish-hold'
        ? ('idle', framesIdle, (round.clock * 7).floor() % framesIdle)
        : peer.pose;
    final lift = !land && _style(peer) == FishingBoat.swan && pose.$1 == 'idle'
        ? 10 * scale
        : 0.0;
    return Positioned(
        left: p.dx - size / 2,
        top: p.dy - size * (land ? .78 : .69) - lift,
        child: CatSprite(
            key: ValueKey('peer-cat:${peer.uid}'),
            type: peer.visual.cat,
            size: size,
            action: pose.$1,
            frames: pose.$2,
            frame: pose.$3,
            flip: !_right(peer)));
  }

  /// Rod, line and float of a fishing peer, from `display.pose/spot/rod`.
  Widget? _rod(FishingPeer peer, Offset at, double scale) {
    final display = peer.visual.display;
    final phase =
        FishingPhase.values.where((p) => p.name == display['pose']).firstOrNull;
    final spot = display['spot'];
    if (phase == null ||
        phase == FishingPhase.ready ||
        phase == FishingPhase.lost ||
        spot is! List ||
        spot.length != 2 ||
        spot[0] is! num ||
        spot[1] is! num) {
      return null;
    }
    final size = round.viewport;
    if (size.isEmpty) return null;
    final cat = round.toScreen(at);
    final float = round.toScreen(
        at + Offset((spot[0] as num).toDouble(), (spot[1] as num).toDouble()));
    final pulling = display['animating'] != false;
    return Positioned.fill(
        child: CustomPaint(
            painter: FishingPainter(
                rod: FishingRod.values
                        .where((r) => r.name == display['rod'])
                        .firstOrNull ??
                    FishingRod.classic,
                phase: phase,
                fish: FishSpecies.perch,
                boat: Offset(cat.dx / size.width, cat.dy / size.height),
                spot: Offset(float.dx / size.width, float.dy / size.height),
                facingRight: peer.visual.facingRight,
                artScale: scale *
                    (peer.visual.location == FishingPlayerLocation.land
                        ? .74
                        : 1),
                clock: round.clock,
                elapsed: peer.animationClock,
                progress: .5,
                tension: pulling ? .5 : .25,
                pulling: pulling,
                gauge: false)));
  }

  Widget _name(FishingPeer peer, double scale) {
    final p = round.toScreen(_point(peer));
    final land = peer.visual.location == FishingPlayerLocation.land;
    final lift = !land &&
            _style(peer) == FishingBoat.swan &&
            peer.visual.pose.$1 == 'idle'
        ? 10 * scale
        : 0.0;
    return Positioned(
        left: p.dx - 75,
        top: p.dy - (land ? 84 * .78 : 114 * .69) * scale - lift - 24,
        width: 150,
        child: Center(
            child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                    color: DS.chatChip,
                    borderRadius: BorderRadius.circular(DS.radiusSm)),
                child: Text(peer.visual.displayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600)))));
  }

  Widget _boat(FishingPeer peer, bool front, double scale) {
    final p = round.toScreen(peer.boatPosition);
    final rowing = peer.visual.rowing &&
        peer.visual.location == FishingPlayerLocation.water &&
        peer.pose.$1 == (peer.visual.boat == FishingBoat.swan ? 'idle' : 'row');
    return Positioned(
        left: p.dx - 110 * scale,
        top: p.dy - 100 * scale,
        width: 220 * scale,
        height: 160 * scale,
        child: CustomPaint(
            painter: _RemoteBoat(peer.visual.boat, peer.visual.boatRight, scale,
                front, rowing, rowing ? peer.animationClock : 0)));
  }
}

class _RemoteBoat extends CustomPainter {
  _RemoteBoat(
      this.boat, this.right, this.scale, this.front, this.rowing, this.clock);
  final FishingBoat boat;
  final bool right, front, rowing;
  final double scale, clock;
  @override
  void paint(Canvas c, Size size) {
    c.translate(110 * scale, 100 * scale);
    c.scale(scale);
    final pedals = boat == FishingBoat.swan;
    final oar = FishingOarPose(clock, moving: rowing, facingRight: right);
    if (front) {
      paintBoatFront(c, boat, facingRight: right);
      if (rowing && !pedals) {
        paintFishingOar(c, oar, toy: boat == FishingBoat.paper);
      }
    } else {
      if (rowing && !pedals) paintFishingOarWater(c, oar, clock);
      if (pedals) {
        paintSwanPaddleWheel(c, clock, moving: rowing, facingRight: right);
      }
      paintBoatBack(c, boat, facingRight: right);
    }
  }

  @override
  bool shouldRepaint(_RemoteBoat old) =>
      old.boat != boat ||
      old.right != right ||
      old.scale != scale ||
      old.front != front ||
      old.rowing != rowing ||
      old.clock != clock;
}
