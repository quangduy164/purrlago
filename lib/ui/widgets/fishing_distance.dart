import '../design.dart';
import 'package:material_ui/material_ui.dart';

class FishingDistance extends StatelessWidget {
  const FishingDistance({super.key, required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Khoảng cách từ cá đến thuyền',
        value: '${((1 - progress) * 100).round()} phần trăm',
        child: Column(children: [
          const Icon(Icons.sailing_rounded,
              size: 23, color: DS.selectionSurface),
          const Text('THUYỀN',
              style: TextStyle(
                  fontSize: DS.fontCaption,
                  fontWeight: FontWeight.w900,
                  color: DS.tealInk)),
          const SizedBox(height: DS.spaceXs),
          Expanded(
              child: Container(
            width: 38,
            decoration: BoxDecoration(
                color: DS.hudGlass,
                borderRadius: BorderRadius.circular(DS.radiusSm),
                border: Border.all(color: DS.hudLine, width: DS.borderStrong)),
            clipBehavior: Clip.antiAlias,
            child: Stack(fit: StackFit.expand, children: [
              FractionallySizedBox(
                  heightFactor: progress,
                  alignment: Alignment.bottomCenter,
                  child: const ColoredBox(color: DS.hudFill)),
              Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: DS.spaceLg, horizontal: DS.spaceXs),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                          6,
                          (_) => const Align(
                              alignment: Alignment.centerRight,
                              child: SizedBox(
                                  width: 7,
                                  height: 1,
                                  child: ColoredBox(color: DS.hudLineSoft)))))),
              Padding(
                  padding: const EdgeInsets.symmetric(vertical: DS.spaceXs),
                  child: Align(
                      alignment: Alignment(0, 1 - progress * 2),
                      child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                              color: DS.hudAccent,
                              borderRadius: BorderRadius.circular(DS.radiusSm)),
                          child: const Icon(Icons.set_meal_rounded,
                              size: 21, color: DS.goldLight)))),
            ]),
          )),
          const SizedBox(height: DS.spaceXs),
          Text('${((1 - progress) * 100).round()}%',
              style: const TextStyle(
                  fontSize: DS.fontValue,
                  fontWeight: FontWeight.w900,
                  color: DS.tealInk)),
          const Text('CÒN LẠI',
              style: TextStyle(
                  fontSize: DS.fontCaption,
                  fontWeight: FontWeight.w800,
                  color: DS.tealInk)),
        ]),
      );
}
