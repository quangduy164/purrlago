import '../game/cats/cat_catch_rule.dart';
import '../game/cats/cat_skill.dart';
import 'level_goal.dart';
import '../game/world/shelter_map.dart';
import '../l10n/app_language.dart';

class LevelConfig {
  const LevelConfig({
    required this.id,
    required this.catTypes,
    required this.timeLimit,
    this.isTutorial = false,
    this.speedMultiplier = 1,
    this.readySeconds = 3,
    this.gripSeconds = 4,
    this.allowRun = true,
    this.skillTier = 0,
    this.isInfinite = false,
    this.fishLimit = 0,
    this.waveSize = 0,
    this.movingBeds = false,
    this.darkness = false,
    this.bossType,
    this.goals = const [],
    this.map,
    this.dishes = false,
    this.toys = false,
    this.flood = 0,
    this.bossParade = false,
  });

  /// Field layout with its own rule; null keeps the open lawn.
  final ShelterMap? map;

  final int id;
  String get name => switch (id) {
        201 => l10n.campLevelGettingStarted,
        202 => l10n.campLevelFishDryingRack,
        203 => l10n.campLevelChubbyOrangeCat,
        204 => l10n.campLevelTimidCat,
        205 => l10n.campLevelTiptoe,
        206 => l10n.campLevelVeryShyHimalayan,
        207 => l10n.campLevelWhatsOnMenu,
        208 => l10n.campLevelFreeloadingOrangeCat,
        209 => l10n.campLevelGourmetScottish,
        210 => l10n.campLevelPlayfulCat,
        211 => l10n.campLevelTangledYarn,
        212 => l10n.campLevelWildCalico,
        213 => l10n.campLevelMoonlight,
        214 => l10n.campLevelCloudedMoon,
        215 => l10n.campLevelGhostBlackCat,
        216 => l10n.campLevelRainstorm,
        217 => l10n.campLevelRisingWater,
        218 => l10n.campLevelBossFamily,
        99 => l10n.campLevelNightShift,
        _ => l10n.campLevelPractice,
      };
  final List<String> catTypes;
  final int timeLimit;
  final bool isTutorial, allowRun;
  final bool isInfinite;
  final double speedMultiplier, readySeconds, gripSeconds;
  final int skillTier;

  // Twists: each gives a level its own way to play.
  /// Bait for the whole round; 0 means unlimited.
  final int fishLimit;

  /// Cats on the field at once; the rest arrive as others are rescued.
  /// 0 means everybody starts on the field.
  final int waveSize;

  /// Beds swap places every few seconds.
  final bool movingBeds;

  /// Lights off: only fish, beds and ready cats are lit.
  final bool darkness;

  /// The first cat of this breed is a big boss with a harder catch rule.
  final String? bossType;

  /// Kitchen chapter: the tray offers three dishes and Scottish cats only
  /// eat the one in their thought bubble.
  final bool dishes;

  /// Playroom chapter: the tray adds a ball of yarn. It rolls when dropped;
  /// Calico plays with it, but any other cat nearby bats it away.
  final bool toys;

  /// Storm chapter: highest the flood water rises (fraction of the field
  /// from the top); 0 means no flood. Flood levels have no beds: cats are
  /// rescued only onto the parked truck.
  final double flood;

  /// Finale: every cat is a boss, one after another.
  final bool bossParade;

  /// Up to two missions; winning is the first star, each goal one more.
  final List<LevelGoal> goals;

  bool get isBoss => bossType != null;
  int get shelterCount => catTypes.toSet().length;

  String get mission => isInfinite
      ? l10n.campSurviveAsManyNightsAs
      : flood > 0
          ? l10n.campGetCatsIntoRescueVan(catTypes.length)
          : l10n.campRescueCatsIntoBeds(catTypes.length, shelterCount);

  /// Short toast lines about this level's twist, shown when it starts.
  List<String> get twistLines => [
        if (map != null) '${map!.name}: ${map!.rule}',
        if (bossType != null)
          l10n.campBoss(CatCatchRule.bossHint(bossType!,
              dishes: dishes,
              bushes: map?.bushes.isNotEmpty == true,
              toys: toys,
              moon: map?.moonbeams.isNotEmpty == true,
              yard: map?.rack != null)),
        if (dishes) l10n.campDragDishScottishIsThinking,
        if (toys) l10n.campDropYarnBallForCalico,
        if (flood > 0) l10n.campNoBedsWaitForRescue,
        if (bossParade) l10n.campWholeBossFamilyArrivesOne,
        if (fishLimit > 0) l10n.campOnlyBaitFish(fishLimit),
        if (waveSize > 0) l10n.campCatsArriveInWaves,
        if (movingBeds) l10n.campBedsWillMoveAround,
        if (darkness) l10n.campLightsOutDropFishTo,
      ];

  CatSkill skillFor(String type) => switch (type) {
        'orange' when skillTier >= 1 => CatSkill.sprint,
        'himalaya' when skillTier >= 2 => CatSkill.feint,
        'scottish' when skillTier >= 2 => CatSkill.zigzag,
        'calico' when skillTier >= 3 => CatSkill.slippery,
        'black' when skillTier >= 3 => CatSkill.vanish,
        _ => CatSkill.none,
      };
}
