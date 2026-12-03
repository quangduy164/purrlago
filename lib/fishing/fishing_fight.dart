import 'dart:math' as math;
import '../collection/fish_species.dart';
import '../l10n/app_language.dart';

enum FishFightMove { steady, warning, dive, inflate, dash, rest, orbit }

/// One timeline for simulation and visual cues; warnings always precede bursts.
class FishingFight {
  const FishingFight(this.move, this.surge, this.cue,
      {this.lateral = 0, this.pullMultiplier = 1});
  final FishFightMove move;
  final double surge, lateral, pullMultiplier;
  final String cue;
  bool get blocked => move == FishFightMove.inflate;
  bool get dangerous =>
      move == FishFightMove.dive || move == FishFightMove.dash || blocked;
  bool get warning => move == FishFightMove.warning;
  double get reelBonus => move == FishFightMove.rest ? 1.4 : 1;

  static FishingFight at(FishSpecies fish, double elapsed) {
    fish = switch (fish) {
      FishSpecies.goby => FishSpecies.perch,
      FishSpecies.mudskipper => FishSpecies.goldfish,
      FishSpecies.grouper => FishSpecies.carp,
      FishSpecies.butterflyfish => FishSpecies.clownfish,
      FishSpecies.cavefish => FishSpecies.catfish,
      FishSpecies.lanternfish => FishSpecies.koi,
      _ => fish,
    };
    switch (fish) {
      case FishSpecies.catfish:
        final t = elapsed % 4.8;
        if (t < 1.5) {
          return FishingFight(
              FishFightMove.steady, .2, l10n.fishCatfishSwimmingReelSteadily);
        }
        if (t < 2.3) {
          return FishingFight(
              FishFightMove.warning, .3, l10n.fishAboutToDiveGetReady);
        }
        if (t < 3.1) {
          return FishingFight(
              FishFightMove.dive, 1, l10n.fishDivingLetGoOfReel);
        }
        return FishingFight(
            FishFightMove.rest, .1, l10n.fishBackUpReelWhileYou);
      case FishSpecies.pufferfish:
        final t = elapsed % 5.2;
        if (t < 1.8) {
          return FishingFight(
              FishFightMove.rest, .15, l10n.fishFishIsDeflatedReelIn);
        }
        if (t < 2.6) {
          return FishingFight(
              FishFightMove.warning, .3, l10n.fishAboutToPuffGetReady);
        }
        if (t < 4.1) {
          return FishingFight(
              FishFightMove.inflate, 1, l10n.fishPuffedUpGiveSlackWait);
        }
        return FishingFight(FishFightMove.rest, .1, l10n.fishDeflatedReelIn);
      case FishSpecies.mackerel:
        final t = elapsed % 4.2;
        if (t < 1.4) {
          return FishingFight(
              FishFightMove.rest, .12, l10n.fishFishIsRestingReelIn);
        }
        if (t < 2.1) {
          return FishingFight(
              FishFightMove.warning, .3, l10n.fishAboutToDashGetReady);
        }
        if (t < 3) {
          return FishingFight(FishFightMove.dash, 1, l10n.fishFastDashLetGoOf);
        }
        return FishingFight(
            FishFightMove.rest, .12, l10n.fishFishIsTiredReelIn);
      case FishSpecies.koi:
        final lateral = math.sin(elapsed * 1.2) * .9;
        return FishingFight(
            FishFightMove.orbit,
            .35,
            lateral > .18
                ? l10n.fishCirclingDownSwipeUpTo
                : lateral < -.18
                    ? l10n.fishCirclingUpSwipeDownTo
                    : l10n.fishChangingCircleKeepBoatMid,
            lateral: lateral);
      case FishSpecies.carp:
        return FishingFight(
            FishFightMove.steady, .52, l10n.fishStubbornCarpKeepSteadyPull);
      case FishSpecies.perch:
        return FishingFight(
            FishFightMove.steady,
            math.sin(elapsed * 7).abs() > .8 ? .7 : .2,
            l10n.fishPerchTuggingReelGently);
      case FishSpecies.goldfish:
      case FishSpecies.clownfish:
        return FishingFight(
            FishFightMove.steady, .35, l10n.fishFastSwimmerSteerAndReel);
      case FishSpecies.catMew:
        // Two reverse pulls alternate direction, separated by a breather.
        final t = elapsed % 6.8;
        if (t < 2.6) {
          return FishingFight(
              FishFightMove.rest, .1, l10n.fishCalmWaterReelWhileYou);
        }
        if (t < 3.3 || (t >= 4.6 && t < 5.3)) {
          return FishingFight(
              FishFightMove.warning, .3, l10n.fishTailKickingBackGetReady);
        }
        if (t < 4.1 || (t >= 5.3 && t < 6.1)) {
          return FishingFight(
              FishFightMove.dash, .9, l10n.fishPullingBackGiveSlackAnd,
              lateral: t < 4.1 ? -.7 : .7);
        }
        return FishingFight(
            FishFightMove.rest, .12, l10n.fishStoppedKickingReelIn);
      case FishSpecies.seaDragon:
        // Three warned surges get faster, followed by a long recovery.
        final t = elapsed % 9;
        if ((t >= 2 && t < 2.7) ||
            (t >= 3.3 && t < 4) ||
            (t >= 4.8 && t < 5.5)) {
          return FishingFight(
              FishFightMove.warning, .35, l10n.fishWavesBuildingGetReadyTo);
        }
        if (t >= 2.7 && t < 3.3) {
          return FishingFight(FishFightMove.dash, .7, l10n.fishFirstDashLetGoOf,
              pullMultiplier: 1);
        }
        if (t >= 4 && t < 4.8) {
          return FishingFight(
              FishFightMove.dash, .85, l10n.fishFasterDashLetGoAnd,
              pullMultiplier: 1.2);
        }
        if (t >= 5.5 && t < 6.5) {
          return FishingFight(FishFightMove.dash, 1, l10n.fishBigWavesGiveSlack,
              pullMultiplier: 1.4);
        }
        return FishingFight(
            FishFightMove.rest, .1, l10n.fishWavesCalmingReelWhileYou);
      case FishSpecies.moonfish:
        final t = elapsed % 8;
        if (t < 2.3 || t >= 6.2) {
          return FishingFight(
              FishFightMove.rest, .12, l10n.fishSilverGlowReelWhileYou);
        }
        if (t < 3.1) {
          return FishingFight(
              FishFightMove.warning, .3, l10n.fishShadowSinkingGetReadyTo);
        }
        if (t < 4.6) {
          return FishingFight(
              FishFightMove.dive, .9, l10n.fishGoneDeepGiveSlackWait,
              pullMultiplier: .65);
        }
        return FishingFight(
            FishFightMove.orbit, .3, l10n.fishCirclingHoldBoatThenReel,
            lateral: math.sin((t - 4.6) * math.pi / 1.6) * .7);
      default:
        return FishingFight(
            FishFightMove.steady, .3, l10n.fishReelSteadilyKeepNeedleIn);
    }
  }
}
