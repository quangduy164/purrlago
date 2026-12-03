import 'package:material_ui/material_ui.dart';

import '../../game/coin_art.dart';
import '../../l10n/app_language.dart';

/// The game's coin ("xu"); use it wherever coins are shown or spent.
class CoinIcon extends StatelessWidget {
  const CoinIcon({super.key, this.size = 20, this.dim = false});
  final double size;

  /// Greyed out, e.g. when the player cannot afford something.
  final bool dim;

  @override
  Widget build(BuildContext context) => Semantics(
        label: l10n.commonCoins,
        image: true,
        child: SizedBox.square(
            dimension: size, child: CustomPaint(painter: _CoinPainter(dim))),
      );
}

class _CoinPainter extends CustomPainter {
  const _CoinPainter(this.dim);
  final bool dim;
  @override
  void paint(Canvas canvas, Size size) =>
      paintCoin(canvas, Offset.zero & size, dim: dim);
  @override
  bool shouldRepaint(_CoinPainter oldDelegate) => oldDelegate.dim != dim;
}
