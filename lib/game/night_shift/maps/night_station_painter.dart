import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/painting.dart';
import '../../text_cache.dart';
import '../../../l10n/app_language.dart';
import '../static_layer.dart';
import '../moonlight.dart';
import '../moonlight_art.dart';
import '../../components/cat_component.dart';
import '../night_colors.dart';
import 'night_station.dart';
import 'night_station_scene.dart';

const _ink = Color(0xFF3B2414);
Paint _stroke(Color color, double width) => Paint()
  ..color = color
  ..style = PaintingStyle.stroke
  ..strokeWidth = width
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round;

/// Sign colours are picked to be told apart at a glance, not breed fur.
Color _signColor(String? breed, bool shared) =>
    shared ? const Color(0xFFFFE08A) : nightBreedColor(breed);

void _paw(Canvas c, Offset center, double s, Color color) {
  final paint = Paint()..color = color;
  c.drawOval(
      Rect.fromCenter(
          center: center + Offset(0, s * .22), width: s * .62, height: s * .48),
      paint);
  for (final (dx, dy) in const [
    (-.34, -.16),
    (-.12, -.36),
    (.12, -.36),
    (.34, -.16)
  ]) {
    c.drawOval(
        Rect.fromCenter(
            center: center + Offset(dx * s, dy * s),
            width: s * .2,
            height: s * .26),
        paint);
  }
}

/// Car sign: a coloured plate with a paw, used on posts and on the train.
void paintStationSign(Canvas c, Offset center, String? breed, bool shared,
    {double size = 26, bool empty = false}) {
  final plate = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: size * 1.3, height: size),
      Radius.circular(size * .25));
  c.drawRRect(plate.shift(const Offset(0, 2)),
      Paint()..color = const Color(0x66000000));
  c.drawRRect(plate, Paint()..color = _signColor(breed, shared));
  c.drawRRect(plate, _stroke(_ink, 2));
  if (empty) {
    c.drawLine(center - Offset(size * .3, 0), center + Offset(size * .3, 0),
        _stroke(const Color(0xFFFFF4DA), 2.5));
  } else if (breed == null && !shared) {
    final text = TextCache.layout(
        '?',
        const TextStyle(
            color: Color(0xFFFFF4DA),
            fontSize: 16,
            fontWeight: FontWeight.w900));
    text.paint(c, center - Offset(text.width / 2, text.height / 2));
  } else {
    _paw(c, center, size * .62,
        shared ? const Color(0xFF6A3E1E) : const Color(0xFFFFF4DA));
  }
}

class NightStationBackground extends PositionComponent with HasGameReference {
  NightStationBackground(this.scene) : super(priority: -100);
  final NightStationScene scene;
  final _layer = StaticLayer();

  @override
  void onRemove() {
    _layer.clear();
    super.onRemove();
  }

  @override
  void render(Canvas canvas) {
    final s = game.size.toSize();
    if (s.isEmpty) return;
    _layer.draw(canvas, s, (c) => _paint(c, s));
  }

