import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../fishing/fishing_lighting.dart';
import '../design.dart';

/// In-game time for the map header, e.g. "07:30 · Buổi sáng". The 40-minute
/// day moves 0.6 game minutes per second, so it refreshes every second.
class FishingClockChip extends StatefulWidget {
  const FishingClockChip({super.key, this.hourProvider});
  final double Function()? hourProvider;
  @override
  State<FishingClockChip> createState() => _FishingClockChipState();
}

class _FishingClockChipState extends State<FishingClockChip> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hour =
        widget.hourProvider?.call() ?? FishingLighting.gameHour(DateTime.now());
    final day = hour >= 6 && hour < 18;
    return Container(
        padding: const EdgeInsets.symmetric(
            horizontal: DS.spaceSm, vertical: DS.spaceXs),
        decoration: BoxDecoration(
            color: DS.chipDark,
            borderRadius: BorderRadius.circular(DS.radiusLg),
            border: Border.all(color: DS.goldEdge, width: DS.borderMd)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(day ? Icons.wb_sunny_rounded : Icons.nightlight_round,
              size: 16, color: day ? DS.gold : DS.nightTextSoft),
          const SizedBox(width: DS.spaceXs),
          Text(
              '${FishingLighting.clock(hour)} · '
              '${FishingLighting.partOfDay(hour)}',
              style: const TextStyle(
                  color: DS.cream,
                  fontWeight: FontWeight.w800,
                  fontSize: DS.fontBody)),
        ]));
  }
}
