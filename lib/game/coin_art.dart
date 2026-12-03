import 'package:flutter/painting.dart';

/// Purrlago coin: a gold coin stamped with a "P", drawn in a 32x32 box like
/// the silver moonlight token.
/// [dim] greys it out (not enough coins).
void paintCoin(Canvas canvas, Rect bounds, {bool dim = false}) {
  canvas.save();
  canvas.translate(bounds.left, bounds.top);
  canvas.scale(bounds.width / 32, bounds.height / 32);
  final light = dim ? const Color(0xFFE2DCCF) : const Color(0xFFFFE89A);
  final mid = dim ? const Color(0xFFBDB3A2) : const Color(0xFFFFC24D);
  final deep = dim ? const Color(0xFF94897A) : const Color(0xFFD9962A);
  final rimColor = dim ? const Color(0xFF7D7466) : const Color(0xFF9A6028);
  // Drop shadow.
  canvas.drawCircle(
      const Offset(16, 17.6), 13.4, Paint()..color = const Color(0x40402616));
  // Coin face.
  canvas.drawCircle(
      const Offset(16, 15.5),
      13.4,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [light, mid, deep],
        ).createShader(const Rect.fromLTWH(2.6, 2.1, 26.8, 26.8)));
  canvas.drawCircle(
      const Offset(16, 15.5),
      13.4,
      Paint()
        ..color = rimColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8);
  // Raised inner ring.
  canvas.drawCircle(
      const Offset(16, 15.5),
      10.2,
      Paint()
        ..color = deep.withValues(alpha: .55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1);
  // Embossed "P" for Purrlago: a thick rounded stroke, darker than the
  // face, with a light edge underneath so it looks stamped.
  final letter = Path()
    ..moveTo(13, 22.2)
    ..lineTo(13, 9.4)
    ..lineTo(17.2, 9.4)
    ..cubicTo(21.6, 9.4, 21.6, 16.4, 17.2, 16.4)
    ..lineTo(13, 16.4);
  Paint stroke(Color c) => Paint()
    ..color = c
    ..style = PaintingStyle.stroke
    ..strokeWidth = 3.3
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  canvas.save();
  canvas.translate(.5, .8);
  canvas.drawPath(letter, stroke(light.withValues(alpha: .85)));
  canvas.restore();
  canvas.drawPath(letter, stroke(deep)); // Shine.
  canvas.drawArc(
      const Rect.fromLTWH(4.6, 4.1, 22.8, 22.8),
      -2.85,
      1.25,
      false,
      Paint()
        ..color = const Color(0xCCFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 1.7);
  canvas.restore();
}
