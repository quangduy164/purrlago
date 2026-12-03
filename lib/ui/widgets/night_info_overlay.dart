import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../game/night_shift/night_run.dart';
import '../../game/night_shift/night_cards.dart';
import '../../game/night_shift/night_relics.dart';
import '../design.dart';
import 'night_card_icons.dart';
import 'night_relic_icon.dart';
import '../../l10n/app_language.dart';

/// The same briefing is opened before a night and by the information button.
/// Every map fills one layout: mission + conditions, three steps, relic slots.
class NightInfoOverlay extends StatelessWidget {
  const NightInfoOverlay({
    super.key,
    required this.run,
    required this.secondsLeft,
    required this.rules,
    required this.lanternBurn,
    required this.onClose,
  });

  final NightRun run;
  final int secondsLeft;
  final List<String> rules;
  final double lanternBurn;
  final VoidCallback onClose;

  static const _paper = DS.cream;
  static const _card = DS.surfaceRaised;
  static const _line = DS.mutedFill;
  static const _green = DS.success;

  List<String> get _notes => rules
      .skip(1)
      .where((r) => r != l10n.nightCatsInLightBehaveBetter)
      .map((r) => r.split(':').first)
      .take(4)
      .toList();

  @override
  Widget build(BuildContext context) => BlockSemantics(
        child: Stack(fit: StackFit.expand, children: [
          const ModalBarrier(dismissible: false, color: DS.barrierWarm),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(DS.spaceMd),
              child: LayoutBuilder(
                builder: (context, box) => Center(
                  child: SizedBox(
                    width: math.min(700, box.maxWidth),
                    height: math.min(330, box.maxHeight),
                    child: Container(
                      decoration: BoxDecoration(
                        color: _paper,
                        borderRadius: BorderRadius.circular(DS.radiusLg),
                        border:
                            Border.all(color: DS.wood, width: DS.borderStrong),
                        boxShadow: const [
                          BoxShadow(
                              color: DS.overlayMedium,
                              blurRadius: 20,
                              offset: Offset(0, 8))
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(children: [
                        _header(),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(
                                DS.spaceMd, DS.spaceSm, DS.spaceMd, DS.space6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(flex: 4, child: _missionColumn()),
                                const SizedBox(width: DS.spaceSm),
                                Expanded(flex: 6, child: _stepsColumn()),
                              ],
                            ),
                          ),
                        ),
                        _footer(),
                      ]),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ]),
      );

  Widget _header() => Container(
        padding: const EdgeInsets.fromLTRB(
            DS.spaceLg, DS.spaceSm, DS.spaceLg, DS.spaceSm),
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [DS.goldEdge, DS.wood]),
        ),
        child: Row(children: [
          const Icon(Icons.nights_stay_rounded, color: DS.gold, size: 24),
          const SizedBox(width: DS.spaceSm),
          Text(l10n.commonNight(run.night),
              style: const TextStyle(
                  color: DS.gold,
                  fontSize: DS.fontDisplay,
                  fontWeight: FontWeight.w900,
                  letterSpacing: .8)),
          const SizedBox(width: DS.spaceSm),
          Expanded(
            child: Text('${run.map.title} · ${run.variant.title}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    color: _paper,
                    fontSize: DS.fontHeading,
                    fontWeight: FontWeight.w800)),
          ),
          if (run.bossNight)
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: DS.spaceSm, vertical: DS.spaceXs),
              decoration: BoxDecoration(
                  color: DS.heart,
                  borderRadius: BorderRadius.circular(DS.radiusMd)),
              child: Text(l10n.nightBossNight,
                  style: const TextStyle(
                      color: DS.white,
                      fontSize: DS.fontSmall,
                      fontWeight: FontWeight.w900)),
            ),
        ]),
      );

  Widget _label(String text, IconData icon) =>
      Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: DS.goldEdge, size: 15),
        const SizedBox(width: DS.spaceXs),
        Text(text,
            style: const TextStyle(
                color: DS.goldEdge,
                fontSize: DS.fontSmall,
                fontWeight: FontWeight.w900,
                letterSpacing: .8)),
      ]);

  Widget _missionColumn() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _label(l10n.nightMission, Icons.flag_rounded),
          const SizedBox(height: DS.spaceXs),
          Container(
            padding: const EdgeInsets.fromLTRB(
                DS.spaceSm, DS.spaceXs, DS.spaceSm, DS.space6),
            decoration: BoxDecoration(
              color: DS.surfaceMuted,
              borderRadius: BorderRadius.circular(DS.radiusMd),
              border: Border.all(color: DS.sage, width: DS.borderMd),
            ),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(l10n.nightRescueCats(run.quota),
                    style: const TextStyle(
                        color: _green,
                        fontSize: DS.fontLarge,
                        fontWeight: FontWeight.w900)),
              ),
              FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.timer_rounded,
                        color: DS.goldEdge, size: 16),
                    const SizedBox(width: DS.spaceXs),
                    Text(l10n.nightWithinSeconds(secondsLeft),
                        style: const TextStyle(
                            color: DS.ink,
                            fontSize: DS.fontHeading,
                            fontWeight: FontWeight.w800)),
                  ])),
              const SizedBox(height: DS.spaceXs),
              Text(run.map.mission,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: DS.ink,
                      fontSize: DS.fontBody,
                      height: 1.2,
                      fontWeight: FontWeight.w700)),
            ]),
          ),
          const SizedBox(height: DS.space6),
          _label(l10n.nightConditions, Icons.auto_awesome_rounded),
          const SizedBox(height: DS.spaceXs),
          Expanded(
            child: SingleChildScrollView(
              child: Wrap(spacing: 5, runSpacing: 5, children: [
                for (final note
                    in _notes.isEmpty ? [l10n.nightNormalNight] : _notes)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: DS.spaceSm, vertical: DS.space2),
                    decoration: BoxDecoration(
                      color: DS.selectedFill,
                      borderRadius: BorderRadius.circular(DS.radiusMd),
                      border: Border.all(color: _line),
                    ),
                    child: Text(note,
                        style: const TextStyle(
                            color: DS.ink,
                            fontSize: DS.fontBody,
                            fontWeight: FontWeight.w800)),
                  ),
              ]),
            ),
          ),
        ],
      );

  Widget _stepsColumn() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _label(l10n.nightHowToPlay, Icons.touch_app_rounded),
          const SizedBox(height: DS.spaceXs),
          for (var i = 0; i < _steps.length; i++) ...[
            if (i > 0) const SizedBox(height: DS.spaceXs),
            Expanded(child: _step(i + 1, _steps[i])),
          ],
        ],
      );
  List<(NightGuideGlyph, String, String)> get _steps => switch (run.map) {
        NightMap.backyard => [
            (
              NightGuideGlyph.lantern,
              l10n.nightLightUp,
              l10n.nightTapLanternToMakeLit
            ),
            (
              NightGuideGlyph.fish,
              l10n.nightLureCats,
              l10n.nightFeedOrPlayWithCats
            ),
            (
              NightGuideGlyph.carry,
              l10n.nightCarryToBed,
              l10n.nightDragCatsToRightBed
            ),
          ],
        NightMap.marketAlley => [
            (
              NightGuideGlyph.marketSignal,
              l10n.nightSignalCarts,
              l10n.nightTapSignWhenCartIs
            ),
            (
              NightGuideGlyph.quiet,
              l10n.nightStayQuiet,
              l10n.nightGuideQuietInfo
            ),
            (
              NightGuideGlyph.carry,
              l10n.nightCarryToBed,
              l10n.nightDragCatsToRightBed
            ),
          ],
        NightMap.rooftops => [
            (
              NightGuideGlyph.fish,
              l10n.nightPlaceFish,
              l10n.nightOnlyOnMiddleRoof
            ),
            (
              NightGuideGlyph.bridge,
              l10n.nightLowerBridges,
              l10n.nightOpenWayForCatsTo
            ),
            (
              NightGuideGlyph.carry,
              l10n.nightCarryToBed,
              l10n.nightDragCatsToRightBed
            ),
          ],
        NightMap.warehouse => [
            (
              NightGuideGlyph.cageBait,
              l10n.nightBait,
              l10n.nightDragFishIntoCage
            ),
            (
              NightGuideGlyph.cageWatch,
              l10n.nightWaitForGreen,
              l10n.nightCatIsFullyInside
            ),
            (
              NightGuideGlyph.cageLock,
              l10n.nightLock,
              l10n.nightTapWhenCageIsGreen
            ),
          ],
        NightMap.clawMachine => [
            (NightGuideGlyph.clawAim, l10n.nightAim, l10n.nightHoldToMoveClaw),
            (
              NightGuideGlyph.clawDrop,
              l10n.nightDropClaw,
              l10n.nightDropOnMiddleOfCat
            ),
            (
              NightGuideGlyph.clawChute,
              l10n.nightToChute,
              l10n.nightCatDroppedInChuteIs
            ),
          ],
        NightMap.station => [
            (
              NightGuideGlyph.stationSign,
              l10n.nightReadSigns,
              l10n.nightSignColourIsCatS
            ),
            (
              NightGuideGlyph.stationMark,
              l10n.nightLineUp,
              l10n.nightTapCatThenTapLine
            ),
            (
              NightGuideGlyph.stationTrain,
              l10n.nightBoard,
              l10n.nightCatsBoardWhenTrainStops
            ),
          ],
        NightMap.harbor => [
            (
              NightGuideGlyph.harborGate,
              l10n.nightSwitchGates,
              l10n.nightTapToChangeWaterS
            ),
            (
              NightGuideGlyph.harborRaft,
              l10n.nightMatchColours,
              l10n.nightRaftFlagMatchesDockColour
            ),
            (
              NightGuideGlyph.harborDock,
              l10n.nightRightDock,
              l10n.nightWrongColourTurnsBack
            ),
          ],
        NightMap.reedGarden => [
            (
              NightGuideGlyph.reedTracks,
              l10n.nightFollowTracks,
              l10n.nightLookAtNewestReedTracks
            ),
            (
              NightGuideGlyph.reedTap,
              l10n.nightTapBehindCats,
              l10n.nightNoisePushesCatsAlong
            ),
            (
              NightGuideGlyph.reedExit,
              l10n.nightToBasket,
              l10n.nightCatReachingExitIsRescued
            ),
          ],
      };

  static const _stepColors = [
    DS.goldLight,
    DS.aqua,
    DS.successSoft,
  ];

  Widget _step(int number, (NightGuideGlyph, String, String) step) {
    final (icon, title, text) = step;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: DS.spaceSm),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(DS.radiusMd),
        border: Border.all(color: _line, width: DS.borderMd),
      ),
      child: Row(children: [
        Text('$number',
            style: const TextStyle(
                color: DS.goldEdge,
                fontSize: DS.fontDisplay,
                fontWeight: FontWeight.w900)),
        const SizedBox(width: DS.space6),
        AspectRatio(
          aspectRatio: 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: DS.spaceXs),
            child: Container(
              decoration: BoxDecoration(
                  color: _stepColors[number - 1], shape: BoxShape.circle),
              padding: const EdgeInsets.all(DS.spaceXs),
              child: NightGuideIcon(icon),
            ),
          ),
        ),
        const SizedBox(width: DS.spaceSm),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: DS.ink,
                          fontSize: DS.fontTitle,
                          fontWeight: FontWeight.w900)),
                  Text(text,
                      style: const TextStyle(
                          color: DS.soft,
                          fontSize: DS.fontBody,
                          fontWeight: FontWeight.w600)),
                ]),
          ),
        ),
      ]),
    );
  }

  /// Three slots, the same number the shop allows; empty ones stay dashed.
  Widget _relicSlot(NightRelic? relic) {
    final box = Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: relic == null ? DS.surfaceMuted : _card,
        borderRadius: BorderRadius.circular(DS.radiusMd),
        border: Border.all(
            color: relic == null ? _line : DS.wood,
            width: relic == null ? DS.borderMd : DS.borderStrong),
      ),
      padding: const EdgeInsets.all(DS.spaceXs),
      child: relic == null
          ? const Icon(Icons.add_rounded, color: _line, size: 20)
          : NightRelicIcon(relic, size: 34),
    );
    if (relic == null) return box;
    return Tooltip(
      triggerMode: TooltipTriggerMode.tap,
      message: '${relic.title}: ${relic.effectOn(run.map)}',
      child: box,
    );
  }

  Widget _footer() {
    final slots = [
      for (var i = 0; i < run.relicSlots; i++)
        i < run.relics.length ? run.relics[i] : null
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(
          DS.spaceMd, DS.spaceSm, DS.spaceMd, DS.spaceSm),
      decoration: const BoxDecoration(
        color: DS.surfaceMuted,
        border: Border(top: BorderSide(color: _line, width: DS.borderMd)),
      ),
      child: Row(children: [
        _label(l10n.nightRelics, Icons.diamond_rounded),
        const SizedBox(width: DS.spaceSm),
        for (final relic in slots) ...[
          _relicSlot(relic),
          const SizedBox(width: DS.space6),
        ],
        const SizedBox(width: DS.spaceXs),
        Expanded(
          child: Text(
              run.relics.isEmpty
                  ? l10n.nightBuyAtShopAfterEven
                  : l10n.nightTapSlotToSeeIts,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  color: DS.soft,
                  fontSize: DS.fontBody,
                  fontWeight: FontWeight.w700)),
        ),
        const SizedBox(width: DS.spaceSm),
        ElevatedButton.icon(
          style: DS.primary.copyWith(
              minimumSize: const WidgetStatePropertyAll(Size(140, 42))),
          onPressed: onClose,
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(l10n.commonStart),
        ),
      ]),
    );
  }
}
