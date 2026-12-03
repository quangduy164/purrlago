import 'package:material_ui/material_ui.dart';

import '../../game/night_shift/night_game.dart';
import '../../game/night_shift/night_run.dart';
import '../../game/night_shift/night_relics.dart';
import '../design.dart';
import 'night_relic_icon.dart';
import 'night_relic_stall_painter.dart';
import 'silver_token_icon.dart';
import '../../l10n/app_language.dart';

/// Moon-market relic stall between nights. Laid out on the stall painter's
/// 740×370 canvas and scaled down to fit: wallet and reroll on top, three
/// counter cards in the middle, the relic bag as square frames on the shelf.
class NightRelicShop extends StatefulWidget {
  const NightRelicShop({super.key, required this.game});
  final NightGame game;

  @override
  State<NightRelicShop> createState() => _NightRelicShopState();
}

const _boardW = 740.0, _boardH = 370.0;
const _cardTop = 104.0, _cardH = 148.0, _cardW = 172.0, _cardGap = 18.0;
const _bagTop = 252.0, _slot = 46.0, _slotGap = 8.0, _bagLeft = 118.0;

class _NightRelicShopState extends State<NightRelicShop> {
  NightRelic? _selectedRelic;

  NightGame get game => widget.game;
  NightRun get run => game.run!;

