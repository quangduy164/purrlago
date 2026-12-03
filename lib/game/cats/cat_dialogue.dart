import 'dart:math';
import 'cat_state.dart';
import '../../l10n/app_language.dart';

class CatDialogue {
  CatDialogue({Random? random}) : _random = random ?? Random();
  final Random _random;
  String? text;
  double _remaining = 0, _cooldown = 0;

  void update(double dt) {
    _cooldown = max(0, _cooldown - dt);
    _remaining = max(0, _remaining - dt);
    if (_remaining == 0) text = null;
  }

  /// Always shows [line]; used for catch-rule hints that the player needs.
  void say(String line) {
    text = line;
    _remaining = 2;
  }

  void react(CatState action) {
    final lines = switch (action) {
      CatState.dashEscape => [
          l10n.campSayCatchMe,
          l10n.campQuickHurryUp,
          l10n.campMissedMe
        ],
      CatState.vanish => [l10n.campPeekabooWhereAmI, l10n.campSayNowYouSee],
      CatState.dragged => [l10n.campSayNotInsured, l10n.campMindIfIHitchRide],
      CatState.dropWrong => [l10n.campWrongHouseHuman, l10n.campSayFengShui],
      CatState.celebrate => [
          l10n.campSayTakeBed,
          l10n.campAreMealsIncludedHere
        ],
      _ => const <String>[],
    };
    if (lines.isEmpty) return;
    text = null;
    if (_cooldown > 0 || _random.nextDouble() >= .55) return;
    text = lines[_random.nextInt(lines.length)];
    _remaining = 2.4;
    _cooldown = 8 + _random.nextDouble() * 5;
  }
}
