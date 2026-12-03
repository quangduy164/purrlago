import 'fishing_showcase.dart';
import 'fishing_navigation.dart';
export 'fishing_place.dart' show FishingVisit;
import 'fishing_place.dart';
import '../game/cats/cat_breed.dart';
import 'fishing_player.dart';
import 'player_identity.dart';
import '../game/constants.dart';
import 'fishing_fight.dart';
import 'fishing_activity.dart';
import 'fishing_river.dart';
import 'fishing_island.dart';
import 'fishing_boat.dart';
import 'fishing_rod.dart';
import 'fishing_shrine.dart';
import 'fishing_quests.dart';
import '../camp/camp_state.dart';
import '../audio/game_audio.dart';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../collection/fish_collection.dart';
import '../collection/fish_species.dart';
import '../l10n/app_language.dart';

enum FishingPhase {
  ready,
  casting,
  waiting,
  bite,
  reeling,
  saving,
  caught,
  lost
}

class FishingController extends ChangeNotifier {
  FishingController(this.collection, {math.Random? random})
      : _random = random ?? math.Random(),
        identity = PlayerIdentity.load(collection.preferences) {
    river = FishingRiverRound(localPlayer: FishingPlayerState(id: identity.id));
    syncLocalPlayer();
  }

  bool _preparingCast = false;
  bool get preparingCast => _preparingCast;
  bool useLegendaryBait = false;
  bool _castBaited = false;
  void toggleLegendaryBait() {
    if (!canSail || _preparingCast) return;
    useLegendaryBait = !useLegendaryBait;
    notifyListeners();
  }

  late FishingRod rod = FishingRod.load(collection.preferences);
  Future<bool> selectRod(FishingRod choice) async {
    if (!await choice.save(collection.preferences)) return false;
    rod = choice;
    if (!_disposed) notifyListeners();
    return true;
  }

  final FishCollection collection;
  final math.Random _random;
  final PlayerIdentity identity;
  late final FishingRiverRound river;
  FishingPlayerState get player => river.localPlayer;
  void selectCat(String cat) {
    hideFish();
    player.cat = CatBreed.of(cat).id;
    notifyListeners();
  }

  FishingShowcase? _showcase;
  FishingShowcase? get showcase => _showcase;
  double _showcaseLeft = 0;
  bool showFish(FishSpecies fish, {required int stamp}) {
    if (!canSail ||
        _preparingCast ||
        fish.isJunk ||
        collection.countOf(fish) == 0 ||
        river.cabin.inside ||
        river.cave.inside ||
        river.island.lookout ||
        river.island.hopProgress != null) {
      return false;
    }
    cancelNavigation();
    river.island.stopWalking();
    final record = collection.heaviestGrams(fish);
    _showcase = FishingShowcase(
        fish: fish,
        grams: record ?? fish.weightRange.$1,
        startedAt: stamp,
        measured: record != null);
    _showcaseLeft = FishingShowcase.durationMs / 1000;
    if (_phase == FishingPhase.lost) _setPhase(FishingPhase.ready);
    notifyListeners();
    return true;
  }

  void hideFish() {
    if (showcase == null) return;
    _showcase = null;
    _showcaseLeft = 0;
    notifyListeners();
  }

  final activities = FishingActivities();
  bool _activeWater = false, _shoreCastPending = false;
  FishFightMove? _soundMove;

  /// Place the cat is heading to; its screen opens on arrival (see
  /// [takeArrival]).
  late final navigation = FishingNavigation(river);
  FishingVisit? get visitRequested => navigation.requested;

  /// The place the cat just reached, once; null otherwise.
  FishingVisit? takeArrival() => navigation.takeArrival();

  Offset get angler =>
      river.island.ashore ? river.island.cat : river.playerPosition(player);
  bool get shoreFishing => river.island.ashore;
  bool get showFishingArt =>
      active ||
      _phase == FishingPhase.caught ||
      (_phase == FishingPhase.lost && _elapsed < 2);
  FishingQuests get quests => FishingQuests.instance;

