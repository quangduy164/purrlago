import 'package:material_ui/material_ui.dart';

import '../../game/cat_herd/herd_round.dart';
import '../design.dart';
import 'coin_icon.dart';
import 'game_glyphs.dart';
import 'round_button.dart';
import 'game_surfaces.dart';
import '../../l10n/app_language.dart';

/// Results use the actual round counters and show the saved round reward.
class HerdResultOverlay extends StatelessWidget {
  const HerdResultOverlay({
    super.key,
    required this.round,
    this.coinReward = 0,
    required this.onReplay,
    required this.onMap,
    required this.onHome,
  });

  final HerdRound round;
  final int coinReward;
  final VoidCallback onReplay, onMap, onHome;

  @override
  Widget build(BuildContext context) {
    final won = round.won;
    final tutorialDone = round.isTutorial && won;
    final complete = round.delivered >= round.catCount;
    final color = won ? DS.success : DS.danger;
    final seconds = round.time.floor();
    final time = '${(seconds ~/ 60).toString().padLeft(2, '0')}:'
        '${(seconds % 60).toString().padLeft(2, '0')}';
    final title = tutorialDone
        ? l10n.herdPracticeComplete
        : won
            ? (complete ? l10n.herdWholeHerdIsHome : l10n.herdHomeSafe)
            : l10n.herdTryAgain;
    final subtitle = tutorialDone
        ? l10n.herdTutorialDoneInfo
        : won
            ? l10n.herdYouBroughtFriendsHome(round.delivered)
            : l10n.herdLostInfo;
    final hint = tutorialDone
        ? l10n.herdOnMainMapsPickUp(HerdRound.requiredCats)
        : !won
            ? l10n.herdPickUpAtLeastCats(round.minimumToHome)
            : complete
                ? l10n.herdNoOneLeftBehindWhole
                : l10n.herdNextTimeTryToGather(round.catCount);

    return BlockSemantics(
      child: Material(
        color: DS.scrim,
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(DS.spaceLg),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Container(
                  width: DS.resultWidth,
                  padding: const EdgeInsets.all(DS.spaceLg),
                  decoration: DS.card.copyWith(color: DS.cream),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Row(children: [
                      Icon(Icons.place_rounded,
                          color: round.map.color, size: 17),
                      const SizedBox(width: DS.spaceXs),
                      Expanded(
                        child: Text(round.map.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: DS.soft,
                                fontSize: DS.fontCaption,
                                fontWeight: FontWeight.w800)),
                      ),
                      GameBadge(won ? l10n.herdComplete : l10n.herdNotComplete,
                          color: color),
                    ]),
                    const SizedBox(height: DS.spaceSm),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: DS.spaceSm),
                      child: Column(children: [
                        Semantics(
                          liveRegion: true,
                          child: Text(title,
                              textAlign: TextAlign.center,
                              style: DS.title.copyWith(color: color)),
                        ),
                        const SizedBox(height: DS.spaceXs),
                        Text(subtitle,
                            textAlign: TextAlign.center,
                            style: DS.bodyText.copyWith(color: DS.soft)),
                      ]),
                    ),
                    const SizedBox(height: DS.spaceMd),
                    Row(children: [
                      Expanded(
                          child: _stat(Icons.pets_rounded, l10n.herdBroughtHome,
                              '${round.delivered}/${round.catCount}', color)),
                      const SizedBox(width: DS.spaceSm),
                      Expanded(
                          child: _stat(Icons.emoji_events_rounded,
                              l10n.herdScore, '${round.score}', DS.goldEdge)),
                      const SizedBox(width: DS.spaceSm),
                      Expanded(
                          child: _stat(Icons.timer_outlined, l10n.commonTime,
                              time, DS.soft)),
                    ]),
                    if (coinReward > 0) ...[
                      const SizedBox(height: DS.spaceSm),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: DS.spaceSm, vertical: DS.spaceSm),
                        decoration: BoxDecoration(
                          color: DS.gold.withValues(alpha: .16),
                          borderRadius: BorderRadius.circular(DS.radiusMd),
                        ),
                        child: Row(children: [
                          const CoinIcon(size: 22),
                          const SizedBox(width: DS.spaceSm),
                          Expanded(
                            child: Text(
                              l10n.herdRegionClearBonusCoins(coinReward),
                              style: DS.captionText.copyWith(
                                  color: DS.goldDeep,
                                  fontWeight: FontWeight.w900),
                            ),
                          ),
                        ]),
                      ),
                    ],
                    const SizedBox(height: DS.spaceSm),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: DS.spaceSm, vertical: DS.spaceSm),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: .08),
                        borderRadius: BorderRadius.circular(DS.radiusMd),
                      ),
                      child: Row(children: [
                        Icon(
                            won
                                ? Icons.check_circle_outline_rounded
                                : Icons.lightbulb_outline_rounded,
                            color: color,
                            size: 18),
                        const SizedBox(width: DS.spaceSm),
                        Expanded(
                            child: Text(hint,
                                style: DS.captionText
                                    .copyWith(color: color, height: 1.3))),
                      ]),
                    ),
                    const SizedBox(height: DS.spaceMd),
                    SizedBox(
                      height: 42,
                      child: Row(children: [
                        RoundButton(
                            glyph: GameGlyph.home,
                            tooltip: l10n.commonHome,
                            size: 38,
                            onPressed: onHome),
                        const SizedBox(width: DS.spaceSm),
                        if (!tutorialDone) ...[
                          OutlinedButton.icon(
                            onPressed: onMap,
                            style: DS.outlined,
                            icon: const Icon(Icons.map_outlined, size: 18),
                            label: Text(l10n.herdMap),
                          ),
                          const SizedBox(width: DS.spaceSm),
                        ],
                        Expanded(
                          child: SizedBox.expand(
                            child: ElevatedButton.icon(
                              onPressed: tutorialDone ? onMap : onReplay,
                              style: DS.primary,
                              icon: Icon(
                                  tutorialDone
                                      ? Icons.explore_rounded
                                      : Icons.replay_rounded,
                                  size: 20),
                              label: Text(tutorialDone
                                  ? l10n.herdChooseMap
                                  : l10n.commonPlayAgainCaps),
                            ),
                          ),
                        ),
                      ]),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _stat(IconData icon, String label, String value, Color color) =>
      GameStat(
          icon: Icon(icon, color: color, size: DS.iconMd),
          label: label,
          value: value);
}
