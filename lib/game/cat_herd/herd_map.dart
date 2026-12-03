import 'dart:ui';
import 'package:flame/components.dart';
import 'herd_route.dart';
import 'herd_market.dart';
import 'herd_snow.dart';
import 'herd_traits.dart';
import 'herd_grandma.dart';
import 'herd_station.dart';
import 'herd_farm.dart';
import '../../l10n/app_language.dart';

export 'herd_market.dart';
export 'herd_desert.dart';
export 'herd_snow.dart';
export 'herd_traits.dart';
export 'herd_grandma.dart';
export 'herd_station.dart';
export 'herd_farm.dart';

enum HerdMapKind {
  nightMarket,
  dunes,
  snow,
  playground,
  grandma,
  station,
  farm,
  tutorial
}

/// Layout and terrain tuning shared by the simulation and painters.
/// Coordinates use fractions of the playable viewport, not pixels.
class HerdMap {
  const HerdMap(this.kind, this.color,
      {required this.route,
      this.walls = const [],
      this.softSand = const [],
      this.slopes = const [],
      this.ice = const [],
      this.landings = const [],
      this.snowPads = const [],
      this.vendors = const [],
      this.lanternZones = const [],
      this.shade = const [],
      this.thinIce = const [],
      this.chutes = const [],
      this.specials = const [],
      this.catFlaps = const [],
      this.lures = const [],
      this.robots = const [],
      this.cuckooRoom,
      this.track,
      this.hideSpots = const [],
      this.pens = const [],
      this.geese = const []});
  final HerdMapKind kind;
  final HerdRoute route;
  String get name => switch (kind) {
        HerdMapKind.tutorial => l10n.herdMapTutorial,
        HerdMapKind.playground => l10n.herdMapPlayground,
        HerdMapKind.nightMarket => l10n.herdMapNightMarket,
        HerdMapKind.dunes => l10n.herdMapDunes,
        HerdMapKind.snow => l10n.herdMapSnow,
        HerdMapKind.grandma => l10n.herdMapGrandma,
        HerdMapKind.station => l10n.herdMapStation,
        HerdMapKind.farm => l10n.herdMapFarm,
      };
  String get hint => switch (kind) {
        HerdMapKind.tutorial => l10n.herdMapTutorialHint,
        HerdMapKind.playground => l10n.herdMapPlaygroundHint,
        HerdMapKind.nightMarket => l10n.herdMapNightMarketHint,
        HerdMapKind.dunes => l10n.herdMapDunesHint,
        HerdMapKind.snow => l10n.herdMapSnowHint,
        HerdMapKind.grandma => l10n.herdMapGrandmaHint,
        HerdMapKind.station => l10n.herdMapStationHint,
        HerdMapKind.farm => l10n.herdMapFarmHint,
      };
  final Color color;
  final List<Rect> walls, softSand, slopes, ice, landings, snowPads;
  final List<HerdVendor> vendors;

  /// Each zone has its own lantern cycle; points outside zones stay lit.
  final List<Rect> lanternZones;

  /// Cool shade where desert followers lose heat.
  final List<Rect> shade;

  /// Snow sheets that crack under a crowd; snowPads inside them stay safe.
  final List<Rect> thinIce;
  final List<HerdChute> chutes;

  /// Personalities by route group, then by cat within the cluster.
  final List<List<HerdTrait>> specials;

  /// Narrow gaps every cat passes except Bé Mập.
  final List<Rect> catFlaps;

  /// Points that pull curious followers out of the herd.
  final List<Offset> lures;

  /// Rectangular robot-vacuum circuits; bumping scatters, costs no life.
  final List<Rect> robots;

  /// Room woken by the cuckoo clock.
  final Rect? cuckooRoom;

  /// Station rails: crossed only through or riding the train.
  final Rect? track;

  /// Cover Bé Nhát Gan runs to when the horn blows.
  final List<Offset> hideSpots;