  void _paint(Canvas c, Size s) {
    c.drawRect(
        Offset.zero & s,
        Paint()
          ..shader = ui.Gradient.linear(Offset.zero, Offset(0, s.height * .2),
              const [Color(0xFF15233D), Color(0xFF2A3554)]));
    // Station wall with warm windows and a roof edge.
    c.drawRect(Rect.fromLTWH(0, s.height * .1, s.width, s.height * .12),
        Paint()..color = const Color(0xFF5B4A4A));
    for (var x = s.width * .06; x < s.width; x += s.width * .16) {
      final w = RRect.fromRectAndRadius(
          Rect.fromLTWH(x, s.height * .125, s.width * .07, s.height * .07),
          const Radius.circular(4));
      c.drawRRect(w, Paint()..color = const Color(0xFFFFD98A));
      c.drawRRect(w, _stroke(_ink, 2));
      c.drawLine(w.outerRect.topCenter, w.outerRect.bottomCenter,
          _stroke(const Color(0xFF8A6235), 1.5));
    }
    c.drawRect(Rect.fromLTWH(0, s.height * .095, s.width, 6),
        Paint()..color = const Color(0xFF2D2230));
    // Platform tiles.
    final platform = Rect.fromLTWH(0, s.height * .22, s.width, s.height * .48);
    c.drawRect(
        platform,
        Paint()
          ..shader = ui.Gradient.linear(
              platform.topCenter,
              platform.bottomCenter,
              const [Color(0xFF6E6A66), Color(0xFF575452)]));
    final tile = _stroke(const Color(0x33FFFFFF), 1);
    for (var x = 0.0; x < s.width; x += 42) {
      c.drawLine(
          Offset(x, platform.top), Offset(x - 18, platform.bottom), tile);
    }
    for (var y = platform.top + 30; y < platform.bottom; y += 30) {
      c.drawLine(Offset(0, y), Offset(s.width, y), tile);
    }
    // Benches.
    for (var i = 0; i < 6; i++) {
      final x = s.width * (.1 + i * .16);
      final bench = RRect.fromRectAndRadius(
          Rect.fromCenter(
              center: Offset(x, s.height * .4),
              width: s.width * .11,
              height: 10),
          const Radius.circular(4));
      c.drawRRect(bench, Paint()..color = const Color(0xFFA06A3A));
      c.drawRRect(bench, _stroke(_ink, 2));
      for (final dx in [-s.width * .04, s.width * .04]) {
        c.drawLine(Offset(x + dx, s.height * .4 + 5),
            Offset(x + dx, s.height * .43), _stroke(_ink, 3));
      }
    }
    // Yellow safety edge and tracks.
    c.drawRect(Rect.fromLTWH(0, s.height * .69, s.width, s.height * .025),
        Paint()..color = const Color(0xFFE8C04A));
    for (var x = 0.0; x < s.width; x += 22) {
      c.drawRect(Rect.fromLTWH(x, s.height * .69, 11, s.height * .025),
          Paint()..color = const Color(0xFF3B3430));
    }
    c.drawRect(Rect.fromLTWH(0, s.height * .715, s.width, s.height * .285),
        Paint()..color = const Color(0xFF252326));
    for (var x = 0.0; x < s.width; x += 26) {
      c.drawRect(Rect.fromLTWH(x, s.height * .79, 14, s.height * .16),
          Paint()..color = const Color(0xFF4A3628));
    }
    for (final y in [s.height * .81, s.height * .93]) {
      c.drawLine(Offset(0, y), Offset(s.width, y),
          _stroke(const Color(0xFF9EA4A8), 3));
    }
  }
}

class NightStationTrain extends PositionComponent with HasGameReference {
  NightStationTrain(this.scene) : super(priority: 75);
  final NightStationScene scene;
  @override
  void render(Canvas canvas) {
    final line = scene.line;
    if (line.phase == TrainPhase.waiting) return;
    final s = game.size;
    final shift = line.offset * s.x;
    final top = s.y * .735, height = s.y * .2;
    final carWidth = s.x * (line.cars == 3 ? .23 : .18);
    for (var car = 0; car < line.cars; car++) {
      final cx = s.x * line.markX(car) + shift;
      final body = RRect.fromRectAndRadius(
          Rect.fromCenter(
              center: Offset(cx, top + height / 2),
              width: carWidth,
              height: height),
          const Radius.circular(10));
      canvas.drawRRect(body, Paint()..color = const Color(0xFF2F6B73));
      canvas.drawRect(Rect.fromLTWH(body.left, body.bottom - 10, body.width, 6),
          Paint()..color = const Color(0xFFE8C04A));
      canvas.drawRRect(body, _stroke(_ink, 2.5));
      final open = line.phase == TrainPhase.stopped;
      final door = Rect.fromCenter(
          center: Offset(cx, top + height * .55),
          width: open ? carWidth * .3 : carWidth * .22,
          height: height * .62);
      canvas.drawRect(
          door,
          Paint()
            ..color = open ? const Color(0xFFFFE6A6) : const Color(0xFF1C3F46));
      canvas.drawRect(door, _stroke(_ink, 2));
      for (final dx in [-carWidth * .32, carWidth * .32]) {
        canvas.drawRRect(
            RRect.fromRectAndRadius(
                Rect.fromCenter(
                    center: Offset(cx + dx, top + height * .38),
                    width: carWidth * .2,
                    height: height * .32),
                const Radius.circular(3)),
            Paint()..color = const Color(0xFFFFD98A));
      }
      paintStationSign(
          canvas, Offset(cx, top + 2), line.signs[car], car == line.sharedCar,
          size: 22);
    }
    // Locomotive coupled in front of the first car, facing left (the way the
    // train drives in and out).
    final firstLeft = s.x * line.markX(0) + shift - carWidth / 2;
    final engineWidth = s.x * .095;
    canvas.drawRect(Rect.fromLTWH(firstLeft - 8, top + height * .62, 10, 6),
        Paint()..color = const Color(0xFF1C2A30));
    paintStationEngine(canvas,
        Rect.fromLTWH(firstLeft - 6 - engineWidth, top, engineWidth, height));
  }
}

