import 'package:material_ui/material_ui.dart';

import '../skill_glyph.dart';
import 'cat_catch_rule.dart';
import 'home_attack.dart';
import '../../l10n/app_language.dart';

/// The Adventure skill of a breed: how it looks on the skill button and how
/// long it takes to recharge. The effect itself lives in `AdventureCat`.
class CatHomeSkill {
  const CatHomeSkill(this.glyph, this.color, this.cooldown);
  String get label => switch (glyph) {
        SkillGlyph.sprint => l10n.advMainSkillSprint,
        SkillGlyph.vanish => l10n.advMainSkillVanish,
        SkillGlyph.roll => l10n.advMainSkillRoll,
        SkillGlyph.shield => l10n.advMainSkillShield,
        SkillGlyph.heal => l10n.advMainSkillHeal,
        _ => '',
      };
  final SkillGlyph glyph;
  final Color color;
  final double cooldown;
}

/// Everything the game knows about one cat breed, in one place.
///
/// To add a breed: add an entry here, add its sprite sheets under
/// `assets/images/Cat/<Folder>/`, then handle its id in the per-breed
/// behaviour (catch rule in `cat_catch_behaviour.dart`, skill effect in
/// `AdventureCat.activateSkill`).
class CatBreed {
  const CatBreed({
    required this.id,
    required this.color,
    required this.catchRule,
    required this.homeSkill,
    required this.attacks,
  });

  /// Stable id used in saves, levels and asset file names.
  final String id;

  /// Display name, e.g. "Mèo cam".
  String get name => switch (id) {
        'orange' => l10n.campBreedOrange,
        'black' => l10n.campBreedBlack,
        'himalaya' => l10n.campBreedHimalaya,
        'scottish' => l10n.campBreedScottish,
        'calico' => l10n.campBreedCalico,
        _ => id,
      };

  /// Accent colour for buttons and fallbacks.
  final Color color;
  final CatCatchRule catchRule;
  final CatHomeSkill homeSkill;

  /// The three secondary Adventure skills, in button order around the main
  /// one (left, diagonal, top).
  final List<HomeAttack> attacks;

  /// Folder under assets/images/Cat, e.g. "Orange".
  String get folder => id[0].toUpperCase() + id.substring(1);
  String sheet(String action) => 'Cat/$folder/cat-$id-$action.webp';
  String get upperName => name.toUpperCase();

  static const orange = CatBreed(
    id: 'orange',
    color: Color(0xFFF4A34E),
    catchRule: CatCatchRule('orange'),
    homeSkill: CatHomeSkill(SkillGlyph.sprint, Color(0xFFF08A3A), 4),
    attacks: [HomeAttack.fireball, HomeAttack.flameBreath, HomeAttack.fireBomb],
  );
  static const black = CatBreed(
    id: 'black',
    color: Color(0xFF536066),
    catchRule: CatCatchRule('black'),
    homeSkill: CatHomeSkill(SkillGlyph.vanish, Color(0xFF6D5BA8), 8),
    attacks: [HomeAttack.shadowStep, HomeAttack.decoy, HomeAttack.timeStop],
  );
  static const himalaya = CatBreed(
    id: 'himalaya',
    color: Color(0xFFDCC7A7),
    catchRule: CatCatchRule('himalaya'),
    homeSkill: CatHomeSkill(SkillGlyph.roll, Color(0xFF3E9FB0), 5),
    attacks: [HomeAttack.iceShard, HomeAttack.frostNova, HomeAttack.iceBridge],
  );
  static const scottish = CatBreed(
    id: 'scottish',
    color: Color(0xFFB77E64),
    catchRule: CatCatchRule('scottish'),
    homeSkill: CatHomeSkill(SkillGlyph.shield, Color(0xFF6B9E4E), 7),
    attacks: [HomeAttack.roar, HomeAttack.stoneWall, HomeAttack.reflect],
  );
  static const calico = CatBreed(
    id: 'calico',
    color: Color(0xFFE8A86B),
    catchRule: CatCatchRule('calico'),
    homeSkill: CatHomeSkill(SkillGlyph.heal, Color(0xFFD9657B), 11),
    attacks: [HomeAttack.magnet, HomeAttack.catEye, HomeAttack.bolt],
  );

  ({
    String name,
    String hint,
    String effect,
    List<({HomeAttack attack, String instruction})> steps
  }) get homeCombo => switch (id) {
        'black' => (
            name: l10n.advComboCloneBlast,
            hint: l10n.advComboPlaceCloneThenTeleportFrom,
            steps: [
              (
                attack: HomeAttack.decoy,
                instruction: l10n.advComboPlaceCloneWithin4Seconds
              ),
              (
                attack: HomeAttack.shadowStep,
                instruction: l10n.advComboUseSkill1FromInside
              ),
            ],
            effect: l10n.advComboTeleportingFromOrIntoClone
          ),
        'himalaya' => (
            name: l10n.advComboIceBreak,
            hint: l10n.advComboFreezeTargetThenFireIce,
            steps: [
              (
                attack: HomeAttack.frostNova,
                instruction: l10n.advComboUseFrostZoneOrIce
              ),
              (
                attack: HomeAttack.iceShard,
                instruction: l10n.advComboHitTargetWithIceSpike
              ),
            ],
            effect: l10n.advComboRollLeavesSmallIceZone
          ),
        'scottish' => (
            name: l10n.advComboReflectRoar,
            hint: l10n.advComboActivateCounterThenRoarTo,
            steps: [
              (
                attack: HomeAttack.reflect,
                instruction: l10n.advComboActivateCounterYouCanAlso
              ),
              (
                attack: HomeAttack.roar,
                instruction: l10n.advComboUseRoarOrLetShield
              ),
            ],
            effect: l10n.advComboShieldBlocksOneHitAnd
          ),
        'calico' => (
            name: l10n.advComboEliteLightning,
            hint: l10n.advComboActivateCatEyeThenHit,
            steps: [
              (
                attack: HomeAttack.catEye,
                instruction: l10n.advComboActivateCatEyeUseBlessing
              ),
              (
                attack: HomeAttack.bolt,
                instruction: l10n.advComboStrikeTargetWithThunderboltWhile
              ),
            ],
            effect: l10n.advComboLightningDeals6DamageTo
          ),
        _ => (
            name: l10n.advComboInferno,
            hint: l10n.advComboDropBombThenShootFireball,
            steps: [
              (
                attack: HomeAttack.fireBomb,
                instruction: l10n.advComboDropFireBombOnTarget
              ),
              (
                attack: HomeAttack.fireball,
                instruction: l10n.advComboShootFireballOrActivateFire
              ),
            ],
            effect: l10n.advComboBombExplodesOnceMoreDealing
          ),
      };

  static const all = [orange, black, himalaya, scottish, calico];

  static CatBreed of(String id) =>
      all.firstWhere((b) => b.id == id, orElse: () => orange);
}