  void _refresh(bool changed) {
    if (changed) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final offer = game.shopOffer;
    final cardsLeft = (_boardW -
            offer.length * _cardW -
            (offer.length - 1).clamp(0, 9) * _cardGap) /
        2;
    final selected = _selectedRelic;
    return BlockSemantics(
      child: Stack(fit: StackFit.expand, children: [
        const ModalBarrier(dismissible: false, color: DS.barrierNight),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(DS.spaceSm),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Material(
                  color: Colors.transparent,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    SizedBox(
                      width: _boardW,
                      height: _boardH,
                      child: Stack(clipBehavior: Clip.none, children: [
                        const Positioned.fill(
                            child: CustomPaint(painter: RelicStallPainter())),
                        Positioned(
                          left: 170,
                          right: 170,
                          top: 22,
                          child: Text(l10n.nightMoonlightRelics,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  color: DS.cream,
                                  fontSize: DS.fontTitle,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.2)),
                        ),
                        Positioned(left: 48, top: 66, child: _wallet()),
                        Positioned(right: 48, top: 62, child: _reroll()),
                        for (var i = 0; i < offer.length; i++)
                          Positioned(
                            left: cardsLeft + i * (_cardW + _cardGap),
                            top: _cardTop,
                            width: _cardW,
                            height: _cardH,
                            child: _card(offer[i]),
                          ),
                        Positioned(
                            left: 44, top: _bagTop + 6, child: _bagLabel()),
                        for (var i = 0; i < run.relicSlots; i++)
                          Positioned(
                            left: _slotX(i),
                            top: _bagTop,
                            width: _slot,
                            height: _slot,
                            child: _bagSlot(i),
                          ),
                        if (run.relicSlots < NightRun.maxRelicSlots)
                          Positioned(
                            left: _slotX(run.relicSlots),
                            top: _bagTop,
                            width: _slot,
                            height: _slot,
                            child: _slotOffer(),
                          ),
                        Positioned(
                          right: 44,
                          top: _bagTop + 5,
                          width: 176,
                          height: 36,
                          child: ElevatedButton.icon(
                            style: DS.primary,
                            onPressed: game.leaveNightShop,
                            icon: const Icon(Icons.arrow_forward_rounded,
                                size: 18),
                            label: Text(l10n.nightContinueNight(run.night + 1),
                                style: const TextStyle(
                                    fontSize: DS.fontBody,
                                    fontWeight: FontWeight.w900)),
                          ),
                        ),
                        if (selected != null &&
                            run.relics.contains(selected)) ...[
                          Positioned.fill(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () =>
                                  setState(() => _selectedRelic = null),
                              child: const ColoredBox(color: DS.overlayLight),
                            ),
                          ),
                          _popover(selected),
                        ],
                      ]),
                    ),
                    const SizedBox(height: DS.space6),
                    Text(l10n.nightBuyRelicYouOwnTo,
                        style: const TextStyle(
                            color: DS.nightTextSoft, fontSize: DS.fontCaption)),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  double _slotX(int i) => _bagLeft + i * (_slot + _slotGap);

  Widget _wallet() => Container(
        padding: const EdgeInsets.fromLTRB(
            DS.spaceXs, DS.spaceXs, DS.spaceSm, DS.spaceXs),
        decoration: BoxDecoration(
            color: DS.nightGlass,
            borderRadius: BorderRadius.circular(DS.radiusMd),
            border: Border.all(color: DS.nightTextSoft)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const SilverTokenIcon(size: 22),
          const SizedBox(width: DS.spaceXs),
          Text('${run.silver}',
              style: const TextStyle(
                  color: DS.nightText,
                  fontSize: DS.fontHeading,
                  fontWeight: FontWeight.w900)),
        ]),
      );

  /// Round reroll button; the price sits on a small tag under it.
  Widget _reroll() {
    final price = run.rerollPrice;
    final ok = run.silver >= price;
    return Tooltip(
      message: l10n.nightRefreshCounterMoonlight(price),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Material(
          color: ok ? DS.gold : DS.nightMuted,
          shape: const CircleBorder(
              side:
                  BorderSide(color: DS.nightCardEdge, width: DS.borderStrong)),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: ok ? () => _refresh(game.rerollShop()) : null,
            child: const SizedBox.square(
                dimension: 34,
                child: Icon(Icons.refresh_rounded, color: DS.ink, size: 22)),
          ),
        ),
        const SizedBox(height: DS.space2),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: DS.spaceXs),
          decoration: BoxDecoration(
              color: DS.nightGlass,
              borderRadius: BorderRadius.circular(DS.radiusSm)),
          child: Text('$price',
              style: const TextStyle(
                  color: DS.nightText,
                  fontSize: DS.fontCaption,
                  fontWeight: FontWeight.w900)),
        ),
      ]),
    );
  }

  Widget _bagLabel() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.nightBag,
                style: const TextStyle(
                    color: DS.goldLight,
                    fontSize: DS.fontSmall,
                    fontWeight: FontWeight.w900,
                    letterSpacing: .8)),
            Text('${run.relics.length}/${run.relicSlots}',
                style: const TextStyle(
                    color: DS.nightCardText,
                    fontSize: DS.fontBody,
                    fontWeight: FontWeight.w900)),
          ]);

  BoxDecoration _frame({bool lit = false}) => BoxDecoration(
        color: DS.nightCard,
        borderRadius: BorderRadius.circular(DS.radiusSm),
        border: Border.all(
            color: lit ? DS.goldLight : DS.soft, width: DS.borderStrong),
      );

  /// Square bag frame: the relic icon with its tier as dots.
  Widget _bagSlot(int index) {
    if (index >= run.relics.length) {
      return DecoratedBox(
        decoration: _frame(),
        child: const Icon(Icons.add_circle_outline_rounded,
            color: DS.nightCardMuted, size: 18),
      );
    }
    final relic = run.relics[index];
    final tier = run.relicLevel(relic);
    return Tooltip(
      message: l10n.nightRelicTier(relic.title, tier),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(DS.radiusSm),
          onTap: () => setState(() => _selectedRelic = relic),
          child: Ink(
            decoration: _frame(lit: _selectedRelic == relic),
            child: Stack(alignment: Alignment.center, children: [
              Padding(
                padding: const EdgeInsets.only(bottom: DS.space6),
                child: NightRelicIcon(relic, size: 30),
              ),
              Positioned(bottom: 3, child: _tierDots(tier)),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _tierDots(int tier) => Row(mainAxisSize: MainAxisSize.min, children: [
        for (var i = 1; i <= 3; i++)
          Container(
            width: 5,
            height: 5,
            margin: const EdgeInsets.symmetric(horizontal: 1),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i <= tier ? DS.gold : DS.nightMuted),
          ),
      ]);

  /// Extra bag slot for sale until the bag reaches its maximum size.
  Widget _slotOffer() {
    final ok = run.silver >= NightRun.slotPrice;
    return Tooltip(
      message: l10n.nightUnlock1MoreBagSlot(NightRun.slotPrice),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(DS.radiusSm),
          onTap: ok ? () => _refresh(game.buyRelicSlot()) : null,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(DS.radiusSm),
              border: Border.all(
                  color: ok ? DS.goldLight : DS.nightMuted,
                  width: DS.borderStrong),
            ),
            child:
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.add_rounded,
                  size: 18, color: ok ? DS.goldLight : DS.mutedText),
              Text('${NightRun.slotPrice}',
                  style: TextStyle(
                      color: ok ? DS.goldLight : DS.mutedText,
                      fontSize: DS.fontCaption,
                      fontWeight: FontWeight.w900)),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _popover(NightRelic relic) {
    final index = run.relics.indexOf(relic);
    final anchor = _slotX(index) + _slot / 2;
    const width = 290.0;
    final left = (anchor - width / 2).clamp(24.0, _boardW - width - 24);
    return Positioned(
      left: left,
      bottom: _boardH - _bagTop + 10,
      width: width,
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned(
          left: anchor - left - 6,
          bottom: -6,
          child: Transform.rotate(
              angle: .785398,
              child: Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                      color: DS.cream,
                      border: Border(
                          right: BorderSide(
                              color: DS.wood, width: DS.borderStrong),
                          bottom: BorderSide(
                              color: DS.wood, width: DS.borderStrong))))),
        ),
        Material(
          color: DS.cream,
          elevation: 12,
          shadowColor: DS.blackSoft,
          borderRadius: BorderRadius.circular(DS.radiusMd),
          child: Container(
            padding: const EdgeInsets.all(DS.spaceMd),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DS.radiusMd),
                border: Border.all(color: DS.wood, width: DS.borderStrong)),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    NightRelicIcon(relic, size: 28),
                    const SizedBox(width: DS.spaceSm),
                    Expanded(child: Text(relic.title, style: DS.headingText)),
                    _tierDots(run.relicLevel(relic)),
                  ]),
                  const SizedBox(height: DS.space6),
                  // Short: the description plus only combos already in play.
                  Text(relic.description,
                      style:
                          DS.captionText.copyWith(color: DS.ink, height: 1.35)),
                  for (final card in relic.comboCards.where(run.has))
                    Text('${card.title}: ${relic.cardCombos[card]}',
                        style: const TextStyle(
                            color: DS.goldEdge,
                            fontSize: DS.fontCaption,
                            fontWeight: FontWeight.w700)),
                  const SizedBox(height: DS.spaceXs),
                  Text(l10n.nightEachLevelAdds(relic.levelPerk),
                      style: const TextStyle(
                          color: DS.success,
                          fontSize: DS.fontCaption,
                          fontWeight: FontWeight.w800)),
                  const SizedBox(height: DS.spaceSm),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: ElevatedButton(
                      style: DS.primary,
                      onPressed: () {
                        if (game.sellRelic(relic)) {
                          setState(() => _selectedRelic = null);
                        }
                      },
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(l10n.nightRelicSell(run.sellPrice(relic)),
                                style: const TextStyle(
                                    fontSize: DS.fontBody,
                                    fontWeight: FontWeight.w900)),
                            const SizedBox(width: DS.spaceXs),
                            const SilverTokenIcon(size: 18),
                          ]),
                    ),
                  ),
                ]),
          ),
        ),
      ]),
    );
  }

  /// Counter card: icon, name, a short line, one tier/combo hint, price.
  Widget _card(NightRelic relic) {
    final owned = run.relics.contains(relic);
    final bought = game.shopBought.contains(relic);
    final full = !owned && run.relics.length >= run.relicSlots;
    final price = run.shopPrice(relic);
    final afford = run.silver >= price;
    final tier = run.relicLevel(relic);
    final combos = relic.comboCards.where(run.has).toList();
    final hint = owned
        ? l10n.nightRelicNextTier(tier + 1, relic.levelPerk)
        : combos.isNotEmpty
            ? l10n.nightPairsWith(combos.first.title)
            : null;
    return Tooltip(
      message: relic.details,
      child: Container(
        padding: const EdgeInsets.fromLTRB(
            DS.spaceSm, DS.spaceSm, DS.spaceSm, DS.spaceSm),
        decoration: BoxDecoration(
          color: bought ? DS.surfaceMuted : DS.selectedFill,
          borderRadius: BorderRadius.circular(DS.radiusMd),
          border: Border.all(
              color: owned || combos.isNotEmpty ? DS.gold : DS.wood,
              width: DS.borderStrong),
        ),
        child: Column(children: [
          Row(children: [
            Opacity(
                opacity: bought ? .45 : 1,
                child: NightRelicIcon(relic, size: 34)),
            const SizedBox(width: DS.space6),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(relic.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: DS.bodyText.copyWith(
                            fontWeight: FontWeight.w900, height: 1.1)),
                    if (owned) _tierDots(tier),
                  ]),
            ),
          ]),
          const SizedBox(height: DS.spaceXs),
          Text(relic.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: DS.captionText
                  .copyWith(height: 1.2, fontSize: DS.fontCaption)),
          const Spacer(),
          if (hint != null)
            Padding(
              padding: const EdgeInsets.only(bottom: DS.spaceXs),
              child: Text(hint,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: DS.success,
                      fontSize: DS.fontCaption,
                      fontWeight: FontWeight.w800)),
            ),
          SizedBox(
            width: double.infinity,
            height: 28,
            child: ElevatedButton(
              style: DS.primary,
              onPressed: bought || full || !afford
                  ? null
                  : () => _refresh(game.buyRelic(relic)),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  if (!bought && !full) ...[
                    const SilverTokenIcon(size: 20),
                    const SizedBox(width: DS.spaceXs),
                  ],
                  Text(
                      bought
                          ? l10n.nightBought
                          : full
                              ? l10n.nightBagFull
                              : owned
                                  ? l10n.nightRelicBuyTier(tier + 1, price)
                                  : '$price',
                      style: const TextStyle(
                          fontSize: DS.fontBody, fontWeight: FontWeight.w900)),
                ]),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