  /// Same animation state used locally and by a future transport.
  FishingPlayerPose? get fishingPose {
    if (!showFishingArt) return null;
    final elapsed = _elapsed;
    return switch (_phase) {
      FishingPhase.casting => (
          'fish-cast',
          framesFishCast,
          (elapsed / .65 * framesFishCast).floor().clamp(0, framesFishCast - 1)
        ),
      FishingPhase.waiting => (
          'fish-wait',
          framesFishWait,
          (river.clock * 5).floor() % framesFishWait
        ),
      // Yanked forward by the bite: the surprised reel frame.
      FishingPhase.bite => ('fish-reel', framesFishReel, 2),
      FishingPhase.reeling => (
          'fish-reel',
          framesFishReel,
          _pulling ? (river.clock * 5).floor() % framesFishReel : 5
        ),
      FishingPhase.saving => ('fish-reel', framesFishReel, 5),
      FishingPhase.caught => ('fish-hold', framesFishHold, holdFrame),
      // The sulk plays briefly, then the normal idle/walk pose resumes.
      FishingPhase.lost => (
          'drop-wrong',
          framesDropWrong,
          (elapsed * 8).floor().clamp(0, framesDropWrong - 1)
        ),
      FishingPhase.ready => null,
    };
  }

  int get holdFrame => _elapsed < 1 ? 0 : 1 + ((_elapsed - 1) * 3).floor() % 2;

  bool _wasAway = false;
  void syncLocalPlayer() {
    final island = river.island;
    final cabin = river.cabin;
    final cave = river.cave;
    final away = island.ashore || cabin.inside || cave.inside;
    if (away) {
      river.crew.leave(player.id);
    } else if (_wasAway) {
      river.crew.board(player);
    }
    _wasAway = away;
    if (cabin.inside) {
      player
        ..location = cabin.room == 0
            ? FishingPlayerLocation.cabin
            : FishingPlayerLocation.bedroom
        ..position = cabin.cat
        ..facingRight = cabin.facingRight
        ..pose = cabin.pose;
      return;
    }
    if (cave.inside) {
      final pose = cave.pose;
      player
        ..location = FishingPlayerLocation.parkour
        ..position = cave.cat
        ..facingRight = true
        ..pose = (
          pose.$1,
          switch (pose.$1) {
            'panic' => framesPanic,
            'roll' => framesRoll,
            'jump' => framesJump,
            'run' => framesRun,
            _ => framesIdle,
          },
          pose.$2
        );
      return;
    }
    final fishing = fishingPose;
    river.catFacingRight = river.localDrives
        ? (fishing != null ? spot.dx >= angler.dx : river.heading.dx >= 0)
        : river.crew.driver?.facingRight;
    final showing = showcase != null && !river.moving && !island.walking;
    final rowing = !showing &&
        river.localDrives &&
        river.moving &&
        fishing == null &&
        river.boatStyle != FishingBoat.swan;
    player
      ..location = island.ashore
          ? FishingPlayerLocation.land
          : FishingPlayerLocation.water
      ..position = angler
      ..facingRight = fishing != null
          ? spot.dx >= angler.dx
          : island.ashore
              ? island.facingRight
              : river.boatFacingRight
      ..pose = island.ashore && island.hopProgress != null
          ? (
              'jump',
              framesJump,
              (island.hopProgress! * framesJump)
                  .floor()
                  .clamp(0, framesJump - 1)
            )
          : island.ashore && island.walking
              ? ('walk', framesWalk, (river.clock * 10).floor() % framesWalk)
              : (showing
                      ? (
                          'fish-hold',
                          framesFishHold,
                          1 + (river.clock * 3).floor() % 2
                        )
                      : fishing) ??
                  (rowing
                      ? (
                          'row',
                          framesRow,
                          rowingFrame((river.clock / 1.65) % 1)
                        )
                      : (
                          'idle',
                          framesIdle,
                          (river.clock * 7).floor() % framesIdle
                        ));
  }

  @override
  void notifyListeners() {
    syncLocalPlayer();
    super.notifyListeners();
  }

  /// Where the current cast was made from; quests use its region.
  Offset _castFrom = Offset.zero;
  static const boatGuideKey = 'mode:fishing:boat:v1';
  bool get beginner => !CampState.instance.seenGuides.contains(boatGuideKey);

  // ---- First-visit tutorial -------------------------------------------
  // Five steps on the very first trip: row, cast, strike, reel, open the
  // basket. The tutorial catch can never be lost. Done after the basket is
  // opened or when skipped; existing players never see it.
  static const tutorialKey = 'mode:fishing:tutorial:v1';
  late bool _tutorial =
      beginner && !CampState.instance.seenGuides.contains(tutorialKey);
  bool _tutorialRowed = false, _tutorialCaught = false;
  String? _tutorialNudge;
  double _nudgeUntil = 0;
  FishingPhase? _nudgePhase;
  bool get tutorial => _tutorial;

