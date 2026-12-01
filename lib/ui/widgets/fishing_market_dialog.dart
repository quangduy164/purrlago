import 'package:material_ui/material_ui.dart';

import '../../camp/camp_state.dart';
import '../../collection/fish_collection.dart';
import '../../collection/fish_species.dart';
import '../../fishing/fishing_market.dart';
import '../design.dart';
import 'fishing_fish_art.dart';
import 'game_surfaces.dart';
import 'fishing_dialog_kit.dart';
import '../../audio/game_audio.dart';
import 'coin_icon.dart';

/// The floating market's counter: tap a basket fish to sell one, or sell
/// everything at once. Today's wanted species sells for double.
class FishingMarketDialog extends StatefulWidget {
  const FishingMarketDialog({super.key});

  @override
  State<FishingMarketDialog> createState() => _FishingMarketDialogState();
}

class _FishingMarketDialogState extends State<FishingMarketDialog> {
  final _today = DateTime.now();
  bool _busy = false;
  String? _note;

  late final _wanted = FishingMarket.wantedOn(_today);
  List<FishSpecies> get _fish => FishCollection.instance.sellable;

  Future<void> _sell(List<(FishSpecies, int)> lots) async {
    if (_busy) return;
    setState(() => _busy = true);
    var coins = 0, count = 0;
    for (final (fish, n) in lots) {
      final got = await FishingMarket.sell(fish, n, now: _today);
      if (got > 0) {
        coins += got;
        count += n;
      }
    }
    if (!mounted) return;
    if (coins > 0) GameAudio.instance.play(GameSound.fishingCoins);
    setState(() {
      _busy = false;
      _note = coins > 0
          ? 'Đã bán $count con · +$coins xu'
          : 'Chưa bán được, thử lại nhé';
    });
  }

  /// Legendary fish are kept back from "Bán hết": the shrine needs them.
  List<FishSpecies> get _sellAll => [
        for (final f in _fish)
          if (!f.isLegendary) f
      ];
  int get _sellAllCoins => _sellAll.fold(
      0,
      (sum, f) =>
          sum +
          FishingMarket.priceOf(f, _today) *
              FishCollection.instance.stockOf(f));

  static const _wood = DS.goldEdge;