  /// Farm pens with plate-operated gates, and goose flocks on patrol.
  final List<HerdPen> pens;
  final List<HerdGoose> geese;
  static const all = [
    playground,
    market,
    desert,
    winter,
    grandma,
    station,
    farm
  ];
  static const tutorial = HerdMap(HerdMapKind.tutorial, Color(0xFF8DB6A2),
      route: HerdRoute.tutorial,
      walls: [
        Rect.fromLTWH(.36, .37, .05, .16),
        Rect.fromLTWH(.54, .52, .055, .17),
        Rect.fromLTWH(.73, .42, .055, .12),
      ]);
  static const playground = HerdMap(HerdMapKind.playground, Color(0xFF74A46B),
      route: HerdRoute.playground,
      walls: [
        Rect.fromLTWH(.14, .19, .035, .28),
        Rect.fromLTWH(.14, .19, .325, .035),
        Rect.fromLTWH(.43, .19, .035, .28),
      ]);
  static const market = HerdMap(HerdMapKind.nightMarket, Color(0xFF8470B4),
      route: HerdRoute.market,
      walls: [
        Rect.fromLTWH(.14, .20, .23, .04),
        Rect.fromLTWH(.14, .42, .07, .05),
        Rect.fromLTWH(.43, .19, .035, .20),
        Rect.fromLTWH(.75, .19, .035, .20),
        Rect.fromLTWH(.59, .70, .07, .07),
        Rect.fromLTWH(.80, .70, .07, .07),
      ],
      vendors: [
        HerdVendor(Offset(.255, .215), 1.5708, .6, 0),
        HerdVendor(Offset(.448, .29), 0, .5, 3),
        HerdVendor(Offset(.835, .735), 3.1416, .5, 6),
      ],
      lanternZones: [
        // Zone i is watched by vendor i.
        Rect.fromLTWH(.08, .17, .34, .27),
        Rect.fromLTWH(.43, .17, .33, .27),
        Rect.fromLTWH(.55, .63, .42, .32),
      ]);
  static const desert = HerdMap(HerdMapKind.dunes, Color(0xFFD69C55),
      route: HerdRoute.desert,
      walls: [
        Rect.fromLTWH(.13, .25, .10, .09),
        Rect.fromLTWH(.30, .61, .055, .15),
        Rect.fromLTWH(.54, .55, .055, .15),
        Rect.fromLTWH(.78, .69, .12, .06),
      ],
      softSand: [
        Rect.fromLTWH(.22, .45, .20, .13),
        Rect.fromLTWH(.53, .68, .18, .15)
      ],
      slopes: [
        Rect.fromLTWH(.59, .28, .20, .28)
      ],
      landings: [
        Rect.fromLTWH(.59, .56, .23, .10)
      ],
      shade: [
        Rect.fromLTWH(.07, .20, .28, .21),
        Rect.fromLTWH(.42, .33, .08, .10),
        Rect.fromLTWH(.355, .60, .12, .18),
        Rect.fromLTWH(.595, .56, .10, .16),
        Rect.fromLTWH(.76, .75, .16, .12),
        Rect.fromLTWH(.79, .44, .10, .10),
      ]);
  static const winter = HerdMap(HerdMapKind.snow, Color(0xFF6AAEC5),
      route: HerdRoute.snow,
      walls: [
        Rect.fromLTWH(.13, .21, .20, .045),
        Rect.fromLTWH(.13, .21, .035, .18),
        Rect.fromLTWH(.24, .65, .075, .10),
        Rect.fromLTWH(.55, .64, .075, .11),
        Rect.fromLTWH(.68, .62, .12, .065),
      ],
      ice: [
        Rect.fromLTWH(.37, .19, .36, .41),
        Rect.fromLTWH(.65, .67, .29, .22)
      ],
      thinIce: [
        Rect.fromLTWH(.37, .19, .36, .41)
      ],
      snowPads: [
        Rect.fromLTWH(.48, .27, .15, .17),
        Rect.fromLTWH(.30, .36, .06, .12),
      ],
      chutes: [
        HerdChute(Rect.fromLTWH(.27, .855, .32, .065), Offset(1, 0)),
        HerdChute(Rect.fromLTWH(.875, .36, .06, .30), Offset(0, -1)),
      ]);

