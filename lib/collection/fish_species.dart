// l10n: logic (rarity and habitat names are logic keys; display goes through l10n).
import 'dart:math' as math;
import '../l10n/app_language.dart';

/// Store whole grams; round only when showing the catch to the player.
String formatFishWeight(int grams) =>
    '${(grams / 1000).toStringAsFixed(2).replaceAll('.', ',')} kg';

enum FishSpecies {
  perch(24, 'Phổ biến'),
  tilapia(21, 'Phổ biến'),
  carp(18, 'Phổ biến'),
  catfish(12, 'Hiếm'),
  koi(7, 'Quý'),
  goldfish(2, 'Cực hiếm'),
  catMew(0, 'Huyền thoại'),
  sardine(0, 'Phổ biến'),
  mackerel(0, 'Hiếm'),
  clownfish(0, 'Quý'),
  pufferfish(0, 'Cực hiếm'),
  flipFlop(8, 'Đồ thất lạc', isJunk: true),
  oldBoot(5, 'Đồ thất lạc', isJunk: true),
  tinCan(3, 'Đồ thất lạc', isJunk: true),
  // Append species to preserve existing save names and enum indices.
  goby(0, 'Phổ biến'),
  mudskipper(0, 'Hiếm'),
  grouper(0, 'Hiếm'),
  butterflyfish(0, 'Quý'),
  cavefish(0, 'Hiếm'),
  lanternfish(0, 'Cực hiếm'),
  seaDragon(0, 'Huyền thoại'),
  moonfish(0, 'Huyền thoại'),
  // Picked up on the island beach, never hooked.
  seashell(0, 'Đồ thất lạc', isJunk: true);

  const FishSpecies(this.weight, this.rarity, {this.isJunk = false});

  /// Rarity in Vietnamese; also a logic key (sorting, prices). Show [rarityLabel].
  final String rarity;
  String get label => switch (this) {
        perch => l10n.fishSpeciesPerch,
        tilapia => l10n.fishSpeciesTilapia,
        carp => l10n.fishSpeciesCarp,
        catfish => l10n.fishSpeciesCatfish,
        koi => l10n.fishSpeciesKoi,
        goldfish => l10n.fishSpeciesGoldfish,
        catMew => l10n.fishSpeciesCatMew,
        sardine => l10n.fishSpeciesSardine,
        mackerel => l10n.fishSpeciesMackerel,
        clownfish => l10n.fishSpeciesClownfish,
        pufferfish => l10n.fishSpeciesPufferfish,
        flipFlop => l10n.fishSpeciesFlipFlop,
        oldBoot => l10n.fishSpeciesOldBoot,
        tinCan => l10n.fishSpeciesTinCan,
        goby => l10n.fishSpeciesGoby,
        mudskipper => l10n.fishSpeciesMudskipper,
        grouper => l10n.fishSpeciesGrouper,
        butterflyfish => l10n.fishSpeciesButterflyfish,
        cavefish => l10n.fishSpeciesCavefish,
        lanternfish => l10n.fishSpeciesLanternfish,
        seaDragon => l10n.fishSpeciesSeaDragon,
        moonfish => l10n.fishSpeciesMoonfish,
        seashell => l10n.fishSpeciesSeashell,
      };
  String get rarityLabel => switch (rarity) {
        'Phổ biến' => l10n.fishRarityCommon,
        'Hiếm' => l10n.fishRarityRare,
        'Quý' => l10n.fishRarityPrecious,
        'Cực hiếm' => l10n.fishRarityVeryRare,
        'Huyền thoại' => l10n.fishRarityLegendary,
        'Đồ thất lạc' => l10n.fishRarityJunk,
        _ => rarity,
      };
  final int weight;
  final bool isJunk;

  static const legendary = [catMew, seaDragon, moonfish];

  (int, int) get weightRange => switch (this) {
        goby => (30, 700),
        mudskipper => (40, 450),
        grouper => (600, 18000),
        butterflyfish => (20, 350),
        cavefish => (15, 300),
        lanternfish => (80, 1500),
        perch => (80, 1200),
        tilapia => (150, 3500),
        carp => (400, 10000),
        catfish => (500, 18000),
        koi => (300, 7000),
        goldfish => (20, 500),
        catMew => (800, 25000),
        seaDragon => (1500, 30000),
        moonfish => (400, 12000),
        sardine => (40, 450),
        mackerel => (500, 12000),
        clownfish => (20, 250),
        pufferfish => (150, 3000),
        flipFlop || oldBoot || tinCan || seashell => (0, 0),
      };

  int rollGrams(math.Random random) {
    if (isJunk) return 0;
    final (minimum, maximum) = weightRange;
    // Cubic distribution: most catches are small; top 10% sizes occur ~3.5%.
    final t = math.pow(random.nextDouble(), 3).toDouble();
    return minimum + ((maximum - minimum) * t).round();
  }

  double weightFraction(int grams) {
    final (minimum, maximum) = weightRange;
    return isJunk
        ? 0
        : ((grams - minimum) / (maximum - minimum)).clamp(0.0, 1.0);
  }

  /// Line strain per pull, ordered by rarity: common fish are gentle, rare
  /// ones fight harder. Each species keeps its own rhythm in the controller.
  double get pullStrength => switch (this) {
        goby => .65,
        mudskipper => .95,
        grouper => 1.04,
        butterflyfish => 1.22,
        cavefish => 1.0,
        lanternfish => 1.45,
        perch => .64,
        sardine => .66,
        mackerel => 1.02,
        clownfish => 1.25,
        pufferfish => 1.45,
        tilapia => .7,
        carp => .7,
        catfish => 1.02,
        koi => 1.4,
        goldfish => 1.55,
        catMew => 1.3,
        seaDragon => 1.5,
        moonfish => 1.4,
        flipFlop || oldBoot || tinCan || seashell => .6,
      };

