import '../../fishing/fishing_showcase.dart';
import '../../game/constants.dart';
import 'fishing_showcase_view.dart';
import 'package:material_ui/material_ui.dart';

import '../../fishing/fishing_boat.dart';
import '../../fishing/fishing_player.dart';
import '../../fishing/fishing_river.dart';
import '../../online/fishing_peer.dart';
import 'cat_sprite.dart';
import 'fishing_boats.dart';
import 'fishing_oar_art.dart';

/// Peers are display-only and never take part in local collision/rewards.
class FishingRemotePlayers extends StatelessWidget {
  const FishingRemotePlayers(
      {super.key, required this.round, required this.peers, this.serverNow});
  final FishingRiverRound round;
  final Iterable<FishingPeer> peers;
  final int? serverNow;
  int get _now => serverNow ?? DateTime.now().millisecondsSinceEpoch;
  FishingShowcase? _showcase(FishingPeer peer) =>
      FishingShowcase.parse(peer.visual.display['showcase'], _now);
  @override
  Widget build(BuildContext context) {
    final scale = round.scale;
    final view = Rect.fromLTWH(round.cameraLeft, round.cameraTop,
            round.visibleWidth, round.visibleHeight)
        .inflate(180);
    return IgnorePointer(
        child: Stack(clipBehavior: Clip.none, children: [
      for (final peer in peers) ...[
        if (view.contains(peer.boatPosition)) _boat(peer, false, scale),
        if ((peer.visual.location == FishingPlayerLocation.water ||
                peer.visual.location == FishingPlayerLocation.land) &&
            view.contains(peer.position))
          _cat(peer, scale),
        if (view.contains(peer.boatPosition)) _boat(peer, true, scale),
        if ((peer.visual.location == FishingPlayerLocation.water ||
                peer.visual.location == FishingPlayerLocation.land) &&
            view.contains(peer.position))
          _name(peer, scale),
        if ((peer.visual.location == FishingPlayerLocation.water ||
                peer.visual.location == FishingPlayerLocation.land) &&
            view.contains(peer.position))
          if (_showcase(peer) case final showcase?)
            FishingShowcaseView(
                showcase: showcase,
                point: round.toScreen(peer.position),
                catSize: (peer.visual.location == FishingPlayerLocation.land
                        ? 84
                        : 114) *
                    scale,
                land: peer.visual.location == FishingPlayerLocation.land,
                facingRight: peer.visual.facingRight,
                frame: peer.pose.$1 == 'fish-hold' ? peer.pose.$3 : 1,
                scale: scale),
      ],
    ]));
  }

  Widget _cat(FishingPeer peer, double scale) {
    final p = round.toScreen(peer.position);
    final land = peer.visual.location == FishingPlayerLocation.land;
    final size = (land ? 84 : 114) * scale;
    final expired =
        peer.visual.display.containsKey('showcase') && _showcase(peer) == null;
    final pose = expired && peer.pose.$1 == 'fish-hold'
        ? ('idle', framesIdle, (round.clock * 7).floor() % framesIdle)
        : peer.pose;
    final lift =
        !land && peer.visual.boat == FishingBoat.swan && pose.$1 == 'idle'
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
            flip: !peer.visual.facingRight));
  }

  Widget _name(FishingPeer peer, double scale) {
    final p = round.toScreen(peer.position);
    final land = peer.visual.location == FishingPlayerLocation.land;
    final lift = !land &&
            peer.visual.boat == FishingBoat.swan &&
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
                    color: const Color(0xAA24373D),
                    borderRadius: BorderRadius.circular(8)),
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