  static const grandma = HerdMap(HerdMapKind.grandma, Color(0xFFC98A6B),
      route: HerdRoute.grandma,
      walls: [...HerdHouse.walls, ...HerdHouse.furniture],
      catFlaps: HerdHouse.flaps,
      lures: [HerdHouse.yarn, HerdHouse.fishDish],
      robots: [HerdHouse.robotLoop],
      cuckooRoom: HerdHouse.livingRoom,
      specials: [
        [HerdTrait.sleepy, HerdTrait.sleepy],
        [HerdTrait.golden],
        [HerdTrait.chubby],
        [HerdTrait.curious, HerdTrait.curious],
      ]);

  static const station = HerdMap(HerdMapKind.station, Color(0xFF7C9A6B),
      route: HerdRoute.station,
      walls: [
        HerdStation.hall,
        ...HerdStation.benches,
        HerdStation.kiosk,
        HerdStation.luggage,
      ],
      track: HerdStation.track,
      hideSpots: HerdStation.hideSpots,
      specials: [
        [HerdTrait.shy],
        [HerdTrait.chubby, HerdTrait.shy],
        [HerdTrait.golden],
        [HerdTrait.shy, HerdTrait.sleepy],
      ]);

  static const farm = HerdMap(HerdMapKind.farm, Color(0xFFB7A24E),
      route: HerdRoute.farm,
      walls: [
        ...HerdFarm.fences,
        HerdFarm.hay,
        HerdFarm.trough,
        HerdFarm.well,
      ],
      pens: [
        HerdFarm.sheepPen,
        HerdFarm.coop
      ],
      geese: [
        HerdFarm.geese
      ],
      specials: [
        [HerdTrait.chubby],
        [HerdTrait.sulky],
        [HerdTrait.golden],
        [HerdTrait.sulky],
      ]);

  /// Only traffic can hurt the leader, so only these maps show lives.
  bool get costsLives =>
      kind == HerdMapKind.playground || kind == HerdMapKind.nightMarket;

  /// Left edge of the free top row: after Home, and after the life pill
  /// when lives are shown.
  double get topRowStart => costsLives ? 196 : 72;

  /// Saved guide key for maps that open with an intro card, else null.
  String? get introKey => switch (kind) {
        HerdMapKind.grandma => 'mode:herd:traits:v1',
        HerdMapKind.station => 'mode:herd:station:v1',
        HerdMapKind.farm => 'mode:herd:farm:v1',
        _ => null,
      };

  Rect pixels(Rect r, Vector2 size) => Rect.fromLTWH(
      r.left * size.x, r.top * size.y, r.width * size.x, r.height * size.y);
  bool contains(List<Rect> patches, Vector2 at, Vector2 size) =>
      patches.any((r) => pixels(r, size).contains(Offset(at.x, at.y)));
  bool blocked(Vector2 at, Vector2 size, {double radius = 15}) => walls
      .any((r) => pixels(r, size).inflate(radius).contains(Offset(at.x, at.y)));
  HerdChute? chuteAt(Vector2 at, Vector2 size) {
    for (final chute in chutes) {
      if (pixels(chute.area, size).contains(Offset(at.x, at.y))) return chute;
    }
    return null;
  }

  bool green(double t) => t % 10 < 5;

  /// Index of the lantern zone containing [at], or null outside every zone.
  int? lanternZoneAt(Vector2 at, Vector2 size) {
    for (var i = 0; i < lanternZones.length; i++) {
      if (pixels(lanternZones[i], size).contains(Offset(at.x, at.y))) return i;
    }
    return null;
  }

  bool litAt(Vector2 at, Vector2 size, double t) {
    final zone = lanternZoneAt(at, size);
    return zone == null || HerdLanterns.lit(zone, t);
  }

  // Freeze all traffic during the five-second pedestrian green interval.
  double patrolTime(double t) => kind == HerdMapKind.nightMarket
      ? (t ~/ 10) * 5 + (t % 10 - 5).clamp(0.0, 5.0)
      : t;
}
