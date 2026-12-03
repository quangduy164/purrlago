import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../audio/game_audio.dart';
import '../../game/night_shift/night_game.dart';
import '../../game/night_shift/night_cards.dart';
import '../../game/night_shift/night_relics.dart';
import '../design.dart';
import 'night_card_icons.dart';
import 'silver_token_icon.dart';
import '../../l10n/app_language.dart';

/// Compact three-choice draft; long-press reveals the complete combo text.
class NightCardsOverlay extends StatefulWidget {
  const NightCardsOverlay({super.key, required this.game});
  final NightGame game;

  @override
  State<NightCardsOverlay> createState() => _NightCardsOverlayState();
}

class _NightCardsOverlayState extends State<NightCardsOverlay> {
  Timer? _unlockTimer;
  bool _canChoose = false;
  NightGame get game => widget.game;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _unlockTimer = Timer(const Duration(seconds: 2), () {
        if (mounted) setState(() => _canChoose = true);
      });
    });
  }

  @override
  void dispose() {
    _unlockTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final run = game.run!;
    final taken = [
      for (final card in run.cards.toSet()) '${card.title} ×${run.count(card)}',
    ];
    return BlockSemantics(
      child: Stack(fit: StackFit.expand, children: [
        const ModalBarrier(dismissible: false, color: DS.scrim),
        SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(DS.spaceMd),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Material(
                  color: Colors.transparent,
                  child: SizedBox(
                    width: 612,
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Row(children: [
                        Expanded(
                            child: Text(
                                l10n.nightPickCardNightCleared(run.night),
                                style: const TextStyle(
                                    color: DS.cream,
                                    fontSize: DS.fontTitle,
                                    fontWeight: FontWeight.w900))),
                        const SilverTokenIcon(size: 23),
                        const SizedBox(width: DS.spaceXs),
                        Text(l10n.nightWallet(run.lastSilverReward, run.silver),
                            style: const TextStyle(
                                color: DS.cream,
                                fontSize: DS.fontBody,
                                fontWeight: FontWeight.w800)),
                      ]),
                      const SizedBox(height: DS.spaceXs),
                      Row(children: [
                        Expanded(
                            child: Text(
                                l10n.nightNextNight(
                                    run.mapFor(run.night + 1).title),
                                style: const TextStyle(
                                    color: DS.gold, fontSize: DS.fontBody))),
                        if (run.night.isEven)
                          Text(l10n.nightVisitShopAfterPicking,
                              style: const TextStyle(
                                  color: DS.cream, fontSize: DS.fontCaption)),
                      ]),
                      const SizedBox(height: DS.spaceMd),
                      if (game.cardOffer.isEmpty) ...[
                        Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: DS.spaceXl),
                            child: Text(l10n.nightEveryCardIsFullyUpgraded,
                                style: const TextStyle(color: DS.cream))),
                        ElevatedButton.icon(
                            onPressed:
                                _canChoose ? game.continueWithoutCard : null,
                            icon: const Icon(Icons.arrow_forward_rounded),
                            label: Text(l10n.commonContinue)),
                      ] else
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (final card in game.cardOffer) _card(card),
                            ]),
                      const SizedBox(height: DS.spaceSm),
                      Row(children: [
                        Expanded(
                            child: Text(
                                _canChoose
                                    ? l10n.nightPick1CardHoldCard
                                    : l10n.nightPreviewCardsPickingOpensIn,
                                style: const TextStyle(
                                    color: DS.cream,
                                    fontSize: DS.fontCaption))),
                        if (taken.isNotEmpty)
                          Tooltip(
                              message: taken.join('\n'),
                              child: Text(
                                  l10n.nightDeckHoldToView(run.cards.length),
                                  style: const TextStyle(
                                      color: DS.cream,
                                      fontSize: DS.fontCaption))),
                      ]),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _card(NightCard card) {
    final run = game.run!;
    final deal = card.isDeal;
    final combos = [
      ...run.relics.where((r) => r.cardCombos.containsKey(card)),
      ...NightRelic.values.where(
          (r) => !run.relics.contains(r) && r.cardCombos.containsKey(card)),
    ];
    final combo = combos.isNotEmpty ? combos.first : null;
    final details = [
      card.title,
      card.perk,
      if (card.cost != null) l10n.nightTradeOff(card.cost!),
      if (card.paysOnPick) l10n.nightPickNowMoonlight(NightCard.mapCardBonus),
      for (final relic in combos) '${relic.title}: ${relic.cardCombos[card]}',
      if (card.comboHint != null) card.comboHint!,
    ].join('\n');
    final ink = deal ? DS.cream : DS.ink;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DS.spaceMd),
      child: Tooltip(
        message: details,
        child: InkWell(
          borderRadius: BorderRadius.circular(DS.radiusMd),
          onTap: _canChoose
              ? () {
                  GameAudio.instance.play(GameSound.click);
                  game.chooseCard(card);
                }
              : null,
          child: Container(
            width: 180,
            height: 230,
            padding: const EdgeInsets.all(DS.spaceSm),
            decoration: BoxDecoration(
              color: deal ? DS.mystery : DS.cream,
              borderRadius: BorderRadius.circular(DS.radiusMd),
              border: Border.all(
                  color: deal ? DS.gold : DS.wood, width: DS.borderStrong),
              boxShadow: DS.cardShadow,
            ),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                      deal
                          ? l10n.nightDeal
                          : card.map != null
                              ? l10n.nightMapCard
                              : l10n.nightGeneral,
                      style: TextStyle(
                          color: deal ? DS.gold : DS.soft,
                          fontSize: DS.fontMicro,
                          fontWeight: FontWeight.w900,
                          letterSpacing: .5)),
                  const SizedBox(height: DS.spaceXs),
                  NightCardIcon(card, size: 38),
                  const SizedBox(height: DS.spaceXs),
                  Text(card.title,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: ink,
                          fontSize: DS.fontBody,
                          height: 1.15,
                          fontWeight: FontWeight.w900)),
                  const SizedBox(height: DS.spaceSm),
                  Expanded(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: SizedBox(
                          width: 156,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(card.perk,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: deal ? DS.successSoft : DS.success,
                                      fontSize: DS.fontSmall,
                                      height: 1.25,
                                      fontWeight: FontWeight.w800)),
                              if (card.paysOnPick) ...[
                                const SizedBox(height: DS.spaceXs),
                                Text(
                                    l10n.nightPickNowMoonlight(
                                        NightCard.mapCardBonus),
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        color: DS.goldEdge,
                                        fontSize: DS.fontCaption,
                                        fontWeight: FontWeight.w800)),
                              ],
                              if (card.cost != null) ...[
                                const SizedBox(height: DS.spaceXs),
                                Text(l10n.nightTradeOff(card.cost!),
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        color: DS.chatError,
                                        fontSize: DS.fontCaption,
                                        height: 1.2,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: DS.spaceSm),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: DS.spaceSm, vertical: DS.space6),
                    decoration: BoxDecoration(
                        color: deal ? DS.highlightSoft : DS.surfaceMuted,
                        borderRadius: BorderRadius.circular(DS.radiusSm)),
                    child: Row(children: [
                      Icon(
                          combo != null
                              ? Icons.auto_awesome_rounded
                              : Icons.info_outline_rounded,
                          color: deal ? DS.gold : DS.soft,
                          size: 13),
                      const SizedBox(width: DS.spaceXs),
                      Expanded(
                          child: Text(
                              combo != null
                                  ? run.relics.contains(combo)
                                      ? l10n.nightPairingWith(combo.title)
                                      : l10n.nightPairsWith(combo.title)
                                  : card.comboHint != null
                                      ? l10n.nightHasComboHoldToView
                                      : l10n.nightPicked(
                                          run.count(card), card.limit),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: ink,
                                  fontSize: DS.fontMicro,
                                  fontWeight: FontWeight.w700))),
                    ]),
                  ),
                ]),
          ),
        ),
      ),
    );
  }
}
