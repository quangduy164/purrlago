import 'package:material_ui/material_ui.dart';

import '../../camp/camp_resident.dart' show campSleepFrames;
import '../../game/cat_herd/herd_map.dart';
import '../design.dart';
import 'cat_sprite.dart';
import '../../l10n/app_language.dart';

/// First visit to a map with special cats: who they are and how to handle them.
class HerdTraitIntro extends StatelessWidget {
  const HerdTraitIntro({super.key, required this.map, required this.onStart});
  final HerdMap map;
  final VoidCallback onStart;

  static List<(String, String, String, String)> get _station => [
        ('train', '', l10n.herdRideTrain, l10n.herdTrainsStopWithDoorsOpen),
        ('shy', 'black', l10n.herdShy, l10n.herdRunsToHideUnderBench),
      ];

  static List<(String, String, String, String)> get _farm => [
        ('plate', '', l10n.herdGatePlate, l10n.herdFirstCatToStepOn),
        (
          'chubby',
          'orange',
          l10n.herdChubbyHelps,
          l10n.herdOnlyChubbyCanPressDown
        ),
        ('sulky', 'calico', l10n.herdSulky, l10n.herdSulksAndWalksOffIf),
        ('goose', '', l10n.herdGeese, l10n.herdPatrolFieldsBumpIntoThem),
      ];

  static List<(String, String, String, String)> get _cats => [
        (
          'chubby',
          'orange',
          l10n.herdChubby,
          l10n.herdWalksSlowlyAndSlowsWhole
        ),
        ('sleepy', 'scottish', l10n.herdSleepy, l10n.herdStandNextToItFor),
        ('curious', 'calico', l10n.herdCurious, l10n.herdRunsOffToPlayWhen),
        ('golden', 'himalaya', l10n.herdGolden, l10n.herdRareBringItHomeFor),
      ];

  @override
  Widget build(BuildContext context) => BlockSemantics(
        child: Material(
          color: DS.scrim,
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(DS.spaceMd),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Container(
                    width: 520,
                    padding: const EdgeInsets.all(DS.spaceMd),
                    decoration: DS.card.copyWith(color: DS.cream),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Text(
                          switch (map.kind) {
                            HerdMapKind.station => l10n.herdWelcomeToStation,
                            HerdMapKind.farm => l10n.herdWelcomeToFarm,
                            _ => l10n.herdMeetQuirkyCats,
                          },
                          style: const TextStyle(
                              color: DS.ink,
                              fontSize: DS.fontTitle,
                              fontWeight: FontWeight.w900,
                              letterSpacing: .5)),
                      const SizedBox(height: DS.spaceXs),
                      Text(
                          switch (map.kind) {
                            HerdMapKind.station =>
                              l10n.herdAnyCatThatMissesTrain,
                            HerdMapKind.farm => l10n.herdPennedCatsCanOnlyGet,
                            _ => l10n.herdGrandmaIntro,
                          },
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: DS.soft,
                              fontSize: DS.fontBody,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: DS.spaceSm),
                      for (var row = 0; row < _entries.length ~/ 2; row++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: DS.spaceSm),
                          child: Row(children: [
                            for (var i = row * 2; i < row * 2 + 2; i++) ...[
                              if (i.isOdd) const SizedBox(width: DS.spaceSm),
                              Expanded(child: _entry(_entries[i])),
                            ],
                          ]),
                        ),
                      SizedBox(
                        width: 220,
                        height: 42,
                        child: ElevatedButton.icon(
                          onPressed: onStart,
                          style: DS.primary,
                          icon: const Icon(Icons.pets_rounded, size: 20),
                          label: Text(switch (map.kind) {
                            HerdMapKind.station => l10n.herdEnterStation,
                            HerdMapKind.farm => l10n.herdEnterFarm,
                            _ => l10n.herdEnterHouse,
                          }),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  List<(String, String, String, String)> get _entries => switch (map.kind) {
        HerdMapKind.station => _station,
        HerdMapKind.farm => _farm,
        _ => _cats,
      };

  static const _icons = {
    'train': Icons.train_rounded,
    'plate': Icons.radio_button_checked_rounded,
    'goose': Icons.flutter_dash_rounded,
  };

  Widget _entry((String, String, String, String) cat) {
    final (trait, type, name, text) = cat;
    final mark = switch (trait) {
      'chubby' when map.kind == HerdMapKind.farm => (
          l10n.herdHeavy,
          DS.traitCalm
        ),
      'chubby' => (l10n.herdStuckCaps, DS.traitChubby),
      'sleepy' => ('Zz', DS.traitSleepy),
      'curious' => ('?', DS.traitCurious),
      'shy' => ('!?', DS.traitShy),
      'train' => ('', DS.traitTrain),
      'plate' => ('', DS.traitCalm),
      'goose' => ('', DS.traitGoose),
      'sulky' => (l10n.herdHmph, DS.traitSulky),
      _ => ('', DS.traitGoose),
    };
    return Container(
      constraints: const BoxConstraints(minHeight: 74),
      padding: const EdgeInsets.all(DS.spaceXs),
      decoration: BoxDecoration(
          color: DS.white.withValues(alpha: .65),
          borderRadius: BorderRadius.circular(DS.radiusMd),
          border: Border.all(
              color: mark.$2.withValues(alpha: .5), width: DS.borderMd)),
      child: Row(children: [
        Stack(clipBehavior: Clip.none, children: [
          if (_icons[trait] case final icon?)
            SizedBox.square(
                dimension: 56, child: Icon(icon, color: mark.$2, size: 44))
          else
            Transform.scale(
              scale: trait == 'chubby' ? 1.2 : 1,
              child: CatSprite(
                  type: type,
                  frame: trait == 'sleepy' ? campSleepFrames[type] ?? 0 : 0,
                  size: 56),
            ),
          if (_icons.containsKey(trait))
            const SizedBox.shrink()
          else if (trait == 'golden')
            const Positioned(
                left: 0,
                right: 0,
                top: -6,
                child: Icon(Icons.workspace_premium_rounded,
                    color: DS.star, size: 20))
          else
            Positioned(
              right: -4,
              top: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: DS.spaceXs, vertical: 1),
                decoration: BoxDecoration(
                    color: DS.white,
                    borderRadius: BorderRadius.circular(DS.radiusSm),
                    border: Border.all(color: mark.$2, width: DS.borderMd)),
                child: Text(mark.$1,
                    style: TextStyle(
                        color: mark.$2,
                        fontSize: DS.fontCaption,
                        fontWeight: FontWeight.w900)),
              ),
            ),
        ]),
        const SizedBox(width: DS.spaceSm),
        Expanded(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(name,
                    style: TextStyle(
                        color: mark.$2,
                        fontSize: DS.fontBody,
                        fontWeight: FontWeight.w900)),
                const SizedBox(height: DS.space2),
                Text(text,
                    maxLines: 4,
                    style: const TextStyle(
                        color: DS.ink,
                        fontSize: DS.fontSmall,
                        height: 1.25,
                        fontWeight: FontWeight.w600)),
              ]),
        ),
      ]),
    );
  }
}
