import 'night_cards.dart';
import '../../l10n/app_language.dart';

/// One camp cat brought along as a helper: its active skill on this shift.
/// Names and icons are night-shift specific (see NightSkillIcon).
class NightHelperSkill {
  const NightHelperSkill(this.breed, this.cooldown, this.duration);

  /// Breed id of the helper cat.
  final String breed;

  /// Short skill name shown in the helper picker.
  String get title => switch (breed) {
        'orange' => l10n.nightHelperOrange,
        'black' => l10n.nightHelperBlack,
        'scottish' => l10n.nightHelperScottish,
        'calico' => l10n.nightHelperCalico,
        'himalaya' => l10n.nightHelperHimalaya,
        _ => '',
      };

  /// Map-independent gist for the helper picker; the shift rotates maps.
  String get summary => switch (breed) {
        'orange' => l10n.nightHelperOrangeSummary,
        'black' => l10n.nightHelperBlackSummary,
        'scottish' => l10n.nightHelperScottishSummary,
        'calico' => l10n.nightHelperCalicoSummary,
        'himalaya' => l10n.nightHelperHimalayaSummary,
        _ => '',
      };

  /// What the skill does on maps where cats are carried to beds.
  String get effect => switch (breed) {
        'orange' => l10n.nightHelperOrangeEffect,
        'black' => l10n.nightHelperBlackEffect,
        'scottish' => l10n.nightHelperScottishEffect,
        'calico' => l10n.nightHelperCalicoEffect,
        'himalaya' => l10n.nightHelperHimalayaEffect,
        _ => '',
      };
  final double cooldown;

  /// How long the effect lasts; 0 for instant skills.
  final double duration;

  static const of = <String, NightHelperSkill>{
    'orange': NightHelperSkill('orange', 14, 6),
    'black': NightHelperSkill('black', 18, 8),
    'scottish': NightHelperSkill('scottish', 15, 10),
    'calico': NightHelperSkill('calico', 24, 10),
    'himalaya': NightHelperSkill('himalaya', 22, 0),
  };

  /// The same skill worded for the map it is used on.
  static String effectOn(String type, NightMap map) => switch ((type, map)) {
        ('orange', NightMap.warehouse) => l10n.nightCatsInCagesLingerFor,
        ('orange', NightMap.reedGarden) => l10n.nightCatsStopSwitchingBushesFor,
        ('orange', NightMap.harbor) => l10n.nightAllRaftsStopFor6,
        ('orange', NightMap.station) => l10n.nightStoppedTrainKeepsItsDoors,
        ('orange', NightMap.clawMachine) => l10n.nightCatsInMachineLieStill,
        ('black', NightMap.warehouse) => l10n.nightHelperCalmCages,
        ('black', NightMap.reedGarden) => l10n.nightHittingCatOrMissingHerd,
        ('black', NightMap.harbor) => l10n.nightRaftsHittingRocksOrEach,
        ('black', NightMap.clawMachine) => l10n.nightHelperCalmClaw,
        ('black', NightMap.station) => l10n.nightCatsWalkToLinesTwice,
        ('scottish', NightMap.warehouse) => l10n.nightCageLockWindowDrainsAt,
        ('scottish', NightMap.reedGarden) => l10n.nightCatsSwitchBushesAtHalf,
        ('scottish', NightMap.harbor) => l10n.nightWaterFlowsAtHalfSpeed,
        ('scottish', NightMap.station) => l10n.nightStoppedTrainClosesItsDoors,
        ('scottish', NightMap.clawMachine) => l10n.nightGrabRange50WiderFor,
        ('calico', NightMap.warehouse) => l10n.nightLockWhenCatIs70,
        ('calico', NightMap.reedGarden) => l10n.nightBushesWithCatsShakeFor,
        ('calico', NightMap.harbor) => l10n.nightEveryDockAcceptsEveryColour,
        ('calico', NightMap.clawMachine) => l10n.nightEveryGrabHoldsCatsDon,
        ('calico', NightMap.station) => l10n.nightEveryCarAcceptsEveryBreed,
        ('himalaya', NightMap.warehouse) => l10n.night2CatsTrustBaitAnd,
        ('himalaya', NightMap.reedGarden) => l10n.night2CatsMove1Bush,
        ('himalaya', NightMap.harbor) => l10n.night2RaftsSwitchToLane,
        ('himalaya', NightMap.clawMachine) => l10n.night2CatsWalkRightUp,
        ('himalaya', NightMap.station) => l10n.night2WaitingCatsWalkTo,
        _ => of[type]!.effect,
      };

  /// Recharge time with the current run's card modifier.
  double cooldownFor({double scale = 1}) => cooldown * scale;
}