  /// The tutorial is waiting for the player to open the fish basket.
  bool get tutorialAwaitsBasket => _tutorial && _tutorialCaught;

  /// Caption and the button it points at, or null when nothing to show.
  (String, FishingTutorialTarget)? get tutorialStep {
    if (!_tutorial || river.cabin.inside || river.cave.inside) return null;
    if (_tutorialNudge != null &&
        _clock < _nudgeUntil &&
        _nudgePhase == _phase) {
      return (_tutorialNudge!, FishingTutorialTarget.none);
    }
    const none = FishingTutorialTarget.none, rod = FishingTutorialTarget.rod;
    return switch (_phase) {
      FishingPhase.ready || FishingPhase.lost => _tutorialCaught
          ? (l10n.fishStep55TapFish, FishingTutorialTarget.basket)
          : !_tutorialRowed
              ? (l10n.fishStep15TapWater, none)
              : (l10n.fishStep25TapRod, rod),
      FishingPhase.casting || FishingPhase.waiting => (
          l10n.fishStep35WaitFor,
          none
        ),
      FishingPhase.bite => (l10n.fishStep35BiteTap, rod),
      FishingPhase.reeling => fight.dangerous || fight.blocked
          ? (l10n.fishStep45LetGo, rod)
          : _tension > .7
              ? (l10n.fishStep45LineToo, rod)
              : (l10n.fishStep45HoldButton, rod),
      FishingPhase.saving || FishingPhase.caught => (
          l10n.fishCaughtItWellDone,
          none
        ),
    };
  }

  void _nudge(String text) {
    _tutorialNudge = text;
    _nudgeUntil = _clock + 2;
    _nudgePhase = _phase;
  }

  /// Ends the tutorial (after the basket, or when the player skips it).
  Future<void> finishTutorial() async {
    if (!_tutorial) return;
    _tutorial = false;
    notifyListeners();
    await CampState.instance.markGuidesSeen([tutorialKey]);
  }

  bool get canSail =>
      _phase == FishingPhase.ready || _phase == FishingPhase.lost;
  bool get surging => _surging;

  /// One-line hint for the HUD. Checked top to bottom; the first match wins,
  /// so travel/visit hints outrank the fishing phase.
  String get guide {
    final island = river.island;
    if (river.cabin.pending) return l10n.fishRowingToWoodenShip;
    if (!island.ashore &&
        !active &&
        (river.boat - FishingVisit.cabinShip.anchor).distance < 650) {
      return l10n.fishTapBigShipToEnter;
    }
    if (island.lookout) return l10n.fishViewingWholeSeaTapTo;
    switch (navigation.requested) {
      case FishingVisit.rodHouse:
        return l10n.fishHeadingToRodShop;
      case FishingVisit.boatHouse:
        return island.ashore
            ? l10n.fishHeadingToBoathouse
            : l10n.fishRowingBackToBoathousePier;
      case FishingVisit.market:
        return l10n.fishRowingToFloatingMarket;
      case FishingVisit.shrine:
        return l10n.fishRowingToShrine;
      case FishingVisit.baitHouse:
        return l10n.fishRowingToBaitHouse;
      case FishingVisit.cabinShip:
      case null:
        break;
    }
    if (!island.ashore &&
        !active &&
        (river.boat - FishingVisit.shrine.anchor).distance < 500) {
      return collection.shrineOfferings >= FishingShrine.requiredFish
          ? l10n.fishSeaCaveShrineHasAwakened
          : l10n.fishTapStoneShrineToOffer;
    }
    if (!island.ashore &&
        !active &&
        (river.boat - FishingVisit.market.anchor).distance < 600) {
      return l10n.fishTapFloatingMarketToSell;
    }
    if (!island.ashore &&
        !active &&
        (river.boat - FishingVisit.baitHouse.anchor).distance < 400) {
      return l10n.fishBaitHouseTrade5Common;
    }
    if (island.lookoutRequested) return l10n.fishHeadingToLighthouse;
    if (island.caveRequested) return l10n.fishHeadingToCaveInMountain;
    if (_shoreCastPending) return l10n.fishWalkingToShore;
    if (island.ashore && !showFishingArt) {
      if (island.boardRequested) return l10n.fishHeadingBackToBoat;
      if (island.onBank) {
        return l10n.fishTapShoreToWalkBack;
      }
      return l10n.fishShells6TapBackTo(island.collectedShells.length);
    }
    if (island.dockRequested) return l10n.fishDocking;
    if (canSail && (river.boat - FishingIslandVisit.mooring).distance < 600) {
      return l10n.fishTapWoodenPierOnIsland;
    }
    return switch (_phase) {
      FishingPhase.ready => river.moving
          ? l10n.fishRowingTapRodOnRight
          : _nearbyCastActivity(angler, _castDirection) != null
              ? l10n.fishActiveFishNearbyTapRod
              : l10n.fishTapWaterToRowTap,
      FishingPhase.casting =>
        _activeWater ? l10n.fishCastIntoActiveSpotBetter : l10n.fishCasting,
      FishingPhase.waiting => l10n.fishWaitForFloatToMove,
      FishingPhase.bite => l10n.fishBiteTapToStrike,
      FishingPhase.reeling => '',
      FishingPhase.saving => _error ?? l10n.fishPuttingFishInBasket,
      FishingPhase.caught => message,
      FishingPhase.lost =>
        l10n.fishTapRodToTryAgain(_error ?? l10n.fishFishGotAway),
    };
  }

