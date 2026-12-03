import 'dart:math';
import 'night_cards.dart';
import '../../l10n/app_language.dart';

enum NightVariant {
  yardNormal(NightMap.backyard),
  yardSpread(NightMap.backyard),
  yardSweep(NightMap.backyard),
  marketNormal(NightMap.marketAlley),
  marketRush(NightMap.marketAlley),
  marketConvoy(NightMap.marketAlley),
  roofNormal(NightMap.rooftops),
  roofStaggered(NightMap.rooftops),
  roofRepair(NightMap.rooftops),
  warehouseNormal(NightMap.warehouse),
  warehouseStaggered(NightMap.warehouse),
  warehouseService(NightMap.warehouse),
  reedNormal(NightMap.reedGarden),
  reedWindy(NightMap.reedGarden),
  reedMist(NightMap.reedGarden),
  harborNormal(NightMap.harbor),
  harborTwin(NightMap.harbor),
  harborRocks(NightMap.harbor),
  stationNormal(NightMap.station),
  stationLong(NightMap.station),
  stationLate(NightMap.station),
  clawNormal(NightMap.clawMachine),
  clawTwin(NightMap.clawMachine),
  clawSwing(NightMap.clawMachine);

  const NightVariant(this.map);
  final NightMap map;
  String get title => switch (this) {
        yardNormal => l10n.nightVariantYardNormal,
        yardSpread => l10n.nightVariantYardSpread,
        yardSweep => l10n.nightVariantYardSweep,
        marketNormal => l10n.nightVariantMarketNormal,
        marketRush => l10n.nightVariantMarketRush,
        marketConvoy => l10n.nightVariantMarketConvoy,
        roofNormal => l10n.nightVariantRoofNormal,
        roofStaggered => l10n.nightVariantRoofStaggered,
        roofRepair => l10n.nightVariantRoofRepair,
        warehouseNormal => l10n.nightVariantWarehouseNormal,
        warehouseStaggered => l10n.nightVariantWarehouseStaggered,
        warehouseService => l10n.nightVariantWarehouseService,
        reedNormal => l10n.nightVariantReedNormal,
        reedWindy => l10n.nightVariantReedWindy,
        reedMist => l10n.nightVariantReedMist,
        harborNormal => l10n.nightVariantHarborNormal,
        harborTwin => l10n.nightVariantHarborTwin,
        harborRocks => l10n.nightVariantHarborRocks,
        stationNormal => l10n.nightVariantStationNormal,
        stationLong => l10n.nightVariantStationLong,
        stationLate => l10n.nightVariantStationLate,
        clawNormal => l10n.nightVariantClawNormal,
        clawTwin => l10n.nightVariantClawTwin,
        clawSwing => l10n.nightVariantClawSwing,
      };
  String get description => switch (this) {
        yardNormal => l10n.nightVariantYardNormalInfo,
        yardSpread => l10n.nightVariantYardSpreadInfo,
        yardSweep => l10n.nightVariantYardSweepInfo,
        marketNormal => l10n.nightVariantMarketNormalInfo,
        marketRush => l10n.nightVariantMarketRushInfo,
        marketConvoy => l10n.nightVariantMarketConvoyInfo,
        roofNormal => l10n.nightVariantRoofNormalInfo,
        roofStaggered => l10n.nightVariantRoofStaggeredInfo,
        roofRepair => l10n.nightVariantRoofRepairInfo,
        warehouseNormal => l10n.nightVariantWarehouseNormalInfo,
        warehouseStaggered => l10n.nightVariantWarehouseStaggeredInfo,
        warehouseService => l10n.nightVariantWarehouseServiceInfo,
        reedNormal => l10n.nightVariantReedNormalInfo,
        reedWindy => l10n.nightVariantReedWindyInfo,
        reedMist => l10n.nightVariantReedMistInfo,
        harborNormal => l10n.nightVariantHarborNormalInfo,
        harborTwin => l10n.nightVariantHarborTwinInfo,
        harborRocks => l10n.nightVariantHarborRocksInfo,
        stationNormal => l10n.nightVariantStationNormalInfo,
        stationLong => l10n.nightVariantStationLongInfo,
        stationLate => l10n.nightVariantStationLateInfo,
        clawNormal => l10n.nightVariantClawNormalInfo,
        clawTwin => l10n.nightVariantClawTwinInfo,
        clawSwing => l10n.nightVariantClawSwingInfo,
      };
  static NightVariant choose(NightMap map, Random random,
      {NightVariant? previous}) {
    final choices = values.where((v) => v.map == map && v != previous).toList();
    return choices[random.nextInt(choices.length)];
  }

  static NightVariant normal(NightMap map) =>
      values.firstWhere((v) => v.map == map);
}

enum NightArrival {
  steady,
  waves,
  surge;

  String get title => switch (this) {
        steady => l10n.nightArrivalSteady,
        waves => l10n.nightArrivalWaves,
        surge => l10n.nightArrivalSurge,
      };
  String get description => switch (this) {
        steady => l10n.nightArrivalSteadyInfo,
        waves => l10n.nightArrivalWavesInfo,
        surge => l10n.nightArrivalSurgeInfo,
      };
}

/// Release budget is cumulative; field capacity is checked separately.
class NightArrivalPlan {
  NightArrivalPlan(
      {required this.style,
      required this.quota,
      required this.capacity,
      this.intro = false}) {
    released = min(
        quota,
        intro
            ? capacity
            : switch (style) {
                NightArrival.steady => 2,
                NightArrival.waves => 3,
                NightArrival.surge => 1,
              });
    remaining = _interval;
  }
  final NightArrival style;
  final int quota, capacity;
  final bool intro;
  late int released;
  late double remaining;
  int _wave = 0;
  int get fieldCap =>
      capacity + (!intro && style == NightArrival.waves ? 1 : 0);
  double get _interval => switch (style) {
        NightArrival.steady => 3,
        NightArrival.waves => 9,
        NightArrival.surge => _wave.isEven ? 6 : 3,
      };
  int get _batch => switch (style) {
        NightArrival.steady => 1,
        NightArrival.waves => 3,
        NightArrival.surge => _wave.isEven ? 3 : 1,
      };
  void update(double dt) {
    if (intro || released >= quota) return;
    remaining -= dt;
    while (remaining <= 0 && released < quota) {
      released = min(quota, released + _batch);
      _wave++;
      remaining += _interval;
    }
  }

  void onRescue(int rescued) {
    if (intro) released = min(quota, capacity + rescued);
  }

  void callSoon() {
    if (!intro && released < quota) remaining = min(remaining, 2);
  }
}