  double get movementSpeed => switch (this) {
        goby => .8,
        mudskipper => 1.5,
        grouper => .55,
        butterflyfish => 1.3,
        cavefish => .7,
        lanternfish => 1.15,
        perch => 1.35,
        sardine => 1.25,
        mackerel => 1.4,
        clownfish => 1.1,
        pufferfish => .65,
        tilapia => 1.0,
        carp => .62,
        catfish => .48,
        koi => .78,
        goldfish => 1.7,
        catMew => 1.1,
        seaDragon => .9,
        moonfish => .7,
        flipFlop || oldBoot || tinCan || seashell => .35,
      };

  double get movementAmplitude => switch (this) {
        goby => .65,
        mudskipper => 1.2,
        grouper => .55,
        butterflyfish => 1.1,
        cavefish => .6,
        lanternfish => .85,
        perch => 1.25,
        sardine => .85,
        mackerel => 1.1,
        clownfish => 1.25,
        pufferfish => .7,
        tilapia => .85,
        carp => .55,
        catfish => .7,
        koi => .45,
        goldfish => 1.45,
        catMew => 1.2,
        seaDragon => 1.1,
        moonfish => .85,
        flipFlop || oldBoot || tinCan || seashell => .3,
      };

  bool get isSea =>
      this == sardine ||
      this == mackerel ||
      this == clownfish ||
      this == pufferfish ||
      this == grouper ||
      this == butterflyfish ||
      this == lanternfish ||
      this == seaDragon ||
      this == moonfish;

  static const habitats = [
    'Làng',
    'Sông tre',
    'Rừng ngập mặn',
    'Cửa biển',
    'Vịnh đá',
    'Hang biển',
    'Biển rộng'
  ];

  String get habitat => habitatLabel(habitatVi);

  /// Display name of a [habitats] entry or other habitat key.
  static String habitatLabel(String habitat) => switch (habitat) {
        'Làng' => l10n.fishRegionVillage,
        'Sông tre' => l10n.fishRegionBamboo,
        'Rừng ngập mặn' => l10n.fishRegionMangrove,
        'Cửa biển' => l10n.fishRegionCoast,
        'Vịnh đá' => l10n.fishRegionRockyBay,
        'Hang biển' => l10n.fishRegionCave,
        'Biển rộng' => l10n.fishRegionOpenSea,
        'Làng / Biển' => l10n.fishHabitatVillageSea,
        'Mọi vùng nước' => l10n.fishHabitatAnyWater,
        'Bãi cát trên đảo' => l10n.fishHabitatIslandBeach,
        _ => habitat,
      };

  /// Untranslated habitat, matches [habitats] (for grouping/sorting).
  String get habitatVi => switch (this) {
        perch || tilapia || carp || goldfish => habitats[0],
        catfish || koi || catMew || oldBoot => habitats[1],
        sardine || mackerel || clownfish || pufferfish => habitats[3],
        goby || mudskipper => habitats[2],
        grouper || butterflyfish => habitats[4],
        cavefish || lanternfish || moonfish => habitats[5],
        seaDragon => habitats[6],
        flipFlop => 'Làng / Biển',
        tinCan => 'Mọi vùng nước',
        seashell => 'Bãi cát trên đảo',
      };

  bool get nightActive =>
      this == catfish || this == koi || this == lanternfish || this == moonfish;

  /// Only bites between 18:00 and 6:00.
  bool get nightOnly => this == lanternfish || this == moonfish;

  bool get isLegendary => rarity == 'Huyền thoại';

  /// Catch weight multiplier on active (bubbling) water.
  double get activeWaterBoost => isJunk
      ? .3
      : switch (rarity) {
          'Phổ biến' => 1,
          'Hiếm' => 1.6,
          'Huyền thoại' => 2,
          _ => 3,
        };

  /// Affection a camp cat gains from eating one; rarer fish mean more.
  /// Lost items are not food.
  int get affection => switch (this) {
        perch || tilapia || carp || sardine || goby => 2,
        catfish || mackerel || mudskipper || grouper || cavefish => 3,
        koi || clownfish || butterflyfish => 4,
        goldfish || pufferfish || lanternfish => 6,
        catMew || seaDragon || moonfish => 10,
        flipFlop || oldBoot || tinCan || seashell => 0,
      };

  static FishSpecies fromRollAtTime(int roll, double hour) {
    assert(roll >= 0);
    final weights = <FishSpecies, int>{
      for (final fish in values) fish: fish.weight,
    };
    weights[catMew] = 1;
    final night = hour < 6 || hour >= 18;
    if (night) {
      weights[catfish] = 20;
      weights[koi] = 12;
      weights[goldfish] = 4;
      weights[catMew] = 2;
      weights[perch] = 14;
    } else if (hour >= 5 && hour < 9) {
      weights[carp] = 24;
      weights[koi] = 10;
    } else {
      weights[perch] = 27;
      weights[tilapia] = 24;
    }
    final total = weights.values.fold<int>(0, (sum, weight) => sum + weight);
    var ticket = roll % total;
    for (final fish in values) {
      ticket -= weights[fish]!;
      if (ticket < 0) return fish;
    }
    return values.last;
  }

  static FishSpecies fromRoll(int roll) {
    assert(roll >= 0 && roll < 100);
    for (final fish in values) {
      if (roll < fish.weight) return fish;
      roll -= fish.weight;
    }
    return goldfish;
  }
}