  void tapRiver(Offset screen) {
    if (_phase == FishingPhase.saving || _phase == FishingPhase.caught) return;
    if (river.cabin.inside || river.cave.inside || _preparingCast) return;
    if (!river.island.ashore && !river.localDrives) return;
    _shoreCastPending = false;
    final changed =
        navigation.tap(river.toWorld(screen), beforeMove: (clearLoss) {
      if (active) cancelCast();
      if (clearLoss && _phase == FishingPhase.lost) {
        _error = null;
        _setPhase(FishingPhase.ready);
      }
    }, returnToBoat: returnToBoat);
    if (changed) notifyListeners();
  }

  void steerBoat(Offset delta) {
    if (_phase == FishingPhase.reeling) river.steer(delta);
  }

  void stopSteering() {
    if (river.localDrives) river.steering = Offset.zero;
  }

  void cancelNavigation() {
    if (river.localDrives) river.stop();
  }

  void cancelCast() {
    if (_preparingCast) return;
    _castBaited = false;
    _shoreCastPending = false;
    if (!active || _phase == FishingPhase.saving) return;
    cancelNavigation();
    _error = null;
    _setPhase(FishingPhase.ready);
    notifyListeners();
  }

  FishSpecies _fish = FishSpecies.tilapia;
  FishSpecies get fish => _fish;
  int _grams = 0;
  int get grams => _grams;
  bool _newRecord = false, _catchSaved = false, _coinsSaved = false;
  bool get newRecord => _newRecord;
  double get sizeFraction => _fish.weightFraction(_grams);
  // Legendary fish always look huge: up to twice a trophy common fish.
  double get fishScale => _fish.isJunk
      ? 1
      : FishSpecies.legendary.contains(_fish)
          ? 1.6 + sizeFraction * .5
          : .8 + sizeFraction * .7;
  double get weightPull =>
      beginner || _fish.isJunk ? 1 : .95 + sizeFraction * .2;
  FishingPhase _phase = FishingPhase.ready;
  Offset _spot = const Offset(.5, .66);
  Offset _castOffset = const Offset(280, -25);
  double _hookProgress = .16;
  double _clock = 0, _elapsed = 0, _wait = 0;
  double _tension = .32, _progress = .12, _fight = 0;
  double _drift = 0;
  double _sweetCenter = .45, _comboTime = 0;
  int _combo = 0;
  double _worldHour = 12;
  bool _pulling = false, _savingCatch = false, _disposed = false;
  bool _tensionWarned = false;
  String? _error;

  FishingPhase get phase => _phase;
  Offset get spot {
    if (_phase != FishingPhase.reeling) return _spot;
    final reeled =
        ((_progress - _hookProgress) / (1 - _hookProgress)).clamp(0.0, 1.0);
    final startDistance = _castOffset.distance;
    // Stop outside the hull and rod tip; short casts must never move outward.
    final finishDistance =
        math.min(startDistance, shoreFishing ? 140.0 : 180.0);
    final distance = startDistance + (finishDistance - startDistance) * reeled;
    if (startDistance < .001) return angler;
    final target = angler + _castOffset / startDistance * distance;
    // Keep the float on this side of walls while the boat moves.
    return shoreFishing
        ? FishingRiver.constrain(target)
        : river.clipCast(angler, target, caveOnly: FishingRiver.inCave(angler));
  }

