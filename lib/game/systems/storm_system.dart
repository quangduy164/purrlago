import 'dart:math';
import 'dart:ui';

import 'package:flame/components.dart';

import '../../audio/game_audio.dart';
import '../components/cat_component.dart';

/// Chapter 6 storm: rain, water rising from the bottom of the yard and a
/// rescue truck that parks on a timetable. There are no beds: every cat goes
/// onto the truck while it waits.
class StormSystem {
  StormSystem({required this.floodTop, required this.riseSeconds});

  /// Highest the water gets (fraction of the field height from the top).
  final double floodTop;
  final double riseSeconds;
  Vector2 field = Vector2.zero();
  double time = 0;

  void update(double dt, Vector2 size) {
    final wasParked = truckParked;
    final leavesIn = truckLeavesIn;
    time += dt;
    field.setFrom(size);
    if (!wasParked && truckParked) {
      GameAudio.instance.playRescue(GameSound.rescueTruck, important: true);
    } else if (truckParked && leavesIn > 3 && truckLeavesIn <= 3) {
      GameAudio.instance
          .playRescue(GameSound.rescueTruckLeaving, important: true);
    }
  }

  // The truck is the only way out, so it waits longer and comes back sooner.
  static const startTop = .97, truckPeriod = 20.0, truckOffset = 17.0;
  static const arrive = 2.5, park = 11.0, leave = 2.5;

  /// Water surface in pixels; rises smoothly then stops at [floodTop].
  double get waterTop {
    final k = (time / riseSeconds).clamp(0.0, 1.0);
    return (startTop + (floodTop - startTop) * k) * field.y;
  }

  bool inWater(Vector2 p) => p.y > waterTop;

  double get _phase => (time + truckOffset) % truckPeriod;
  bool get truckParked => _phase >= arrive && _phase < arrive + park;
  double get truckLeavesIn => truckParked ? arrive + park - _phase : 0;

  /// Truck bed area in pixels, sliding in from the left and out to the right.
  Rect get truckRect {
    final w = field.x * .26, h = field.y * .17;
    final parkX = field.x * .37;
    final p = _phase;
    double x;
    if (p < arrive) {
      x = -w + (parkX + w) * _ease(p / arrive);
    } else if (p < arrive + park) {
      x = parkX;
    } else if (p < arrive + park + leave) {
      x = parkX + (field.x - parkX) * _ease((p - arrive - park) / leave);
    } else {
      x = field.x + 10;
    }
    return Rect.fromLTWH(x, field.y * .16, w, h);
  }

  static double _ease(double k) => k * k * (3 - 2 * k);

  /// Whether [cat] was dropped onto the waiting truck.
  bool onTruck(CatComponent cat) =>
      truckParked && truckRect.inflate(10).contains(cat.center.toOffset());

  // ---------------------------------------------------------------- drawing

