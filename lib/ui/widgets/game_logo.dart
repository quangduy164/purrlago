import 'package:material_ui/material_ui.dart';

import '../home_theme.dart';
import 'santa_hat_painter.dart';

/// Home logo: the painted "Purrlago" wordmark with a cat tail on the "o".
class GameLogo extends StatelessWidget {
  const GameLogo({super.key, this.christmas = christmasEnabled});

  final bool christmas;
  static const _width = 320.0, _aspect = 1024 / 288;

  @override
  Widget build(BuildContext context) => FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(
          width: _width,
          height: _width / _aspect,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: Image.asset('assets/images/brand/purrlago-logo.webp',
                    filterQuality: FilterQuality.medium),
              ),
              if (christmas)
                Positioned(
                  left: -14,
                  top: -26,
                  width: 64,
                  height: 48.8,
                  child: Transform.rotate(
                    angle: -.22,
                    child: const CustomPaint(painter: SantaHatPainter()),
                  ),
                ),
            ],
          ),
        ),
      );
}