  double get drift => _drift;
  double get sweetCenter => _sweetCenter;
  static const sweetWidth = .16;
  int get combo => _combo;
  bool get inSweetZone => (_tension - _sweetCenter).abs() <= sweetWidth / 2;
  double get clock => _clock;
  double get elapsed => _elapsed;
  double get tension => _tension;
  double get progress => _progress;
  bool get pulling => _pulling;
  String? get error => _error;
  bool get active => const [
        FishingPhase.casting,
        FishingPhase.waiting,
        FishingPhase.bite,
        FishingPhase.reeling,
        FishingPhase.saving
      ].contains(_phase);
  bool get _surging => _surge > .6;

  FishingFight get fight =>
      FishingFight.at(_fish, _phase == FishingPhase.reeling ? _elapsed : 0);
  double get _surge => fight.surge;

  void setWorldHour(double hour) => _worldHour = hour;

  void _vibrate(Future<void> Function() feedback) {
    if (!_disposed && GameAudio.instance.vibrationEnabled.value) feedback();
  }

  String get message => switch (_phase) {
        FishingPhase.ready => l10n.fishRiverFishing,
        FishingPhase.casting => l10n.fishCastingTitle,
        FishingPhase.waiting => l10n.fishWaitingForBite,
        FishingPhase.bite => l10n.fishBite,
        FishingPhase.reeling =>
          _surging ? l10n.fishFishIsThrashing : l10n.fishReelingIn,
        FishingPhase.saving => _error ?? l10n.fishSavingFish,
        FishingPhase.caught => _fish.isJunk
            ? l10n.fishOopsCaught(_fish.label.toLowerCase())
            : l10n.fish1AddedToBasket(_fish.label),
        FishingPhase.lost => _error ?? l10n.fishFishGotAway,
      };

  void _setPhase(FishingPhase phase) {
    GameAudio.instance.setFishingReeling(false);
    final sound = switch (phase) {
      FishingPhase.casting => GameSound.fishingCast,
      FishingPhase.bite => GameSound.fishingBite,
      FishingPhase.reeling => GameSound.fishingHook,
      FishingPhase.caught => _fish.isJunk
          ? GameSound.fishingJunk
          : _fish.isLegendary || _newRecord
              ? GameSound.fishingRare
              : GameSound.fishingCatch,
      _ => null,
    };
    if (sound != null) GameAudio.instance.play(sound);
    _phase = phase;
    _soundMove = null;
    if (phase != FishingPhase.reeling && river.localDrives) {
      river.chasing = false;
      stopSteering();
    }
    _elapsed = 0;
    _pulling = false;
    _tensionWarned = false;
    _drift = 0;
    _combo = 0;
    _comboTime = 0;
  }