  /// Under the cats: flood water and the truck.
  void renderBack(Canvas canvas) {
    final top = waterTop;
    if (top < field.y) {
      final water = Rect.fromLTWH(0, top, field.x, field.y - top);
      canvas.drawRect(water, Paint()..color = const Color(0x8C3E6F97));
      final wave = Paint()
        ..color = const Color(0x99BFE0F2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      final path = Path()..moveTo(0, top);
      for (var x = 0.0; x <= field.x; x += 20) {
        path.lineTo(x, top + sin(time * 3 + x * .05) * 3);
      }
      canvas.drawPath(path, wave);
      // Rain rings on the water.
      for (var i = 0; i < 10; i++) {
        final k = (time * .8 + i * .37) % 1;
        final p = Offset((i * 157.0 + time * 13) % field.x,
            top + 12 + (i * 53.0) % max(1, field.y - top - 16));
        canvas.drawOval(
            Rect.fromCenter(center: p, width: 6 + 16 * k, height: 3 + 6 * k),
            Paint()
              ..color = Color.fromRGBO(220, 240, 255, .5 * (1 - k))
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.2);
      }
    }
    _truck(canvas);
  }

  /// Side view facing right, the way it drives: open cargo bed behind, cab
  /// with a sloped windscreen and headlight at the front.
  void _truck(Canvas canvas) {
    final r = truckRect;
    if (r.left > field.x || r.right < 0) return;
    final w = r.width, h = r.height;
    Offset at(double x, double y) => Offset(r.left + w * x, r.top + h * y);
    Paint fill(int c) => Paint()..color = Color(c);
    final line = Paint()
      ..color = const Color(0xFF2E3542)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round;
    canvas.drawOval(
        Rect.fromLTRB(r.left - 4, r.bottom - 6, r.right + 6, r.bottom + 10),
        fill(0x55101828));

    // Cargo bed: low walls with a warm blanket where rescued cats ride.
    final bed = Rect.fromPoints(at(0, .34), at(.64, .84));
    canvas.drawRRect(RRect.fromRectAndRadius(bed, const Radius.circular(6)),
        fill(0xFFF2EBDD));
    final inside = Rect.fromLTRB(
        bed.left + 6, bed.top + 5, bed.right - 6, bed.top + h * .2);
    canvas.drawRRect(RRect.fromRectAndRadius(inside, const Radius.circular(4)),
        fill(truckParked ? 0xFFFFD98A : 0xFFB9B2A5));
    canvas.drawRRect(
        RRect.fromRectAndRadius(bed, const Radius.circular(6)), line);
    // Rails over the bed.
    final rail = Paint()
      ..color = const Color(0xFF8A93A3)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(at(.02, .18), at(.62, .18), rail);
    for (var i = 0; i <= 4; i++) {
      final x = .02 + i * .15;
      canvas.drawLine(at(x, .18), at(x, .36), rail..strokeWidth = 2.4);
    }
    rail.strokeWidth = 3;

    // Cab with roof, sloped windscreen, hood and rounded nose.
    final cab = Path()
      ..moveTo(r.left + w * .64, r.top + h * .86)
      ..lineTo(r.left + w * .64, r.top + h * .12)
      ..quadraticBezierTo(
          r.left + w * .64, r.top + h * .02, r.left + w * .69, r.top + h * .02)
      ..lineTo(r.left + w * .80, r.top + h * .02)
      ..lineTo(r.left + w * .90, r.top + h * .40)
      ..lineTo(r.left + w * .97, r.top + h * .44)
      ..quadraticBezierTo(
          r.left + w * 1.0, r.top + h * .46, r.left + w * 1.0, r.top + h * .56)
      ..lineTo(r.left + w * 1.0, r.top + h * .80)
      ..quadraticBezierTo(
          r.left + w * 1.0, r.top + h * .86, r.left + w * .96, r.top + h * .86)
      ..close();
    canvas.drawPath(cab, fill(0xFFF7F3EA));
    // Red stripe along the whole side.
    canvas.save();
    canvas.clipPath(Path()
      ..addPath(cab, Offset.zero)
      ..addRRect(RRect.fromRectAndRadius(bed, const Radius.circular(6))));
    canvas.drawRect(Rect.fromPoints(at(0, .58), at(1, .68)), fill(0xFFE0533E));
    canvas.restore();
    canvas.drawPath(cab, line);
    // Windscreen and side window.
    canvas.drawPath(
        Path()
          ..moveTo(r.left + w * .785, r.top + h * .09)
          ..lineTo(r.left + w * .865, r.top + h * .40)
          ..lineTo(r.left + w * .785, r.top + h * .40)
          ..close(),
        fill(0xFF8FC3D9));
    canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromPoints(at(.67, .09), at(.765, .40)),
            const Radius.circular(3)),
        fill(0xFF8FC3D9));
    canvas.drawLine(
        at(.70, .12),
        at(.73, .30),
        Paint()
          ..color = const Color(0x99FFFFFF)
          ..strokeWidth = 2);
    // Door seam and handle, cross on the door.
    canvas.drawLine(at(.775, .44), at(.775, .82), line..strokeWidth = 1.2);
    canvas.drawLine(at(.68, .48), at(.72, .48), line..strokeWidth = 2);
    final cross = at(.71, .7), red = fill(0xFFE0533E);
    canvas.drawCircle(cross, h * .1, fill(0xFFF7F3EA));
    canvas.drawRect(
        Rect.fromCenter(center: cross, width: h * .14, height: h * .045), red);
    canvas.drawRect(
        Rect.fromCenter(center: cross, width: h * .045, height: h * .14), red);
    // Headlight, grille and bumper at the front.
    canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromPoints(at(.955, .48), at(.995, .56)),
            const Radius.circular(3)),
        fill(0xFFFFE9A6));
    canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromPoints(at(.62, .82), at(1.01, .9)),
            const Radius.circular(3)),
        fill(0xFF6B7380));
    canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromPoints(at(-.01, .82), at(.06, .9)),
            const Radius.circular(3)),
        fill(0xFF6B7380));
    canvas.drawCircle(at(.015, .66), h * .04, fill(0xFFE0533E));
    // Light bar on the roof flashes red and blue.
    final flash = (time * 4).floor().isEven;
    final bar = Rect.fromPoints(at(.67, -.07), at(.79, .02));
    canvas.drawRRect(RRect.fromRectAndRadius(bar, const Radius.circular(3)),
        fill(0xFF2E3542));
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTRB(
                bar.left + 1.5, bar.top + 1.5, bar.center.dx, bar.bottom),
            const Radius.circular(2)),
        fill(flash ? 0xFFFF5A44 : 0xFF6E2A24));
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTRB(
                bar.center.dx, bar.top + 1.5, bar.right - 1.5, bar.bottom),
            const Radius.circular(2)),
        fill(flash ? 0xFF24407A : 0xFF5A9BE0));
    // Wheels with arches.
    for (final x in [.17, .83]) {
      final c = at(x, .9), rad = h * .17;
      canvas.drawCircle(c, rad + 3, fill(0xFF4A5261));
      canvas.drawCircle(c, rad, fill(0xFF262C36));
      canvas.drawCircle(c, rad * .45, fill(0xFFC6C6BB));
    }
    if (truckParked) {
      // Countdown blocks on the rail: the truck leaves when they run out.
      final left = (truckLeavesIn / park * 5).ceil();
      for (var i = 0; i < 5; i++) {
        final x = r.left + w * .05 + i * 13.0;
        canvas.drawRRect(
            RRect.fromRectAndRadius(
                Rect.fromLTWH(x, r.top + h * .18 - 14, 10, 6),
                const Radius.circular(2)),
            Paint()
              ..color = i < left
                  ? (left <= 1
                      ? const Color(0xFFE0533E)
                      : const Color(0xFF6BE07A))
                  : const Color(0x55000000));
      }
    }
  }

  /// Above the cats: rain and the odd lightning flash.
  void renderFront(Canvas canvas) {
    final rain = Paint()
      ..color = const Color(0x66D6E8F5)
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 70; i++) {
      final speed = 380 + (i % 4) * 60.0;
      final x = (i * 61.0 + time * 40) % (field.x + 40) - 20;
      final y = (i * 37.0 + time * speed) % (field.y + 40) - 20;
      canvas.drawLine(Offset(x, y), Offset(x - 5, y + 14), rain);
    }
    final bolt = time % 17;
    if (bolt < .12 || (bolt > .22 && bolt < .3)) {
      canvas.drawRect(Offset.zero & Size(field.x, field.y),
          Paint()..color = const Color(0x55FFFFFF));
    }
  }
}

/// Draws [StormSystem] layers at a fixed depth in the component tree.
class StormLayer extends PositionComponent {
  StormLayer(this.paintLayer, {required int priority})
      : super(priority: priority);
  final void Function(Canvas canvas) paintLayer;

  @override
  void render(Canvas canvas) => paintLayer(canvas);
}