/// Side view of the night locomotive in [r], nose to the left: sloped cab
/// glass, headlight with a soft beam, cowcatcher and a pantograph.
void paintStationEngine(Canvas canvas, Rect r) {
  final w = r.width, h = r.height;
  Offset at(double x, double y) => Offset(r.left + w * x, r.top + h * y);
  // Headlight beam on the track ahead.
  canvas.drawPath(
      Path()
        ..moveTo(r.left + 4, r.top + h * .62)
        ..lineTo(r.left - w * .9, r.top + h * .40)
        ..lineTo(r.left - w * .9, r.top + h * .95)
        ..close(),
      Paint()
        ..shader = ui.Gradient.linear(
            Offset(r.left, 0),
            Offset(r.left - w * .9, 0),
            [const Color(0x55FFF0B0), const Color(0x00FFF0B0)]));
  // Pantograph on the roof.
  final arm = _stroke(const Color(0xFF1C2A30), 2);
  canvas.drawLine(at(.55, .02), at(.68, -.16), arm);
  canvas.drawLine(at(.80, .02), at(.68, -.16), arm);
  canvas.drawLine(at(.56, -.16), at(.82, -.16), arm..strokeWidth = 2.5);
  final body = Path()
    ..moveTo(r.right, r.bottom)
    ..lineTo(r.right, r.top + 6)
    ..quadraticBezierTo(r.right, r.top, r.right - 6, r.top)
    ..lineTo(r.left + w * .42, r.top)
    ..cubicTo(r.left + w * .18, r.top, r.left + w * .04, r.top + h * .22,
        r.left, r.top + h * .5)
    ..lineTo(r.left, r.bottom - 8)
    ..quadraticBezierTo(r.left, r.bottom, r.left + 8, r.bottom)
    ..close();
  canvas.drawPath(body, Paint()..color = const Color(0xFF2F6B73));
  canvas.save();
  canvas.clipPath(body);
  // Darker roof band and the yellow stripe shared with the cars.
  canvas.drawRect(Rect.fromLTWH(r.left, r.top, w, h * .12),
      Paint()..color = const Color(0xFF24565D));
  canvas.drawRect(Rect.fromLTWH(r.left, r.bottom - 10, w, 6),
      Paint()..color = const Color(0xFFE8C04A));
  // Yellow-and-dark warning chevrons on the nose.
  canvas.drawRect(Rect.fromLTWH(r.left, r.top + h * .52, w * .16, h * .4),
      Paint()..color = const Color(0xFFE8C04A));
  final dark = _stroke(const Color(0xFF1C2A30), 3);
  for (var i = 0; i < 3; i++) {
    final y = h * (.58 + i * .12);
    canvas.drawLine(at(0, y / h), at(.16, y / h - .08), dark);
  }
  canvas.restore();
  canvas.drawPath(body, _stroke(_ink, 2.5));
  // Sloped cab glass with a glint, then a side window and the cab door.
  final glass = Path()
    ..moveTo(r.left + w * .40, r.top + h * .14)
    ..cubicTo(r.left + w * .22, r.top + h * .14, r.left + w * .12,
        r.top + h * .26, r.left + w * .07, r.top + h * .44)
    ..lineTo(r.left + w * .40, r.top + h * .44)
    ..close();
  canvas.drawPath(glass, Paint()..color = const Color(0xFF9FD3E0));
  canvas.drawPath(glass, _stroke(_ink, 1.8));
  canvas.drawLine(
      at(.30, .19), at(.20, .38), _stroke(const Color(0xCCFFFFFF), 2));
  canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromPoints(at(.48, .14), at(.70, .44)),
          const Radius.circular(3)),
      Paint()..color = const Color(0xFFFFD98A));
  canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromPoints(at(.76, .14), at(.94, .82)),
          const Radius.circular(3)),
      _stroke(_ink, 1.6));
  canvas.drawCircle(at(.79, .52), 1.8, Paint()..color = _ink);
  // Headlight and the cowcatcher under the nose.
  canvas.drawCircle(at(.06, .62), 6, Paint()..color = const Color(0xFFFFF0B0));
  canvas.drawCircle(at(.06, .62), 6, _stroke(_ink, 1.5));
  canvas.drawPath(
      Path()
        ..moveTo(r.left + 2, r.bottom - 4)
        ..lineTo(r.left + w * .3, r.bottom - 4)
        ..lineTo(r.left + w * .3, r.bottom + 4)
        ..lineTo(r.left - 6, r.bottom + 4)
        ..close(),
      Paint()..color = const Color(0xFF1C2A30));
}