  void update(double dt) {
    if (showcase != null) {
      _showcaseLeft -= dt;
      if (_showcaseLeft <= 0 || river.cabin.inside || river.cave.inside) {
        hideFish();
      }
    }
    activities.density =
        FishingActivities.densityAt(_worldHour, rain: river.weather.rain);
    if (river.cabin.inside) {
      river.cabin.update(dt, hour: river.hour);
      notifyListeners();
      return;
    }
    if (river.cave.inside) {
      river.cave.update(dt);
      notifyListeners();
      return;
    }
    assert(dt >= 0 && dt <= .05);
    _clock += dt;
    _elapsed += dt;
    switch (_phase) {
      case FishingPhase.casting:
        if (_elapsed >= .65) {
          _setPhase(FishingPhase.waiting);
          if (_activeWater) GameAudio.instance.play(GameSound.rescueSplash);
        }
      case FishingPhase.waiting:
        if (_elapsed >= _wait && !_preparingCast) {
          _beginBite();
        }
      case FishingPhase.bite:
        if (!_tutorial && _elapsed > (beginner ? 3 : 2)) {
          _lose(l10n.fishFishLetGoOfBait);
        }
      case FishingPhase.reeling:
        final behavior = fight;
        if (behavior.move != _soundMove) {
          if (behavior.warning) {
            GameAudio.instance.play(GameSound.rescueFlood);
          } else if (behavior.dangerous) {
            GameAudio.instance.play(GameSound.fishingSurge);
          }
          _soundMove = behavior.move;
        }
        final steeringError =
            (river.steering.dy * 140 + behavior.lateral * (beginner ? 25 : 42))
                .abs();
        final orbitControlled = behavior.move == FishFightMove.orbit &&
            (shoreFishing || steeringError < 15);
        if (!shoreFishing &&
            river.localDrives &&
            river.chase(dt, _fish, _elapsed, _surge,
                pulling: _pulling,
                beginner: beginner,
                weightPull: weightPull)) {
          _progress = math.max(.08, _progress - (beginner ? .05 : .1));
          _combo = 0;
          GameAudio.instance.play(GameSound.fishingSurge);
          _vibrate(HapticFeedback.mediumImpact);
        }
        _drift = river.heading.dx;
        _sweetCenter = .45 + math.sin(_elapsed * .8 + _fight) * .17;
        final pull = _fish.pullStrength * (beginner ? .75 : weightPull);
        final strain = behavior.blocked
            ? .62
            : behavior.dangerous
                ? .48
                : (.12 + _surge * .32);
        final orbitStrain =
            behavior.move == FishFightMove.orbit && !orbitControlled
                ? .035
                : 0.0;
        _tension =
            (_tension + ((_pulling ? strain * pull : -.32) + orbitStrain) * dt)
                .clamp(0.0, 1.0);
        final sweet =
            _pulling && !behavior.blocked && !behavior.dangerous && inSweetZone;
        if (sweet) {
          _comboTime += dt;
          if (_comboTime >= .8) {
            _comboTime = 0;
            _combo++;
            if (_combo == 1 || _combo % 3 == 0) {
              GameAudio.instance.play(GameSound.toyBeat);
            }
            _vibrate(HapticFeedback.selectionClick);
          }
        } else if (_pulling) {
          _comboTime = 0;
          if (_tension > _sweetCenter + sweetWidth) _combo = 0;
        }
        // Moonfish gains no line only while it is diving out of sight.
        final moonHidden = _fish == FishSpecies.moonfish &&
            behavior.move == FishFightMove.dive;
        final baseReelRate = _pulling && moonHidden
            ? 0.0
            : !_pulling
                ? (behavior.blocked ? 0.0 : -.015)
                : behavior.blocked
                    ? 0.0
                    : behavior.dangerous
                        ? .015
                        : _tension > .82
                            ? .035
                            : sweet
                                ? .2 * (1 + math.min(_combo, 5) * .08)
                                : .11;
        final reelRate = baseReelRate > 0
            ? baseReelRate *
                rod.reel *
                behavior.reelBonus *
                (behavior.move == FishFightMove.orbit
                    ? (orbitControlled ? 1.25 : .75)
                    : 1)
            : baseReelRate;
        _progress = (_progress + reelRate * dt).clamp(0.0, 1.0);
        // The tutorial fish cannot escape: the line holds and it stays on.
        if (_tutorial) {
          if (_tension >= .97) {
            _tension = .97;
            _nudge(l10n.fishStep45LineAbout);
          }
          _progress = math.max(_progress, .1);
          _elapsed = math.min(_elapsed, 30);
        }
        // Slack lets the fish gain distance; it does not snap the line.
        if (_tension >= 1) {
          _lose(l10n.fishLineSnapped, snapped: true);
        } else if (_progress <= 0 || _elapsed > 35) {
          _lose(l10n.fishFishSlippedOffHook);
        } else if (_progress >= 1) {
          _spot = spot;
          _setPhase(FishingPhase.saving);
          _saveCatch();
        }
        if (_phase == FishingPhase.reeling) {
          if (_tension >= .82 && !_tensionWarned) {
            GameAudio.instance.play(GameSound.fishingTension);
            _tensionWarned = true;
          } else if (_tension < .7) {
            _tensionWarned = false;
          }
        }
        assert(
            _tension >= 0 && _tension <= 1 && _progress >= 0 && _progress <= 1);
      default:
        break;
    }
    river.update(dt);
    quests.onBoatAt(shoreFishing ? angler : river.boat);
    if (_tutorial && !_tutorialRowed && river.moving) _tutorialRowed = true;
    if (river.cabin.pending &&
        !river.moving &&
        (river.boat - FishingVisit.cabinShip.mooring).distance < 2) {
      river.cabin.enter();
      stopSteering();
    }
    navigation.update();
    if (_shoreCastPending &&
        river.island.phase == IslandVisitPhase.exploring &&
        !river.island.walking) {
      _shoreCastPending = false;
      _startCast();
    }
    notifyListeners();
  }

