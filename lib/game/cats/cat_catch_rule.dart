import '../../l10n/app_language.dart';

/// How a breed has to be caught: a short trait and the explanation shown in
/// the guide. Each breed's rule lives on its CatBreed; the tuning numbers
/// used by the behaviour are below.
class CatCatchRule {
  const CatCatchRule(this.breed);

  /// Breed id the rule belongs to.
  final String breed;
  String get trait => switch (breed) {
        'orange' => l10n.campBreedOrangeTrait,
        'black' => l10n.campBreedBlackTrait,
        'himalaya' => l10n.campBreedHimalayaTrait,
        'scottish' => l10n.campBreedScottishTrait,
        'calico' => l10n.campBreedCalicoTrait,
        _ => '',
      };
  String get how => switch (breed) {
        'orange' => l10n.campBreedOrangeHow,
        'black' => l10n.campBreedBlackHow,
        'himalaya' => l10n.campBreedHimalayaHow,
        'scottish' => l10n.campBreedScottishHow,
        'calico' => l10n.campBreedCalicoHow,
        _ => '',
      };

  /// Himalaya refuses fish closer than this and is startled by it.
  static const shyDistance = 120.0;

  /// Black cat refuses fish if another cat is this close to it.
  static const lonelyDistance = 160.0;
  static const scottishMeals = 2;
  static const calicoTaps = 3;

  /// Non-Calico cats this close to a stopped ball of yarn run to bat it.
  static const yarnPull = 170.0;

  /// Orange naps this many times longer than the normal catch window.
  static const orangeNap = 2.0;

  // Boss cats: bigger, a little slower, and harder to win over.
  static const bossScale = 1.35;
  static const bossPace = .85;
  static const bossShyScale = 1.4;
  static const bossLonelyScale = 1.3;
  static const bossTaps = 6;

  static int mealsFor(String type, {required bool boss}) => switch (type) {
        'calico' => 0,
        'scottish' => boss ? 4 : scottishMeals,
        'orange' => boss ? 3 : 1,
        _ => boss ? 2 : 1,
      };

  /// The kitchen boss orders a menu in sequence and changes its mind once.
  static const kitchenBossCourses = 3, kitchenCourses = 2;

  static String bossHint(String type,
          {bool dishes = false,
          bool bushes = false,
          bool toys = false,
          bool moon = false,
          bool yard = false}) =>
      switch (type) {
        'orange' when yard => l10n.campChubbyOrangeCatMustEat,
        'black' when moon => l10n.campGhostBlackCatHopsBetween,
        'calico' when toys => l10n.campWildCalicoTapOnYellow,
        'himalaya' when bushes => l10n.campVeryShyHimalayanSneaksFrom,
        'scottish' when dishes => l10n.campGourmetScottishOrders3Dishes,
        'orange' => l10n.campChubbyOrangeCatMustEat2,
        'himalaya' => l10n.campVeryShyHimalayan2Fish,
        'scottish' => l10n.campGourmetScottishMustEat4,
        'calico' => l10n.campWildCalicoTap6Times,
        'black' => l10n.campGhostBlackCat2Fish,
        _ => l10n.campBossCat,
      };
}
