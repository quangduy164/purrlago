import 'package:material_ui/material_ui.dart';
import '../../fishing/fishing_controller.dart';
import 'fishing_action_button.dart';
import '../design.dart';
import '../../l10n/app_language.dart';

class FishingControls extends StatelessWidget {
  const FishingControls({super.key, required this.controller});
  final FishingController controller;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(
            width: 144,
            height: 80,
            child: Stack(
              children: [
                if (controller.canSail)
                  Positioned(
                      left: 0,
                      top: 12,
                      child: Column(children: [
                        FishingActionButton(
                            tool: FishingTool.bait,
                            tooltip: controller.useLegendaryBait
                                ? l10n.fishLegendaryBaitOnTapTo
                                : l10n.fishLegendaryBaitOffTapTo,
                            active: controller.useLegendaryBait,
                            onPressed: controller.preparingCast
                                ? null
                                : controller.toggleLegendaryBait),
                        Text('${controller.collection.legendaryBait}',
                            style: TextStyle(
                                color: controller.useLegendaryBait
                                    ? DS.goldLight
                                    : DS.cream,
                                fontSize: DS.fontBody,
                                fontWeight: FontWeight.w900,
                                shadows: const [
                                  Shadow(color: DS.inkDeep, blurRadius: 3)
                                ])),
                      ])),
                Align(alignment: Alignment.centerRight, child: _action()),
              ],
            )));
  }

  Widget _action() => switch (controller.phase) {
        FishingPhase.reeling => FishingActionButton(
            tool: FishingTool.reel,
            tooltip: l10n.fishHoldToReelReleaseTo,
            primary: true,
            active: controller.pulling,
            rotation: controller.pulling ? controller.clock * 6 : 0,
            onHoldChanged: controller.setPulling),
        FishingPhase.waiting || FishingPhase.bite => FishingActionButton(
            tool: FishingTool.hook,
            tooltip: l10n.fishStrike,
            primary: true,
            alert: controller.phase == FishingPhase.bite,
            onPressed: controller.hook),
        FishingPhase.saving => FishingActionButton(
            tool: FishingTool.save,
            tooltip: controller.error == null
                ? l10n.fishSavingFishShort
                : l10n.fishSaved,
            primary: true,
            busy: controller.error == null,
            onPressed: controller.error == null ? null : controller.retrySave),
        _ => FishingActionButton(
            tool: FishingTool.rod,
            tooltip: l10n.fishFishHere,
            primary: true,
            busy: controller.preparingCast,
            onPressed: controller.preparingCast ||
                    controller.phase == FishingPhase.casting
                ? null
                : controller.castHere),
      };
}