  void _lose(String message, {bool snapped = false}) {
    _spot = spot;
    _error = message;
    _setPhase(FishingPhase.lost);
    GameAudio.instance
        .play(snapped ? GameSound.fishingSnap : GameSound.fishingEscape);
    _vibrate(HapticFeedback.heavyImpact);
  }

  void returnToBoat() {
    if (_phase == FishingPhase.saving || _phase == FishingPhase.caught) return;
    _shoreCastPending = false;
    if (active) cancelCast();
    river.island.returnToBoat();
    notifyListeners();
  }

  void castHere() {
    hideFish();
    if (!canSail || _preparingCast || river.cabin.inside || river.cave.inside) {
      return;
    }
    if (shoreFishing) {
      if (river.island.phase != IslandVisitPhase.exploring) return;
      final edge = river.island.fishingEdge;
      if ((edge - angler).distance > 5) {
        river.island.walkTo(edge);
        _shoreCastPending = true;
        notifyListeners();
        return;
      }
      river.island.stopWalking();
    }
    _startCast();
  }

  Offset get _castDirection => river.heading.distance > .001
      ? river.heading
      : Offset(player.facingRight ? 1 : -1, 0);

  FishingActivity? _nearbyCastActivity(Offset location, Offset direction) =>
      activities.nearby(FishingActivities.worldClock(), location,
          reach: river.boatStyle.activeReach,
          direction: direction,
          canReach: (target) =>
              river.props.clearLine(location, target) &&
              (!FishingRiver.inCave(location) || FishingRiver.inCave(target)));

  /// Bad-luck protection: casts in legendary water without one. Each miss
  /// adds 1/30 to the legendary odds (up to x4); after [legendPity] misses the
  /// next cast there is a legendary. A legendary catch resets it.
  static const legendPity = 60;
  static const legendMissKey = 'fishing_legend_misses_v1';
  late int _legendMisses = collection.preferences.getInt(legendMissKey) ?? 0;
  double get legendaryBoost => 1 + math.min(_legendMisses, 90) / 30;
  void _setLegendMisses(int value) {
    _legendMisses = value;
    collection.preferences.setInt(legendMissKey, value);
  }