  @override
  Widget build(BuildContext context) {
    final fish = [..._fish]..sort((a, b) => FishingMarket.priceOf(b, _today)
        .compareTo(FishingMarket.priceOf(a, _today)));
    final keep = fish.where((f) => f.isLegendary).length;
    return GameDialog(
      maxWidth: 660,
      padding: const EdgeInsets.fromLTRB(
          DS.spaceLg, DS.spaceMd, DS.spaceLg, DS.spaceLg),
      child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
        FishingDialogHeader(
            icon: Icons.storefront_rounded,
            title: 'Chợ cá nổi',
            trailing: FishingCoinPill(coins: CampState.instance.coins),
            onClose: () => Navigator.pop(context)),
        const SizedBox(height: DS.space6),
        SizedBox(
            // Shrinks on short phones so "Bán hết" stays on screen.
            height:
                (MediaQuery.sizeOf(context).height - 196).clamp(110.0, 196.0),
            child:
                Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              _order(),
              const SizedBox(width: DS.spaceSm),
              Expanded(
                  child: Container(
                      padding: const EdgeInsets.all(DS.spaceSm),
                      decoration: BoxDecoration(
                          color: DS.white.withValues(alpha: .7),
                          borderRadius: BorderRadius.circular(DS.radiusLg),
                          border: Border.all(color: DS.mutedFill)),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              const Icon(Icons.shopping_basket_rounded,
                                  color: _wood, size: 18),
                              const SizedBox(width: DS.space6),
                              const Text('Giỏ cá',
                                  style: TextStyle(
                                      color: _wood,
                                      fontWeight: FontWeight.w900)),
                              const Spacer(),
                              if (fish.isNotEmpty)
                                const Text('Chạm cá để bán 1 con',
                                    style: TextStyle(
                                        color: DS.soft, fontSize: DS.fontBody)),
                            ]),
                            const SizedBox(height: DS.space2),
                            if (fish.isEmpty)
                              const Expanded(
                                  child: Center(
                                      child: Text(
                                          'Giỏ trống rồi, đi câu thêm cá rồi quay lại nhé!',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(color: DS.soft))))
                            else
                              Expanded(
                                  child: SingleChildScrollView(
                                      padding: const EdgeInsets.fromLTRB(
                                          DS.space6,
                                          DS.spaceSm,
                                          DS.space6,
                                          DS.spaceXs),
                                      child: Wrap(
                                          spacing: 10,
                                          runSpacing: 10,
                                          children: [
                                            for (final f in fish) _lot(f),
                                          ]))),
                          ]))),
            ])),
        const SizedBox(height: DS.spaceSm),
        Container(
            padding: const EdgeInsets.fromLTRB(
                DS.spaceMd, DS.spaceSm, DS.spaceSm, DS.spaceSm),
            decoration: BoxDecoration(
                color: DS.surfaceMuted,
                borderRadius: BorderRadius.circular(DS.radiusMd)),
            child: Row(children: [
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(
                        _note ??
                            (fish.isEmpty
                                ? 'Chưa có cá để bán'
                                : 'Bán hết được $_sellAllCoins xu'),
                        style: TextStyle(
                            color: _note == null
                                ? DS.ink
                                : _note!.startsWith('Đã')
                                    ? DS.success
                                    : DS.danger,
                            fontWeight: FontWeight.w900)),
                    if (keep > 0)
                      const Row(children: [
                        Icon(Icons.shield_rounded, size: 13, color: DS.bait),
                        SizedBox(width: DS.spaceXs),
                        Flexible(
                            child: Text(
                                'Cá huyền thoại được giữ lại để hiến tế',
                                style: TextStyle(
                                    color: DS.bait,
                                    fontSize: DS.fontBody,
                                    fontWeight: FontWeight.w700))),
                      ]),
                  ])),
              ElevatedButton.icon(
                  style: DS.primary,
                  onPressed: _sellAll.isEmpty || _busy
                      ? null
                      : () => _sell([
                            for (final f in _sellAll)
                              (f, FishCollection.instance.stockOf(f))
                          ]),
                  icon: const Icon(Icons.sell_rounded, size: 18),
                  label: Text('BÁN HẾT · $_sellAllCoins XU')),
            ])),
      ])),
    );
  }

  /// One basket fish: tap sells one. Price in red for today's order.
  Widget _lot(FishSpecies f) {
    final price = FishingMarket.priceOf(f, _today);
    final left = FishCollection.instance.stockOf(f);
    final wanted = f == _wanted;
    return Semantics(
        button: true,
        label: 'Bán 1 ${f.label}, $price xu, còn $left',
        child: FishingFishTile(
            fish: f,
            count: left,
            wanted: wanted,
            shield: f.isLegendary,
            tooltip: '${f.label} · $price xu/con',
            onTap: _busy ? null : () => _sell([(f, 1)]),
            caption:
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const CoinIcon(size: 14),
              const SizedBox(width: DS.space2),
              Text('$price',
                  style: TextStyle(
                      color: wanted ? DS.alert : DS.ink,
                      fontSize: DS.fontBody,
                      fontWeight: FontWeight.w900)),
            ])));
  }

  /// Today's order board: the wanted fish, its doubled price and stock.
  Widget _order() {
    final have = FishCollection.instance.stockOf(_wanted);
    return Container(
        width: 150,
        padding: const EdgeInsets.fromLTRB(
            DS.spaceSm, DS.spaceSm, DS.spaceSm, DS.spaceSm),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(DS.radiusLg),
            color: DS.ink,
            border: Border.all(color: DS.inkDeep, width: DS.borderStrong)),
        child: FittedBox(
            child: SizedBox(
                width: 126,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Text('ĐƠN HÀNG HÔM NAY',
                      style: TextStyle(
                          color: DS.goldLight,
                          fontSize: DS.fontSmall,
                          letterSpacing: .6,
                          fontWeight: FontWeight.w900)),
                  const SizedBox(height: DS.space6),
                  (Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: DS.cream,
                          borderRadius: BorderRadius.circular(DS.radiusMd)),
                      padding: const EdgeInsets.all(DS.spaceSm),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Stack(clipBehavior: Clip.none, children: [
                              SizedBox(
                                  width: 86,
                                  height: 56,
                                  child: CustomPaint(
                                      painter: FishingFishArt(_wanted))),
                              const Positioned(
                                  right: -10,
                                  top: -6,
                                  child: FishingBadge('x2', DS.alert)),
                            ]),
                            const SizedBox(height: DS.spaceXs),
                            Text(_wanted.label,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: DS.ink,
                                    fontWeight: FontWeight.w900)),
                            Text(
                                '${FishingMarket.priceOf(_wanted, _today)} xu/con',
                                style: const TextStyle(
                                    color: DS.alert,
                                    fontWeight: FontWeight.w900)),
                          ]))),
                  const SizedBox(height: DS.space6),
                  Text(have > 0 ? 'Bạn có $have con' : 'Chưa có trong giỏ',
                      style: TextStyle(
                          color: have > 0 ? DS.successSoft : DS.mutedFill,
                          fontSize: DS.fontBody,
                          fontWeight: FontWeight.w800)),
                  const SizedBox(height: DS.space2),
                  Text('Đổi đơn sau\n${fishingUntilReset()}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: DS.mutedFill,
                          fontSize: DS.fontSmall,
                          height: 1.2,
                          fontWeight: FontWeight.w700)),
                ]))));
  }
}