class StationSelectionComponent extends PositionComponent
    with HasGameReference {
  StationSelectionComponent(this.scene) : super(priority: 70);
  final NightStationScene scene;
  double _clock = 0;
  @override
  void update(double dt) => _clock += dt;
  @override
  void render(Canvas canvas) {
    // A tag in the sign colour teaches which car each breed needs.
    for (final cat in [...scene.benches, ...scene.marks]) {
      if (cat == null || cat.isDelivered) continue;
      final c = Offset(cat.center.x, cat.position.y + cat.size.y * .93);
      canvas.drawOval(
          Rect.fromCenter(center: c, width: cat.size.x * .62, height: 10),
          Paint()..color = _signColor(cat.catType, false));
      canvas.drawOval(
          Rect.fromCenter(center: c, width: cat.size.x * .62, height: 10),
          _stroke(_ink, 1.5));
      if (scene.line.preview && scene.waitsNextTrain(cat)) {
        _waitBadge(canvas, cat);
      }
    }
    final cat = scene.selected;
    if (cat == null) return;
    final r = 1 + math.sin(_clock * 8) * .06;
    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(cat.center.x, cat.position.y + cat.size.y * .92),
            width: cat.size.x * .95 * r,
            height: 18 * r),
        _stroke(const Color(0xFFFFE08A), 3));
  }
}

/// Small clock over a cat that has no car on the coming train.
void _waitBadge(Canvas canvas, CatComponent cat) {
  final c = Offset(cat.position.x + cat.size.x * .82, cat.position.y + 6);
  canvas.drawCircle(c, 9, Paint()..color = const Color(0xFF5A6370));
  canvas.drawCircle(c, 9, _stroke(const Color(0xFFFFF4DA), 1.6));
  final hand = _stroke(const Color(0xFFFFF4DA), 1.6);
  canvas.drawLine(c, c + const Offset(0, -5), hand);
  canvas.drawLine(c, c + const Offset(3.5, 1.5), hand);
}

class StationMoon extends PositionComponent with HasGameReference {
  StationMoon(this.moon) : super(priority: 84);
  final Moonlight moon;
  @override
  void render(Canvas canvas) => paintMoon(canvas, game.size.toSize(), moon);
}

/// Boarding mark with its car sign post. Taps assign the selected cat.
class StationMarkComponent extends PositionComponent
    with HasGameReference, TapCallbacks {
  StationMarkComponent(this.scene, this.car, {required this.onTapMark})
      : super(priority: 85);
  final NightStationScene scene;
  final int car;
  final void Function(int) onTapMark;
  double _clock = 0;

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    this.size = Vector2(size.x * .17, size.y * .3);
    position =
        Vector2(size.x * scene.line.markX(car) - this.size.x / 2, size.y * .43);
  }

  @override
  void update(double dt) => _clock += dt;
  @override
  void onTapDown(TapDownEvent event) => onTapMark(car);

  @override
  void render(Canvas canvas) {
    final line = scene.line;
    final shared = car == line.sharedCar;
    final sign = line.shownSign(car);
    final known = shared || (sign != null && !line.signsHidden);
    // The boarding mark itself wears the car colour, so a cat standing on it
    // is visibly right or wrong without looking anywhere else.
    final color = known ? _signColor(sign, shared) : const Color(0xFFFFE08A);
    final mark =
        Rect.fromLTWH(size.x * .04, size.y * .6, size.x * .92, size.y * .3);
    final waiting = scene.selected != null && scene.marks[car] == null;
    final pulse = waiting ? .75 + math.sin(_clock * 6) * .2 : .5;
    final shape = RRect.fromRectAndRadius(mark, const Radius.circular(8));
    canvas.drawRRect(
        shape, Paint()..color = color.withValues(alpha: pulse * .6));
    canvas.drawRRect(shape, _stroke(color, 3));
    canvas.drawRRect(shape, _stroke(_ink, 1));
    final label = TextCache.layout(
        l10n.nightTrainCar,
        const TextStyle(
            color: Color(0xFFFFF4DA),
            fontSize: 10,
            fontWeight: FontWeight.w900));
    label.paint(canvas, Offset(mark.left + 6, mark.bottom - label.height - 3));
    paintStationSign(canvas, Offset(mark.right - 16, mark.center.dy),
        line.signsHidden ? null : sign, shared,
        size: 20, empty: !line.signsHidden && sign == null && !shared);
  }
}