  Future<void> _startCast() async {
    if (!canSail || _preparingCast) return;
    _preparingCast = true;
    notifyListeners();
    try {
      final baited = useLegendaryBait && collection.legendaryBait > 0;
      if (_disposed) return;
      _finishCast(baited);
    } catch (_) {
      if (!_disposed) {
        _error = l10n.fishCouldNotPrepareBaitTry;
        _setPhase(FishingPhase.lost);
      }
    } finally {
      _preparingCast = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<void> _beginBite() async {
    if (_preparingCast || _phase != FishingPhase.waiting) return;
    _preparingCast = true;
    try {
      // Pay only when a fish takes this cast; canceling the wait costs nothing.
      if (_castBaited && !await collection.consumeLegendaryBait()) {
        if (!_disposed) {
          _error = l10n.fishCouldNotSaveBaitTry;
          _setPhase(FishingPhase.lost);
        }
        return;
      }
      if (_disposed) return;
      _castBaited = false;
      _setPhase(FishingPhase.bite);
      _vibrate(HapticFeedback.mediumImpact);
    } catch (_) {
      if (!_disposed) {
        _error = l10n.fishCouldNotSaveBaitTry;
        _setPhase(FishingPhase.lost);
      }
    } finally {
      _preparingCast = false;
      if (!_disposed) notifyListeners();
    }
  }

  void _finishCast(bool baited) {
    _castBaited = baited;
    if (shoreFishing) river.island.stopWalking();
    final location = angler;
    _castFrom = location;
    final direction = _castDirection;
    if (river.localDrives) river.stop();
    _spot = shoreFishing
        ? river.island.fishingWater(location)
        : river.castPoint(location, direction);
    if (shoreFishing) {
      river.island.facingRight = _spot.dx >= location.dx;
    }
    final weights =
        FishingRiver.catchWeights(location.dx, _worldHour, y: location.dy);
    final pity = !beginner && _legendMisses >= legendPity
        ? FishSpecies.legendary.where((f) => (weights[f] ?? 0) > 0).firstOrNull
        : null;
    // A guaranteed catch keeps the optional bait for a later random cast.
    _castBaited = baited && pity == null;
    final activity =
        !shoreFishing ? _nearbyCastActivity(location, direction) : null;
    _activeWater = activity != null;
    if (activity != null) {
      if ((activity.position - location).distance >= 110) {
        _spot = activity.position;
      }
      activities.consume(activity);
    }
    _castOffset = _spot - location;
    // The boat's casting location owns the pool, even if the float lands
    // across a regional boundary or the fish later pulls the boat elsewhere.
    _fish = pity ??
        (beginner && !baited
            ? (FishingRiver.caveBlend(location.dx, y: location.dy) > .1
                ? FishSpecies.catfish
                : location.dx >= FishingRiver.seaStart
                    ? FishSpecies.sardine
                    : location.dx >= FishingRiver.mangroveStart
                        ? FishSpecies.tilapia
                        : location.dx < FishingRiver.sectionLength
                            ? FishSpecies.tilapia
                            : FishSpecies.catfish)
            : FishingRiver.rollFish(
                _random.nextInt(10000), location.dx, _worldHour,
                activeWater: _activeWater,
                y: location.dy,
                weatherBoost: river.weather.boost,
                legendaryBait: baited,
                legendaryBoost: legendaryBoost,
                nightLure: rod == FishingRod.lantern));
    if (!_fish.isLegendary &&
        FishingRiver.legendaryHere(location.dx, _worldHour, y: location.dy)) {
      _setLegendMisses(_legendMisses + 1);
    }
    _grams = _fish.rollGrams(_random);
    _newRecord = false;
    _catchSaved = false;
    _coinsSaved = false;
    _wait = (1.2 + _random.nextDouble() * 2) * rod.biteWait;
    _fight = _random.nextDouble() * math.pi * 2;
    _error = null;
    _setPhase(FishingPhase.casting);
    _vibrate(HapticFeedback.selectionClick);
    notifyListeners();
  }

  void dismissResult() {
    if (_phase != FishingPhase.caught && _phase != FishingPhase.lost) return;
    _error = null;
    _setPhase(FishingPhase.ready);
    notifyListeners();
  }

  void hook() {
    if (_phase == FishingPhase.bite) {
      _tension = .32;
      _progress = beginner ? .25 : .16;
      _hookProgress = _progress;
      if (!shoreFishing && river.localDrives) river.beginFight(_spot);
      _setPhase(FishingPhase.reeling);
      _vibrate(HapticFeedback.mediumImpact);
    } else if (_phase == FishingPhase.waiting) {
      if (_tutorial) {
        _nudge(l10n.fishStep35NotYet);
      } else {
        _lose(l10n.fishStruckTooEarly);
      }
    }
    notifyListeners();
  }

  void setPulling(bool value) {
    if (_disposed || _phase != FishingPhase.reeling || _pulling == value) {
      return;
    }
    _pulling = value;
    GameAudio.instance.setFishingReeling(value);
    notifyListeners();
  }

  void retrySave() {
    if (_phase != FishingPhase.saving || _savingCatch) return;
    _error = null;
    notifyListeners();
    _saveCatch();
  }

  Future<void> _saveCatch() async {
    if (_savingCatch) return;
    _savingCatch = true;
    try {
      if (!_catchSaved) {
        _newRecord = await collection.catchFish(_fish,
            grams: _fish.isJunk ? null : _grams);
        _catchSaved = true;
        if (_fish.isLegendary) _setLegendMisses(0);
        if (_tutorial) _tutorialCaught = true;
        await quests.onCatch(_fish, _castFrom, activeWater: _activeWater);
      }
      if (!_coinsSaved) {
        if (!await CampState.instance.addCoins(2)) {
          throw StateError('Could not save coins');
        }
        _coinsSaved = true;
      }
      await CampState.instance.markGuidesSeen([boatGuideKey]);
      if (_disposed) return;
      _setPhase(FishingPhase.caught);
      _vibrate(HapticFeedback.heavyImpact);
    } catch (_) {
      if (_disposed) return;
      _error = l10n.fishCouldNotSaveFish;
    } finally {
      _savingCatch = false;
    }
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    GameAudio.instance.setFishingReeling(false);
    _disposed = true;
    super.dispose();
  }
}

/// Places that open their own screen once the cat gets there.
/// Button the tutorial arrow points at.
enum FishingTutorialTarget { none, rod, basket }
