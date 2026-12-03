import 'night_cards.dart';
import '../../l10n/app_language.dart';

/// Every advertised card combo has an explicit mechanical bonus.
enum NightRelic {
  embers(22),
  bell(26),
  moonPouch(28),
  feastCharm(34),
  prism(38);

  const NightRelic(this.price);
  final int price;
  String get title => switch (this) {
        embers => l10n.nightRelicEmbers,
        bell => l10n.nightLanternBell,
        moonPouch => l10n.nightRelicMoonPouch,
        feastCharm => l10n.nightRelicFeastCharm,
        prism => l10n.nightRelicPrism,
      };
  String get description => switch (this) {
        embers => l10n.nightRelicEmbersInfo,
        bell => l10n.nightRelicBellInfo,
        moonPouch => l10n.nightRelicMoonPouchInfo,
        feastCharm => l10n.nightRelicFeastCharmInfo,
        prism => l10n.nightRelicPrismInfo,
      };

  /// Bonus this relic gives together with each card.
  Map<NightCard, String> get cardCombos => switch (this) {
        embers => {
            NightCard.longWick: l10n.nightCombo2sAfterglowPerLevel,
            NightCard.backupPower: l10n.nightCombo1sQuietAfterCarts,
            NightCard.sturdyPlanks: l10n.nightCombo2sAfterglowPerLevel,
            NightCard.lanternRelay:
                l10n.nightComboExtendsLanternsBeforeSwitching,
            NightCard.lastStep: l10n.nightComboKeepsBridgesOpenUntil,
            NightCard.deepBait: l10n.nightCombo2sAfterglowPerLevel,
            NightCard.dewTracks: l10n.nightCombo2sAfterglowPerLevel,
            NightCard.slowCurrent: l10n.nightCombo2sAfterglowPerLevel,
            NightCard.longStop: l10n.nightCombo2sAfterglowPerLevel,
          },
        bell => {
            NightCard.reedBell: l10n.nightCombo1CatHearsBell,
            NightCard.porter: l10n.nightCombo1CatHearsBell,
            NightCard.extraLantern: l10n.nightCombo1CatHearsBellMax3,
            NightCard.widePlanks: l10n.nightCombo1CatHearsBellMax3,
            NightCard.brightLantern: l10n.nightCombo25BellRangePer,
            NightCard.railLights: l10n.nightCombo50BellRange,
            NightCard.pairedBridges: l10n.nightComboBothBridgesOpenedFor,
            NightCard.autoBridge: l10n.nightComboAutoReopenRingsBell,
          },
        moonPouch => {
            NightCard.fullMoon: l10n.nightComboLanternBridgeBeatsRecharge,
            NightCard.eagerHelpers: l10n.nightComboEachBeatRecharges1s,
            NightCard.relayRescue: l10n.nightComboExtraHelperRechargeOn,
            NightCard.autoBridge: l10n.nightComboBridgeAutoReopenAlso,
          },
        feastCharm => {
            NightCard.warmHug: l10n.nightCombo2sChainWindowPer,
            NightCard.scentedFish: l10n.nightCombo35SpreadRangePer,
            NightCard.patience: l10n.nightComboChainsOf3Affects,
            NightCard.rescueRhythm: l10n.nightComboChainRescuesTogetherTo,
            NightCard.nurturingMeal: l10n.nightComboCharmDrivenMealsAlso,
          },
        prism => {
            NightCard.fullMoon: l10n.nightCombo2MoonlightPerRescue,
            NightCard.hotCoins: l10n.nightCombo1MoonlightPerLevel,
            NightCard.moonEcho: l10n.nightComboMoonSpotsCrossingLanterns,
          },
      };

  /// What each level above 1 adds (levels go up to 3).
  String get levelPerk => switch (this) {
        embers => l10n.night2sAfterglow,
        bell => l10n.night1CatHearsBell20,
        moonPouch => l10n.night1sHelperRechargePerBeat,
        feastCharm => l10n.night2sChainWindow,
        prism => l10n.night1MoonlightPerRescueAt,
      };
  Iterable<NightCard> get comboCards => cardCombos.keys;
  String get details => [
        description,
        ...cardCombos.entries.map((e) => '${e.key.title}: ${e.value}'),
        relicCombo,
      ].join('\n');

  /// The same relic, worded for one map. Shown in the night briefing.
  String effectOn(NightMap map) => switch (this) {
        NightRelic.embers => switch (map) {
            NightMap.backyard => l10n.nightLanternsGlowWhileAfterGoing,
            NightMap.marketAlley => l10n.nightQuietAfterCartsLastsLonger,
            NightMap.rooftops => l10n.nightRetractedBridgesGlowWhileLonger,
            NightMap.warehouse => l10n.nightCatsLingerInCagesLonger,
            NightMap.reedGarden => l10n.nightPawPrintsStayVisibleLonger,
            NightMap.harbor => l10n.nightRaftAnchorFishLastsLonger,
            NightMap.station => l10n.nightTrainsStayAtPlatformLonger,
            NightMap.clawMachine => l10n.nightFishKeepsCatsGatheredLonger,
          },
        NightRelic.bell => switch (map) {
            NightMap.reedGarden => l10n.nightCatsEdgeTowardsBasket(map.control),
            NightMap.harbor => l10n.nightHoldNearbyRafts2s(map.control),
            NightMap.station => l10n.nightCatsWalkToTheirLine(map.control),
            NightMap.clawMachine => l10n.nightNearbyCatsLieStill(map.control),
            NightMap.warehouse => l10n.nightNearbyCatsTrustBait(map.control),
            _ => l10n.nightNearbyCatsMoveStep(map.control),
          },
        NightRelic.moonPouch => l10n.nightHelpersRecharge2s(map.control),
        NightRelic.feastCharm => l10n.nightChainRescuesHelpNearbyCats,
        NightRelic.prism => l10n.nightRescueWhereMoonMeets3(map.light),
      };

  String get relicCombo => switch (this) {
        NightRelic.embers => l10n.nightAfterglowStillChainsCharmAnd,
        NightRelic.bell => l10n.nightMoonPouchTriggersTogetherOn,
        NightRelic.moonPouch => l10n.nightLanternBellMovesCatsStep,
        NightRelic.feastCharm => l10n.nightPrismChainsOf3Give,
        NightRelic.prism => l10n.nightChainCharmChainsOf3,
      };
}
