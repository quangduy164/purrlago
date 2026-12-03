import '../../l10n/app_language.dart';

enum CatSkill {
  none,
  sprint,
  feint,
  zigzag,
  slippery,
  vanish;

  String get label => switch (this) {
        none => '',
        sprint => l10n.campCatSkillSprint,
        feint => l10n.campCatSkillFeint,
        zigzag => l10n.campCatSkillZigzag,
        slippery => l10n.campCatSkillSlippery,
        vanish => l10n.campCatSkillVanish,
      };
}
