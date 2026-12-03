// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonBackToHome => 'Back to Home';

  @override
  String get advGoToClone => 'Go to clone';

  @override
  String get advVictory => 'VICTORY!';

  @override
  String get advCatMadeItHomeSafely => 'The cat made it home safely';

  @override
  String get commonTime => 'Time';

  @override
  String get advFishCollected => 'Fish collected';

  @override
  String get advCoinsEarned => 'Coins earned';

  @override
  String commonPlusCoins(Object amount) {
    return '+$amount coins';
  }

  @override
  String get commonPlayAgain => 'Play again';

  @override
  String get commonHome => 'Home';

  @override
  String get advComboGuide => 'Combo guide';

  @override
  String get advComboCards => 'COMBO CARDS';

  @override
  String get advCloseGuide => 'Close guide';

  @override
  String get advComboHelpSubtitle =>
      'Pick a cat to see its combos · Game paused';

  @override
  String get advPlaying => 'PLAYING';

  @override
  String advStep(Object step) {
    return 'STEP $step';
  }

  @override
  String get advComboEffect => 'COMBO EFFECT';

  @override
  String get advChooseCat => 'CHOOSE A CAT';

  @override
  String get advRoleShadow => 'SHADOW';

  @override
  String get advRoleShadowInfo => 'Teleports nimbly and distracts enemies.';

  @override
  String get advRoleFrost => 'FROST';

  @override
  String get advRoleFrostInfo =>
      'Freezes obstacles and opens paths across streams.';

  @override
  String get advRoleDefense => 'DEFENSE';

  @override
  String get advRoleDefenseInfo => 'Blocks hits, knocks back and counters.';

  @override
  String get advRoleSupport => 'SUPPORT';

  @override
  String get advRoleSupportInfo =>
      'Heals, pulls in items and calls down lightning.';

  @override
  String get advRoleFirepower => 'FIREPOWER';

  @override
  String get advRoleFirepowerInfo => 'Dashes and uses fire to break obstacles.';

  @override
  String get advLoadCatsFailed => 'Couldn\'t load the cats. Please try again.';

  @override
  String get advSkillSet => 'SKILL SET';

  @override
  String get advLoading => 'LOADING';

  @override
  String get commonStart => 'PLAY';

  @override
  String advSkillCooldown(Object skill, Object seconds) {
    return '$skill · Cooldown $seconds s';
  }

  @override
  String get advMainSkillPrefix => 'Main skill · ';

  @override
  String get advFireDragonAppears => 'FIRE DRAGON APPEARS!';

  @override
  String get advDefeatDragonToGetHome => 'Defeat the dragon to get home';

  @override
  String get advCheckpointSaved => 'Checkpoint saved';

  @override
  String get advCloneBlast => 'CLONE BLAST!';

  @override
  String get advBlessing => 'BLESSING!';

  @override
  String get advReflectRoar => 'REFLECT ROAR!';

  @override
  String get advInferno => 'INFERNO!';

  @override
  String get advIceBreak => 'ICE BREAK!';

  @override
  String get advEliteLightning => 'ELITE LIGHTNING!';

  @override
  String get advEnragedDragon => 'ENRAGED DRAGON';

  @override
  String get advFireDragon => 'FIRE DRAGON';

  @override
  String get advTiredScratchIt => 'TIRED! SCRATCH IT!';

  @override
  String advPhase(Object phase) {
    return 'PHASE $phase';
  }

  @override
  String get advSkillFireball => 'Fireball';

  @override
  String get advSkillFlameBreath => 'Fire breath';

  @override
  String get advSkillFireBomb => 'Fire bomb';

  @override
  String get advSkillShadowStep => 'Shadow step';

  @override
  String get advSkillDecoy => 'Clone';

  @override
  String get advSkillTimeStop => 'Time stop';

  @override
  String get advSkillIceShard => 'Ice spike';

  @override
  String get advSkillFrostNova => 'Frost zone';

  @override
  String get advSkillIceBridge => 'Ice bridge';

  @override
  String get advSkillRoar => 'Roar';

  @override
  String get advSkillStoneWall => 'Stone wall';

  @override
  String get advSkillReflect => 'Counter';

  @override
  String get advSkillMagnet => 'Magnet claws';

  @override
  String get advSkillCatEye => 'Cat eye';

  @override
  String get advSkillBolt => 'Thunderbolt';

  @override
  String get advRoadFence => 'Dirt road';

  @override
  String get advRoadGarden => 'Backyard';

  @override
  String get advRoadStream => 'Creek bank';

  @override
  String get advRoadBamboo => 'Bamboo forest';

  @override
  String get advRoadField => 'Meadow';

  @override
  String get advRoadBridge => 'Wooden bridge';

  @override
  String get advRoadVillage => 'Small village';

  @override
  String get advRoadLane => 'Lane home';

  @override
  String get herdHeavy => 'HEAVY';

  @override
  String get herdDragJoystickToMoveCat =>
      'Drag the joystick to move the cat with the yellow mark.';

  @override
  String get herdGetCloseToCatsTo =>
      'Get close to cats to invite them into the herd. Go around the rocks!';

  @override
  String get herdLeadWholeHerdIntoGlowing =>
      'Lead the whole herd into the glowing ring in front of the house.';

  @override
  String get herdEnoughFriendsHeadHomeOr =>
      'Enough friends! Head home or visit the bonus group';

  @override
  String herdHouseProgress(Object count, Object needed) {
    return 'The herd has $count/$needed friends to open the house';
  }

  @override
  String herdHouseLocked(Object missing) {
    return 'The house isn\'t open! Pick up $missing more friends';
  }

  @override
  String herdBroughtHomeGolden(Object count, Object bonus) {
    return 'Brought $count friends home! Golden +$bonus points';
  }

  @override
  String herdBroughtFriendsHome(Object count) {
    return 'Brought $count friends home!';
  }

  @override
  String get herdSulkyIsUpsetChaseIt =>
      'Sulky is upset! Chase it and stand next to it to make up';

  @override
  String get herdChubbyJoinedWalksSlowlyAnd =>
      'Chubby joined! Walks slowly and weighs as much as two cats on thin ice';

  @override
  String get herdChubbyJoinedWalksSlowlyAnd2 =>
      'Chubby joined! Walks slowly and heats up faster';

  @override
  String get herdChubbyJoinedWholeHerdSlows =>
      'Chubby joined! The whole herd slows down a little';

  @override
  String get herdCuriousJoinedWhenYouSee =>
      'Curious joined! When you see a ! it\'s about to chase a butterfly';

  @override
  String get herdSleepyWokeUp => 'Sleepy woke up! Let\'s go';

  @override
  String herdGoldenJoinedBringItHome(Object bonus) {
    return 'Golden joined! Bring it home for $bonus extra points';
  }

  @override
  String get herdShyJoinedWatchOutFor =>
      'Shy joined! Watch out for the train horn';

  @override
  String get herdSulkyJoined =>
      'Sulky joined! Don\'t leave it behind, it sulks for a long time';

  @override
  String get herdShyCalmed => 'Shy isn\'t scared anymore, let\'s keep going!';

  @override
  String herdTrainLeftCatsWereLeft(Object count) {
    return 'The train left! $count cats were left on the platform';
  }

  @override
  String get herdLastStopEveryoneOffTrain =>
      'Last stop! Everyone off the train';

  @override
  String get herdTootShyGotScaredAnd =>
      'Toot! Shy got scared and ran off to hide';

  @override
  String get herdChubbyIsStuckInCat =>
      'Chubby is stuck in the cat flap! Use the big door with it';

  @override
  String herdGateClosedCatsGotLocked(Object count) {
    return 'The gate closed! $count cats got locked in';
  }

  @override
  String get herdChubbyIsSittingOnPlate =>
      'Chubby is sitting on the plate, the henhouse gate is open!';

  @override
  String get herdCatIsHoldingPlateGate =>
      'A cat is holding the plate, the gate is open! Remember to come back for it';

  @override
  String get herdSulkyCalmed => 'Sulky isn\'t upset anymore!';

  @override
  String get herdHonkHonkGeeseScatteredWhole =>
      'Honk honk! The geese scattered the whole herd';

  @override
  String get herdRobotVacuumBumpedYouHerd =>
      'The robot vacuum bumped you! The herd scattered';

  @override
  String get herdCuckooSleepyWokeUpWith =>
      'Cuckoo! Sleepy woke up with a start';

  @override
  String get herdSleepyIsSnoringStandNext =>
      'Sleepy is snoring... stand next to it to wake it up';

  @override
  String get herdCuriousGotLuredAwayBy =>
      'Curious got lured away by yarn or a fish dish!';

  @override
  String get herdCuriousRanAfterButterflyGo =>
      'Curious ran after a butterfly! Go back and pick it up';

  @override
  String get herdSandstormFromLeftHideBehind =>
      'Sandstorm from the left! Hide behind rocks or tents';

  @override
  String get herdSandstormFromRightHideBehind =>
      'Sandstorm from the right! Hide behind rocks or tents';

  @override
  String get herdCatGotTooHotAnd =>
      'A cat got too hot and sat down to rest! Come back for it once it cools off';

  @override
  String herdIceBrokeCatsFellIn(Object count) {
    return 'The ice broke! $count cats fell in the water and are shivering';
  }

  @override
  String get herdVendorShooedYouWaitUntil =>
      'The vendor shooed you! Wait until he turns away or the lights go out';

  @override
  String get herdLeaderIsTired => 'The leader is tired!';

  @override
  String get herdCrashGoBackAndFind => 'Crash! Go back and find your friends';

  @override
  String get herdTailOfHerdScatteredGo =>
      'The tail of the herd scattered! Go back for your friends';

  @override
  String get herdWestStation => 'WEST STATION';

  @override
  String get herdEastStation => 'EAST STATION';

  @override
  String get herdCatStation => 'CAT STATION';

  @override
  String get herdStuck => 'Stuck!';

  @override
  String get herdHmph => 'Hmph!';

  @override
  String get herdCuckoo => 'Cuckoo!';

  @override
  String get herdChubby => 'Chubby';

  @override
  String get herdCurious => 'Curious';

  @override
  String get herdSleepy => 'Sleepy';

  @override
  String get herdGolden => 'Golden';

  @override
  String get herdShy => 'Shy';

  @override
  String get herdSulky => 'Sulky';

  @override
  String get herdChooseRegion => 'CHOOSE A REGION';

  @override
  String get herdPractice => 'PRACTICE';

  @override
  String herdRegionLocked(Object name, Object region) {
    return '$name, locked. Clear region $region first';
  }

  @override
  String herdPlayRegion(Object name) {
    return 'Play $name';
  }

  @override
  String herdRegion(Object number) {
    return 'REGION $number';
  }

  @override
  String herdClearRegion(Object region) {
    return 'CLEAR REGION $region';
  }

  @override
  String get commonPlay => 'PLAY';

  @override
  String get herdPracticeComplete => 'PRACTICE COMPLETE!';

  @override
  String get herdWholeHerdIsHome => 'THE WHOLE HERD IS HOME!';

  @override
  String get herdHomeSafe => 'HOME SAFE!';

  @override
  String get herdTryAgain => 'TRY AGAIN!';

  @override
  String get herdTutorialDoneInfo =>
      'You\'re ready to lead the herd across new lands.';

  @override
  String herdYouBroughtFriendsHome(Object count) {
    return 'You brought $count friends home.';
  }

  @override
  String get herdLostInfo => 'The cat is tired. Let\'s try a new journey!';

  @override
  String herdOnMainMapsPickUp(Object count) {
    return 'On the main maps, pick up at least $count cats to open the house.';
  }

  @override
  String herdPickUpAtLeastCats(Object count) {
    return 'Pick up at least $count cats, avoid danger and head home.';
  }

  @override
  String get herdNoOneLeftBehindWhole =>
      'No one left behind — the whole herd is home safe!';

  @override
  String herdNextTimeTryToGather(Object count) {
    return 'Next time, try to gather all $count cats for more points!';
  }

  @override
  String get herdComplete => 'COMPLETE';

  @override
  String get herdNotComplete => 'NOT COMPLETE';

  @override
  String get herdBroughtHome => 'Brought home';

  @override
  String get herdScore => 'Score';

  @override
  String herdRegionClearBonusCoins(Object amount) {
    return 'Region clear bonus: +$amount coins';
  }

  @override
  String get herdMap => 'Map';

  @override
  String get herdChooseMap => 'CHOOSE A MAP';

  @override
  String get commonPlayAgainCaps => 'PLAY AGAIN';

  @override
  String get herdRideTrain => 'Ride the train';

  @override
  String get herdTrainsStopWithDoorsOpen =>
      'Trains stop with doors open for 4 seconds. Walk through a car to the other side, or stay aboard to ride to East station.';

  @override
  String get herdRunsToHideUnderBench =>
      'Runs to hide under a bench at the train horn. Stand next to it for a while to coax it out.';

  @override
  String get herdGatePlate => 'Gate plate';

  @override
  String get herdFirstCatToStepOn =>
      'The first cat to step on a plate sits and holds the pen gate. Once out, remember to come back for it.';

  @override
  String get herdChubbyHelps => 'Chubby helps!';

  @override
  String get herdOnlyChubbyCanPressDown =>
      'Only Chubby can press down the heavy henhouse plate.';

  @override
  String get herdSulksAndWalksOffIf =>
      'Sulks and walks off if left behind. Chase it and stand next to it to make up. Won\'t hold gates.';

  @override
  String get herdGeese => 'Geese';

  @override
  String get herdPatrolFieldsBumpIntoThem =>
      'Patrol the fields. Bump into them and the whole herd scatters.';

  @override
  String get herdWalksSlowlyAndSlowsWhole =>
      'Walks slowly and slows the whole herd. Can\'t fit through small cat flaps.';

  @override
  String get herdStandNextToItFor =>
      'Stand next to it for a while to wake it, or wait for the cuckoo clock.';

  @override
  String get herdRunsOffToPlayWhen =>
      'Runs off to play when it sees yarn, a fish dish or a butterfly.';

  @override
  String get herdRareBringItHomeFor =>
      'Rare! Bring it home for 30 extra points.';

  @override
  String get herdWelcomeToStation => 'WELCOME TO THE STATION';

  @override
  String get herdWelcomeToFarm => 'WELCOME TO THE FARM';

  @override
  String get herdMeetQuirkyCats => 'MEET THE QUIRKY CATS';

  @override
  String get herdAnyCatThatMissesTrain =>
      'Any cat that misses the train is left on the platform!';

  @override
  String get herdPennedCatsCanOnlyGet =>
      'Penned cats can only get out while a cat holds the gate open.';

  @override
  String get herdGrandmaIntro =>
      'Grandma\'s house has a few \"fussy\" cats. Look at the marks above their heads to spot them!';

  @override
  String get herdEnterStation => 'ENTER STATION';

  @override
  String get herdEnterFarm => 'ENTER FARM';

  @override
  String get herdEnterHouse => 'ENTER HOUSE';

  @override
  String get herdStuckCaps => 'STUCK!';

  @override
  String get herdMapTutorial => 'HERDING PRACTICE YARD';

  @override
  String get herdMapTutorialHint =>
      'Practise the joystick, dodge the rocks and bring all 12 cats home.';

  @override
  String get herdMapPlayground => 'TOY YARD';

  @override
  String get herdMapPlaygroundHint =>
      'Weave past wooden blocks, watch the looping car and dodge bouncing balls. Balls only knock the herd aside, no lives lost.';

  @override
  String get herdMapNightMarket => 'NIGHT MARKET STREET';

  @override
  String get herdMapNightMarketHint =>
      'The vendor shoos the whole herd if he sees cats in the light. Wait until he turns away or the lanterns go out, then sneak past.';

  @override
  String get herdMapDunes => 'SAND DUNES';

  @override
  String get herdMapDunesHint =>
      'The sun slowly heats up your herd; walk through shade to cool down. Sandstorms are announced: hide behind rocks or tents.';

  @override
  String get herdMapSnow => 'SNOWLAND';

  @override
  String get herdMapSnowHint =>
      'Thin ice on the lake only holds a few cats: a big herd will crack it. One-way slides carry the herd very fast.';

  @override
  String get herdMapGrandma => 'GRANDMA\'S HOUSE';

  @override
  String get herdMapGrandmaHint =>
      'Chubby can\'t fit through cat flaps. The cuckoo clock wakes Sleepy up. Dodge the robot vacuum!';

  @override
  String get herdMapStation => 'LITTLE TRAIN STATION';

  @override
  String get herdMapStationHint =>
      'Trains stop with doors open for a few seconds: lead the herd aboard to cross the tracks or ride to the other station. The horn scares Shy away!';

  @override
  String get herdMapFarm => 'UNCLE BA\'S FARM';

  @override
  String get herdMapFarmHint =>
      'The first cat to step on a pressure plate sits and holds the gate. Only Chubby can press the henhouse plate. Dodge the geese!';

  @override
  String get campTimeUpBanner => 'TIME\'S UP!';

  @override
  String get campVanNotHere =>
      'The rescue van isn\'t here yet; wait for it to park, then drop cats in';

  @override
  String campBossAppears(Object name) {
    return 'Boss $name appears!';
  }

  @override
  String get commonBossAppears => 'The boss appears!';

  @override
  String get campCatEscaped => 'THE CAT ESCAPED!';

  @override
  String get commonOutOfFish => 'OUT OF FISH!';

  @override
  String get campFishFloatedAwayDropIt =>
      'The fish floated away! Drop it on dry ground';

  @override
  String get campOnlyPlaceFishInMarked =>
      'Only place fish in the marked area on the middle roof';

  @override
  String get campCatsCantReach => 'Cats can\'t reach this spot';

  @override
  String get campBedIsAboutToMove => 'The bed is about to move!';

  @override
  String campCatBonded(Object name) {
    return '$name has bonded with you!';
  }

  @override
  String campAte(Object name, Object fish, Object affection) {
    return '$name ate $fish · +$affection';
  }

  @override
  String get campSaveNameFailed => 'Couldn\'t save the name. Please try again.';

  @override
  String get campShop => 'SHOP';

  @override
  String get campFishBasket => 'FISH BASKET';

  @override
  String get campBond => 'BOND';

  @override
  String get campNameYourCat => 'NAME YOUR CAT';

  @override
  String get campRenameCat => 'RENAME CAT';

  @override
  String get campCatNameLabel => 'Cat\'s name';

  @override
  String get campLeaveEmptyToUseBreed => 'Leave empty to use the breed name.';

  @override
  String campAdoptCoins(Object price) {
    return 'ADOPT · $price COINS';
  }

  @override
  String get campSaveName => 'SAVE NAME';

  @override
  String get commonCat => 'Cat';

  @override
  String get campInCamp => '✓ In camp';

  @override
  String get campBuyCatFailed =>
      'Couldn\'t buy the cat. Check your coins and try again.';

  @override
  String get campOwned => '✓ Owned';

  @override
  String campBasketFishInfo(Object label, Object affection, Object left) {
    return '$label · +$affection bond · $left left';
  }

  @override
  String campBasketFishHint(Object label, Object left) {
    return '$label, $left left, drag onto a cat to feed it';
  }

  @override
  String campDropOntoCatToFeed(Object fish) {
    return 'Drop onto a cat to feed it $fish';
  }

  @override
  String campFeed(Object target, Object affection) {
    return 'Feed $target · +$affection';
  }

  @override
  String get campBondTitle => 'BOND';

  @override
  String get campPetCatOrFeedIt =>
      'Pet the cat or feed it fish from the basket to raise the bond';

  @override
  String campRename(Object name) {
    return 'Rename $name';
  }

  @override
  String get campBuyInShop => 'Buy in the shop';

  @override
  String get campBonded => 'Bonded ♥';

  @override
  String get commonContinue => 'CONTINUE';

  @override
  String get campNextLevel => 'NEXT LEVEL';

  @override
  String get campBackToLevels => 'Back to levels';

  @override
  String get campNightGoalsTips => 'Tonight\'s goals and tips';

  @override
  String get campHowToCatchCats => 'HOW TO CATCH CATS';

  @override
  String get campGotIt => 'GOT IT';

  @override
  String get campPractice => 'PRACTICE';

  @override
  String get commonNightShift => 'NIGHT SHIFT';

  @override
  String get campPracticeLevel => 'PRACTICE';

  @override
  String get campWellDone => 'WELL DONE!';

  @override
  String get campHomeSafe => 'HOME SAFE!';

  @override
  String get commonNewRecord => 'NEW RECORD!';

  @override
  String commonBestNightCats(Object bestNight, Object bestNightCats) {
    return 'Best: night $bestNight · $bestNightCats cats';
  }

  @override
  String campNightRunSummary(
      Object night,
      Object totalRescued,
      Object earnedMoonlight,
      Object length,
      Object silver,
      Object coins,
      Object record) {
    return 'Reached night $night · rescued $totalRescued cats\nEarned $earnedMoonlight Moonlight · $length relics\nWallet left $silver (run ended) · Bonus: $coins coins\n$record';
  }

  @override
  String get campYouAlreadyKnowHowTo =>
      'You already know how to catch this cat';

  @override
  String campRescueCatsCoins(Object count, Object coins) {
    return 'Rescue $count cats · +$coins coins';
  }

  @override
  String campRescuedCatsTryAgain(Object rescued, Object total) {
    return 'Rescued $rescued/$total cats · try again!';
  }

  @override
  String get campDaybreak => 'DAYBREAK';

  @override
  String get campDawnHasCome => 'Dawn has come';

  @override
  String get campTimeUp => 'TIME\'S UP';

  @override
  String get campOutOfTime => 'Out of time';

  @override
  String get campOutOfFish => 'OUT OF FISH';

  @override
  String get campOutOfBaitFish => 'Out of bait fish';

  @override
  String get campEscaped => 'ESCAPED';

  @override
  String get campHid => 'HID';

  @override
  String get campCatRanAway => 'The cat ran away';

  @override
  String get campNightsReached => 'NIGHTS REACHED';

  @override
  String get campCatsRescued => 'CATS RESCUED';

  @override
  String get campMoonlight => 'MOONLIGHT';

  @override
  String get campCoinsEarned => 'COINS EARNED';

  @override
  String campBonusCoins(Object coins) {
    return 'Bonus: +$coins coins';
  }

  @override
  String get campNewRecord => 'NEW RECORD';

  @override
  String get campBackToHome => 'Back to home';

  @override
  String get campHome => 'HOME';

  @override
  String get commonLevels => 'LEVELS';

  @override
  String campChapter(Object number) {
    return 'CHAPTER $number';
  }

  @override
  String get campLocked => 'Locked';

  @override
  String get campAll5CatBreeds => 'All 5 cat breeds';

  @override
  String campGoalTimeLeft(Object seconds) {
    return 'At least ${seconds}s left';
  }

  @override
  String get campGoalNoStartle => 'No cat gets startled';

  @override
  String campGoalFishMax(Object count) {
    return 'Use at most $count fish';
  }

  @override
  String get campGoalNoWrongBed => 'No wrong beds';

  @override
  String get campGoalNoWrongDish => 'No wrong dishes';

  @override
  String get campGoalNoScaredHimalayan =>
      'Don\'t scare the Himalayan back into the bushes';

  @override
  String get campGoalNoYarnKnock => 'Don\'t let other cats knock the yarn away';

  @override
  String get campGoalBossRhythm => 'Tap the boss on the beat';

  @override
  String get campSurviveAsManyNightsAs => 'Survive as many nights as you can';

  @override
  String campGetCatsIntoRescueVan(Object count) {
    return 'Get $count cats into the rescue van';
  }

  @override
  String campRescueCatsIntoBeds(Object count, Object beds) {
    return 'Rescue $count cats into $beds beds';
  }

  @override
  String campBoss(Object name) {
    return 'Boss: $name';
  }

  @override
  String get campDragDishScottishIsThinking =>
      'Drag the dish the Scottish is thinking of in its bubble';

  @override
  String get campDropYarnBallForCalico =>
      'Drop a yarn ball for the calico; nearby cats will chase it too';

  @override
  String get campNoBedsWaitForRescue =>
      'No beds! Wait for the rescue van to park, then drop cats in';

  @override
  String get campWholeBossFamilyArrivesOne =>
      'The whole boss family arrives, one by one';

  @override
  String campOnlyBaitFish(Object count) {
    return 'Only $count bait fish';
  }

  @override
  String get campCatsArriveInWaves => 'Cats arrive in waves';

  @override
  String get campBedsWillMoveAround => 'Beds will move around';

  @override
  String get campLightsOutDropFishTo =>
      'Lights out! Drop fish to light the way';

  @override
  String get campBooOverHere => 'Boo! Over here!';

  @override
  String get campChubbyOrangeCatMustEat =>
      'The chubby orange cat must eat 3 fish, then naps in the straw bed; only then can you pick it up';

  @override
  String get campGhostBlackCatHopsBetween =>
      'The ghost black cat hops between dark corners; purple paw prints show where it will appear';

  @override
  String get campWildCalicoTapOnYellow =>
      'Wild calico: tap on the yellow ring\'s beat 6 times; a missed beat costs 1 and it knocks the yarn away';

  @override
  String get campVeryShyHimalayanSneaksFrom =>
      'The very shy Himalayan sneaks from bush to bush: drop fish far away to block its path';

  @override
  String get campGourmetScottishOrders3Dishes =>
      'The gourmet Scottish orders 3 dishes in order and changes its mind after the first';

  @override
  String get campChubbyOrangeCatMustEat2 =>
      'The chubby orange cat must eat 3 fish';

  @override
  String get campVeryShyHimalayan2Fish =>
      'Very shy Himalayan: 2 fish, placed far away';

  @override
  String get campGourmetScottishMustEat4 =>
      'The gourmet Scottish must eat 4 fish';

  @override
  String get campWildCalicoTap6Times => 'Wild calico: tap 6 times in a row';

  @override
  String get campGhostBlackCat2Fish =>
      'Ghost black cat: 2 fish in a very quiet spot';

  @override
  String get campBossCat => 'Boss cat';

  @override
  String get advComboCloneBlast => 'Clone blast';

  @override
  String get advComboPlaceCloneThenTeleportFrom =>
      'Place a clone, then teleport from or into the clone zone';

  @override
  String get advComboPlaceCloneWithin4Seconds =>
      'Place a clone. Within 4 seconds, press skill 2 again to jump to the clone once.';

  @override
  String get advComboUseSkill1FromInside =>
      'Use skill 1 from inside the zone or land in the clone zone to detonate.';

  @override
  String get advComboTeleportingFromOrIntoClone =>
      'Teleporting from or into the clone zone detonates it. Skill 2 only teleports, it doesn\'t detonate. The combo deals 6 damage to the dragon.';

  @override
  String get advComboIceBreak => 'Ice break';

  @override
  String get advComboFreezeTargetThenFireIce =>
      'Freeze the target, then fire an Ice spike';

  @override
  String get advComboUseFrostZoneOrIce =>
      'Use Frost zone or Ice roll near the target to freeze it.';

  @override
  String get advComboHitTargetWithIceSpike =>
      'Hit the target with an Ice spike before the ice melts.';

  @override
  String get advComboRollLeavesSmallIceZone =>
      'The roll leaves a small ice zone where it lands. Ice spike shatters frozen enemies, deals 3 damage to the dragon and melts the ice.';

  @override
  String get advComboReflectRoar => 'Reflect roar';

  @override
  String get advComboActivateCounterThenRoarTo =>
      'Activate Counter, then Roar to push rocks into enemies';

  @override
  String get advComboActivateCounterYouCanAlso =>
      'Activate Counter; you can also raise Reflect shield to block a hit.';

  @override
  String get advComboUseRoarOrLetShield =>
      'Use Roar or let the shield break to push rocks into enemies.';

  @override
  String get advComboShieldBlocksOneHitAnd =>
      'The shield blocks one hit and then pushes rocks. With Counter, rocks deal 4 damage to the dragon over 2.5 seconds and don\'t hurt cats.';

  @override
  String get advComboEliteLightning => 'Elite lightning';

  @override
  String get advComboActivateCatEyeThenHit =>
      'Activate Cat eye, then hit a nearby enemy with Lightning';

  @override
  String get advComboActivateCatEyeUseBlessing =>
      'Activate Cat eye. Use Blessing to extend it by 2 seconds once.';

  @override
  String get advComboStrikeTargetWithThunderboltWhile =>
      'Strike the target with Thunderbolt while Cat eye is active.';

  @override
  String get advComboLightningDeals6DamageTo =>
      'Lightning deals 6 damage to the dragon and cuts cooldowns by 2 seconds. Blessing restores 1 heart; at full health you get a 3-second shield.';

  @override
  String get advComboInferno => 'Inferno';

  @override
  String get advComboDropBombThenShootFireball =>
      'Drop a bomb, then shoot a Fireball into the burning zone';

  @override
  String get advComboDropFireBombOnTarget =>
      'Drop a Fire bomb on the target and wait for it to explode into a burning zone.';

  @override
  String get advComboShootFireballOrActivateFire =>
      'Shoot a Fireball, or activate Fire dash and use Fire breath on the burning zone.';

  @override
  String get advComboBombExplodesOnceMoreDealing =>
      'The bomb explodes once more, dealing 6 damage to the dragon. While dashing, Fire breath can also detonate the bomb.';

  @override
  String get campSayCatchMe => 'Bet you can\'t catch me!';

  @override
  String get campQuickHurryUp => 'Quick, hurry up!';

  @override
  String get campMissedMe => 'Missed me!';

  @override
  String get campPeekabooWhereAmI => 'Peekaboo! Where am I?';

  @override
  String get campSayNowYouSee => 'Now you see me, now you don\'t!';

  @override
  String get campSayNotInsured => 'Gently, I\'m not insured!';

  @override
  String get campMindIfIHitchRide => 'Mind if I hitch a ride?';

  @override
  String get campWrongHouseHuman => 'Wrong house, human!';

  @override
  String get campSayFengShui => 'This bed\'s feng shui is off!';

  @override
  String get campSayTakeBed => 'I\'ll take this bed!';

  @override
  String get campAreMealsIncludedHere => 'Are meals included here?';

  @override
  String get campQuietPeek => 'It\'s quiet now… just a peek';

  @override
  String get campTooNoisyBackToBush => 'Too noisy! Back to the bush!';

  @override
  String get campFoundMe => 'Found me!';

  @override
  String get campTooNoisy => 'Too noisy!';

  @override
  String get campOrangeCatIsFullAnd =>
      'The orange cat is full and fast asleep! Hold and drag it to a bed';

  @override
  String get campCalicoIsTiredFromPlaying =>
      'The calico is tired from playing! Hold and drag it to a bed';

  @override
  String campGreenBarIsUpHold(Object name) {
    return 'The green bar is up! Hold and drag $name to a bed';
  }

  @override
  String campIsComingToEatFish(Object name) {
    return '$name is coming to eat the fish…';
  }

  @override
  String get campShyHimalayanDropFishOutside =>
      'Shy Himalayan: drop fish OUTSIDE the circle, away from the cat';

  @override
  String get campPickyScottishFeedCat2 => 'Picky Scottish: feed the cat 2 fish';

  @override
  String campOnly2Drop1More(Object meals) {
    return 'Only $meals/2! Drop 1 more fish';
  }

  @override
  String campCalicoWantsPlay(Object playTaps, Object calicoTaps) {
    return 'The calico doesn\'t want fish! Tap the cat 3 times ($playTaps/$calicoTaps)';
  }

  @override
  String get campLonelyBlackCatOnlyEats =>
      'Lonely black cat: only eats fish where no other cat is around';

  @override
  String get campHungryOrangeCatDragFish =>
      'Hungry orange cat: drag a fish from below next to the cat to feed it';

  @override
  String commonNight(Object night) {
    return 'NIGHT $night';
  }

  @override
  String get commonBossNight => 'Boss night';

  @override
  String campRefuseDish(Object dish, Object wanted) {
    return 'I won\'t eat $dish! I want $wanted';
  }

  @override
  String get campEekYouStartledMe => 'Eek! You startled me!';

  @override
  String get campSoFullTimeToNap => 'So full! Time to nap in the straw bed…';

  @override
  String campChangedMyMindNowI(Object label) {
    return 'Changed my mind! Now I want $label';
  }

  @override
  String campYumNextDish(Object label) {
    return 'Yum! Next dish: $label';
  }

  @override
  String get campBigBellyMoreFish => 'Big belly, more fish!';

  @override
  String get campNotFullYetMoreFish => 'Not full yet! More fish!';

  @override
  String get campSoFullZzz => 'So full… zzz';

  @override
  String get campBlessedAndWellBehaved => 'Blessed and well-behaved!';

  @override
  String get campZzzPickMeUp => 'Zzz… pick me up';

  @override
  String get campRolling => 'Rolling!';

  @override
  String get campYarnTapToBeatWith => 'Yarn! Tap to the beat with me!';

  @override
  String get campPlayingWithYarnIsFun => 'Playing with yarn is fun… I\'m tired';

  @override
  String get campOffBeatHmph => 'Off beat! Hmph!';

  @override
  String get campOffBeat => 'Off beat!';

  @override
  String get campPlayMore => 'Play more!';

  @override
  String get campTiredPickMe => 'I\'m tired, pick me up…';

  @override
  String get campBreedOrange => 'Orange cat';

  @override
  String get campBreedOrangeTrait => 'Glutton';

  @override
  String get campBreedOrangeHow =>
      'Feed it 1 fish. After eating it naps for a long time, so carry it to a bed at your own pace.';

  @override
  String get advMainSkillSprint => 'Fire dash';

  @override
  String get campBreedBlack => 'Black cat';

  @override
  String get campBreedBlackTrait => 'Loner';

  @override
  String get campBreedBlackHow =>
      'Only eats fish in quiet spots: no other cat may be near the fish.';

  @override
  String get advMainSkillVanish => 'Shadow form';

  @override
  String get campBreedHimalaya => 'Himalaya';

  @override
  String get campBreedHimalayaTrait => 'Shy';

  @override
  String get campBreedHimalayaHow =>
      'Place the fish far from the cat. Too close and it gets startled and runs away.';

  @override
  String get advMainSkillRoll => 'Ice roll';

  @override
  String get campBreedScottish => 'Scottish';

  @override
  String get campBreedScottishTrait => 'Picky';

  @override
  String get campBreedScottishHow =>
      'Must eat 2 fish before it lets you pick it up.';

  @override
  String get advMainSkillShield => 'Reflect shield';

  @override
  String get campBreedCalico => 'Calico';

  @override
  String get campBreedCalicoTrait => 'Playful';

  @override
  String get campBreedCalicoHow =>
      'Doesn\'t care for fish! Tap the cat 3 times in a row to play; once it\'s tired you can pick it up.';

  @override
  String get advMainSkillHeal => 'Blessing';

  @override
  String get campChapterFrontYard => 'Front yard';

  @override
  String get campChapterFlowerGarden => 'Flower garden';

  @override
  String get campChapterKitchen => 'Kitchen';

  @override
  String get campChapterRooms => 'Playroom';

  @override
  String get campChapterDarkCorner => 'Dark corner';

  @override
  String get campChapterBigRescue => 'Big rescue';

  @override
  String get campMapKitchen => 'Kitchen';

  @override
  String get campMapKitchenRule => 'Counters and food carts block the way';

  @override
  String get campMapHedge => 'Flower garden';

  @override
  String get campMapHedgeRule =>
      'The Himalayan hides in flower bushes and only peeks out when it\'s quiet';

  @override
  String get campMapPlayroom => 'Playroom';

  @override
  String get campMapPlayroomRule =>
      'Yarn balls roll around the room, bouncing off the toy chest and tent';

  @override
  String get campMapAttic => 'Attic';

  @override
  String get campMapAtticRule =>
      'The black cat only eats fish placed in moonlight; passing clouds cover the moon';

  @override
  String get campMapYard => 'Front yard';

  @override
  String get campMapYardRule =>
      'A shaking drying rack is about to drop free dried fish; the orange cat rushes over';

  @override
  String get campMapStorm => 'Rescue station';

  @override
  String get campMapStormRule =>
      'Stormy night: flooding slows cats down and fish can\'t be dropped in water';

  @override
  String get campShopToys => 'Toys';

  @override
  String get campShopBeds => 'Beds';

  @override
  String get campShopFurniture => 'Furniture';

  @override
  String get campShopWall => 'Wall decor';

  @override
  String get campShopPlants => 'Plants & lights';

  @override
  String get campDecorYarn => 'Yarn ball';

  @override
  String get campDecorFlowers => 'Flower pot';

  @override
  String get campDecorFrames => 'Wall painting';

  @override
  String get campDecorBed => 'Cozy cushion';

  @override
  String get campDecorShelf => 'Bookshelf';

  @override
  String get campDecorPost => 'Scratching post';

  @override
  String get campDecorRug => 'Round rug';

  @override
  String get campDecorLantern => 'Lantern';

  @override
  String get campDecorLamp => 'Floor lamp';

  @override
  String get campDecorBowl => 'Small aquarium';

  @override
  String get campDecorSofa => 'Sofa';

  @override
  String get campDecorHouse => 'Wooden cat house';

  @override
  String get campCatSkillSprint => 'Sprint';

  @override
  String get campCatSkillFeint => 'Turn';

  @override
  String get campCatSkillZigzag => 'Zigzag';

  @override
  String get campCatSkillSlippery => 'Slipped';

  @override
  String get campCatSkillVanish => 'Vanish';

  @override
  String get campDishFish => 'Fish';

  @override
  String get campDishShrimp => 'Shrimp';

  @override
  String get campDishSalmon => 'Salmon';

  @override
  String get campDishYarn => 'Yarn ball';

  @override
  String get campLevelGettingStarted => 'Getting started';

  @override
  String get campLevelFishDryingRack => 'Fish drying rack';

  @override
  String get campLevelChubbyOrangeCat => 'Chubby orange cat';

  @override
  String get campLevelTimidCat => 'Timid cat';

  @override
  String get campLevelTiptoe => 'Tiptoe';

  @override
  String get campLevelVeryShyHimalayan => 'Very shy Himalayan';

  @override
  String get campLevelWhatsOnMenu => 'What\'s on the menu?';

  @override
  String get campLevelFreeloadingOrangeCat => 'Freeloading orange cat';

  @override
  String get campLevelGourmetScottish => 'Gourmet Scottish';

  @override
  String get campLevelPlayfulCat => 'Playful cat';

  @override
  String get campLevelTangledYarn => 'Tangled yarn';

  @override
  String get campLevelWildCalico => 'Wild calico';

  @override
  String get campLevelMoonlight => 'Moonlight';

  @override
  String get campLevelCloudedMoon => 'Clouded moon';

  @override
  String get campLevelGhostBlackCat => 'Ghost black cat';

  @override
  String get campLevelRainstorm => 'Rainstorm';

  @override
  String get campLevelRisingWater => 'Rising water';

  @override
  String get campLevelBossFamily => 'Boss family';

  @override
  String get campLevelNightShift => 'Night shift';

  @override
  String get campLevelPractice => 'Catching practice';

  @override
  String campLevelTitle(Object number, Object name) {
    return 'LEVEL $number · $name';
  }

  @override
  String get campLevelComplete => 'Level complete';

  @override
  String get commonCouldNotSyncProgressCheck =>
      'Could not sync progress. Check your connection and try again.';

  @override
  String get commonCouldNotSaveOnlineWill =>
      'Could not save online. Will retry later.';

  @override
  String get fishComeFishWithMe => 'Come fish with me!';

  @override
  String get fishWhatBigFish => 'What a big fish!';

  @override
  String get fishWaitForMe => 'Wait for me!';

  @override
  String get fishBedtime => 'Bedtime!';

  @override
  String get fishChatIsNotAllowedIn =>
      'Chat is not allowed in this room. Firebase permissions need updating.';

  @override
  String get fishCouldNotConnectToRoom => 'Could not connect to the room chat.';

  @override
  String get fishConnectToInternetToChat =>
      'Connect to the internet to chat in the room.';

  @override
  String get fishEnter1To120Characters => 'Enter 1 to 120 characters.';

  @override
  String get fishWaitMomentBeforeSendingAgain =>
      'Wait a moment before sending again.';

  @override
  String get fishChatIsNotReadyWait =>
      'Chat is not ready. Wait a moment and try again.';

  @override
  String get fishCouldNotSendCheckYour =>
      'Could not send. Check your connection and try again.';

  @override
  String get fishCaveMouth => 'Cave mouth';

  @override
  String get fishDeepCave => 'Deep cave';

  @override
  String get fishMountainHeart => 'Mountain heart';

  @override
  String get fishBoatSeatsAreNotConnected =>
      'Boat seats are not connected. The game\'s new Rules are needed.';

  @override
  String get fishSlowConnectionCouldNotBoard =>
      'Slow connection, could not board yet.';

  @override
  String get fishBackSeatIsTaken => 'The back seat is taken.';

  @override
  String get fishCouldNotBoardSeatMay =>
      'Could not board. The seat may be full or the Rules are out of date.';

  @override
  String get fishLighthouseTop => 'Lighthouse top';

  @override
  String get fishRiversideWalk => 'Riverside walk';

  @override
  String get fishCoconutIsland => 'Coconut island';

  @override
  String get fishLeftRoom => 'Left the room';

  @override
  String get commonClose => 'Close';

  @override
  String fishMapExplored(Object percent) {
    return 'MAP · $percent% EXPLORED';
  }

  @override
  String get fishCloseMap => 'Close map';

  @override
  String get fishYou => 'You';

  @override
  String get fishSameRoom => 'Same room';

  @override
  String get fishCopyRoomCode => 'Copy room code';

  @override
  String get fishNoRoomCodeYet => 'No room code yet';

  @override
  String fishRoomCode(Object code) {
    return 'Room code $code';
  }

  @override
  String get fishRoomCodesNeed7Digits => 'Room codes need 7 digits.';

  @override
  String get fishCouldNotConnectClearRoom =>
      'Could not connect. Clear the room code to play offline.';

  @override
  String get fishCouldNotJoinThisRoom => 'Could not join this room.';

  @override
  String get fishOpenMap => 'Open map';

  @override
  String get fishFishCollection => 'Fish collection';

  @override
  String get fishBackToBoat => 'Back to boat';

  @override
  String get fishStowRodToKeepRowing => 'Stow the rod to keep rowing';

  @override
  String get fishBackToOwnBoat => 'Back to own boat';

  @override
  String get commonSkip => 'Skip';

  @override
  String get fishNoRoomHasThisCode => 'No room has this code.';

  @override
  String get fishThisIsYourOwnRoom => 'This is your own room code.';

  @override
  String get fishBothDevicesNeedSameGame =>
      'Both devices need the same game version.';

  @override
  String get fishHostHasNotStartedFishing =>
      'The host has not started fishing yet.';

  @override
  String get fishYouCanStillPlayOffline =>
      'You can still play offline. Connect to the internet to get a room code.';

  @override
  String get fishPlayingOfflineTapReconnectWhen =>
      'Playing offline. Tap Reconnect when you are online.';

  @override
  String get fishEnter7DigitCode => 'Enter a 7-digit code.';

  @override
  String get fishConnectToInternetToJoin =>
      'Connect to the internet to join another room.';

  @override
  String get fishHostNeedsToUpdateGame =>
      'The host needs to update the game and re-enter fishing.';

  @override
  String get fishThisWorldAlreadyHas8 => 'This world already has 8 players.';

  @override
  String get fishHostHasLeft => 'The host has left.';

  @override
  String get fishNetworkError => 'Network error.';

  @override
  String fishJoinedRoom(Object name) {
    return '$name joined the room';
  }

  @override
  String commonDefaultCatName(Object number) {
    return 'Cat $number';
  }

  @override
  String get commonConnectToInternetToSign =>
      'Connect to the internet to sign in.';

  @override
  String get commonCouldNotSignInWith =>
      'Could not sign in with Google. Try again later.';

  @override
  String get fishGot1LegendaryBait => 'Got 1 legendary bait!';

  @override
  String get fishCouldNotTradeForBait => 'Could not trade for bait, try again.';

  @override
  String get fishCouldNotSaveTryAgain => 'Could not save, try again.';

  @override
  String get fishBaitHouse => 'Bait house';

  @override
  String get fishTradeFish => 'Trade fish';

  @override
  String fishCommonFish(Object cost) {
    return '$cost common fish';
  }

  @override
  String fishYouHaveFish(Object fishHave) {
    return 'You have $fishHave fish';
  }

  @override
  String get fishTrade5FishFor1 => 'TRADE 5 FISH FOR 1 BAIT';

  @override
  String get fishBuyWithCoins => 'Buy with coins';

  @override
  String fishCoins(Object price) {
    return '$price coins';
  }

  @override
  String fishYouHaveCoins(Object coins) {
    return 'You have $coins coins';
  }

  @override
  String fishBuy1BaitCoins(Object price) {
    return 'BUY 1 BAIT · $price COINS';
  }

  @override
  String get fishLegendaryBait => 'Legendary bait';

  @override
  String get fishLegendaryFish6 => 'Legendary fish ×6';

  @override
  String get fish1BaitFor1Cast => '1 bait for 1 cast';

  @override
  String get fishTrading => 'Trading…';

  @override
  String get fishNoCommonFishInBasket =>
      'No common fish in the basket · The Village is easiest';

  @override
  String get fishStep55TapFish =>
      'Step 5/5 · Tap the fish basket at the bottom left to see your catch';

  @override
  String get fishStep15TapWater => 'Step 1/5 · Tap the water to row there';

  @override
  String get fishStep25TapRod =>
      'Step 2/5 · Tap the rod button on the right to cast';

  @override
  String get fishStep35WaitFor =>
      'Step 3/5 · Wait for the float to sink, don\'t tap yet…';

  @override
  String get fishStep35BiteTap => 'Step 3/5 · A bite! Tap to strike!';

  @override
  String get fishStep45LetGo => 'Step 4/5 · Let go! The fish is pulling hard';

  @override
  String get fishStep45LineToo =>
      'Step 4/5 · Line too tight, let go to give slack';

  @override
  String get fishStep45HoldButton => 'Step 4/5 · Hold the button to reel in';

  @override
  String get fishCaughtItWellDone => 'Caught it! Well done';

  @override
  String get fishRowingToWoodenShip => 'Rowing to the wooden ship…';

  @override
  String get fishTapBigShipToEnter => 'Tap the big ship to enter the cabin';

  @override
  String get fishViewingWholeSeaTapTo =>
      'Viewing the whole sea · Tap to climb down';

  @override
  String get fishHeadingToRodShop => 'Heading to the rod shop…';

  @override
  String get fishHeadingToBoathouse => 'Heading to the boathouse…';

  @override
  String get fishRowingBackToBoathousePier =>
      'Rowing back to the boathouse pier…';

  @override
  String get fishRowingToFloatingMarket => 'Rowing to the floating market…';

  @override
  String get fishRowingToShrine => 'Rowing to the shrine…';

  @override
  String get fishRowingToBaitHouse => 'Rowing to the bait house…';

  @override
  String get fishSeaCaveShrineHasAwakened => 'The Sea Cave shrine has awakened';

  @override
  String get fishTapStoneShrineToOffer =>
      'Tap the stone shrine to offer the 3 legendary fish';

  @override
  String get fishTapFloatingMarketToSell =>
      'Tap the floating market to sell fish for coins';

  @override
  String get fishBaitHouseTrade5Common =>
      'Bait house · Trade 5 common fish for legendary bait';

  @override
  String get fishHeadingToLighthouse => 'Heading to the lighthouse…';

  @override
  String get fishHeadingToCaveInMountain =>
      'Heading to the cave in the mountain…';

  @override
  String get fishWalkingToShore => 'Walking to the water\'s edge to fish…';

  @override
  String get fishHeadingBackToBoat => 'Heading back to the boat…';

  @override
  String get fishTapShoreToWalkBack =>
      'Tap the shore to walk · Back to boat to keep rowing';

  @override
  String fishShells6TapBackTo(Object count) {
    return 'Shells $count/6 · Tap Back to boat to return to the pier';
  }

  @override
  String get fishDocking => 'Docking…';

  @override
  String get fishTapWoodenPierOnIsland =>
      'Tap the wooden pier on the island to go ashore';

  @override
  String get fishRowingTapRodOnRight =>
      'Rowing · Tap the rod on the right to fish here';

  @override
  String get fishActiveFishNearbyTapRod =>
      'Active fish nearby! Tap the rod to try your luck';

  @override
  String get fishTapWaterToRowTap => 'Tap water to row · Tap shore to walk';

  @override
  String get fishCastIntoActiveSpotBetter =>
      'Cast into the active spot · Better rare chances!';

  @override
  String get fishCasting => 'Casting…';

  @override
  String get fishWaitForFloatToMove =>
      'Wait for the float to move, then strike';

  @override
  String get fishBiteTapToStrike => 'A bite! Tap to strike!';

  @override
  String get fishPuttingFishInBasket => 'Putting the fish in the basket…';

  @override
  String fishTapRodToTryAgain(Object result) {
    return '$result · Tap the rod to try again';
  }

  @override
  String get fishRiverFishing => 'RIVER FISHING';

  @override
  String get fishCastingTitle => 'Casting';

  @override
  String get fishWaitingForBite => 'Waiting for a bite…';

  @override
  String get fishBite => 'BITE!';

  @override
  String get fishFishIsThrashing => 'The fish is thrashing!';

  @override
  String get fishReelingIn => 'Reeling in';

  @override
  String get fishSavingFish => 'Saving the fish…';

  @override
  String fishOopsCaught(Object item) {
    return 'Oops! Caught $item';
  }

  @override
  String fish1AddedToBasket(Object label) {
    return '+1 $label · Added to the basket';
  }

  @override
  String get fishFishGotAway => 'The fish got away';

  @override
  String get fishFishLetGoOfBait => 'The fish let go of the bait';

  @override
  String get fishStep45LineAbout => 'Step 4/5 · Line about to snap! Let go';

  @override
  String get fishLineSnapped => 'The line snapped';

  @override
  String get fishFishSlippedOffHook => 'The fish slipped off the hook';

  @override
  String get fishCouldNotPrepareBaitTry =>
      'Could not prepare the bait, try again';

  @override
  String get fishCouldNotSaveBaitTry => 'Could not save the bait, try again';

  @override
  String get fishStep35NotYet =>
      'Step 3/5 · Not yet! Wait for the float to sink fully';

  @override
  String get fishStruckTooEarly => 'Struck too early';

  @override
  String get fishCouldNotSaveFish => 'Could not save the fish';

  @override
  String get fishCatfishSwimmingReelSteadily =>
      'Catfish swimming · Reel steadily';

  @override
  String get fishAboutToDiveGetReady =>
      'About to dive! Get ready to give slack';

  @override
  String get fishDivingLetGoOfReel => 'Diving! Let go of reel';

  @override
  String get fishBackUpReelWhileYou => 'Back up · Reel while you can!';

  @override
  String get fishFishIsDeflatedReelIn => 'Fish is deflated · Reel in!';

  @override
  String get fishAboutToPuffGetReady => 'About to puff! Get ready to let go';

  @override
  String get fishPuffedUpGiveSlackWait =>
      'Puffed up! Give slack, wait for it to deflate';

  @override
  String get fishDeflatedReelIn => 'Deflated! Reel in!';

  @override
  String get fishFishIsRestingReelIn => 'Fish is resting · Reel in!';

  @override
  String get fishAboutToDashGetReady =>
      'About to dash! Get ready to give slack';

  @override
  String get fishFastDashLetGoOf => 'Fast dash! Let go of reel';

  @override
  String get fishFishIsTiredReelIn => 'Fish is tired · Reel in!';

  @override
  String get fishCirclingDownSwipeUpTo => 'Circling down · Swipe up to hold';

  @override
  String get fishCirclingUpSwipeDownTo => 'Circling up · Swipe down to hold';

  @override
  String get fishChangingCircleKeepBoatMid =>
      'Changing circle · Keep the boat mid-river';

  @override
  String get fishStubbornCarpKeepSteadyPull =>
      'Stubborn carp · Keep a steady pull';

  @override
  String get fishPerchTuggingReelGently => 'Perch tugging · Reel gently';

  @override
  String get fishFastSwimmerSteerAndReel =>
      'Fast swimmer · Steer and reel steadily';

  @override
  String get fishCalmWaterReelWhileYou => 'Calm water · Reel while you can';

  @override
  String get fishTailKickingBackGetReady =>
      'Tail kicking back · Get ready to give slack';

  @override
  String get fishPullingBackGiveSlackAnd =>
      'Pulling back! Give slack and hold the boat';

  @override
  String get fishStoppedKickingReelIn => 'Stopped kicking · Reel in!';

  @override
  String get fishWavesBuildingGetReadyTo =>
      'Waves building · Get ready to give slack';

  @override
  String get fishFirstDashLetGoOf => 'First dash · Let go of reel';

  @override
  String get fishFasterDashLetGoAnd => 'Faster dash · Let go and hold the boat';

  @override
  String get fishBigWavesGiveSlack => 'Big waves · Give slack!';

  @override
  String get fishWavesCalmingReelWhileYou =>
      'Waves calming · Reel while you can!';

  @override
  String get fishSilverGlowReelWhileYou => 'Silver glow · Reel while you can';

  @override
  String get fishShadowSinkingGetReadyTo =>
      'Shadow sinking · Get ready to give slack';

  @override
  String get fishGoneDeepGiveSlackWait =>
      'Gone deep · Give slack, wait for it to surface';

  @override
  String get fishCirclingHoldBoatThenReel =>
      'Circling · Hold the boat, then reel steadily';

  @override
  String get fishReelSteadilyKeepNeedleIn =>
      'Reel steadily · Keep the needle in the gold zone';

  @override
  String get fishCaughtIt => 'CAUGHT IT!';

  @override
  String get fishLostItem => 'Lost item';

  @override
  String get fishFishAgain => 'FISH AGAIN';

  @override
  String get fishChatIsNotReady => 'Chat is not ready.';

  @override
  String get fishDragToChoose => 'Drag to choose';

  @override
  String get fishRoomChat => 'Room chat';

  @override
  String fishLegendaryBaitCount(Object bait) {
    return '$bait legendary bait';
  }

  @override
  String fishBlock(Object name) {
    return 'Block $name';
  }

  @override
  String get fishReport => 'Report';

  @override
  String get fishQuickPhrases => 'Quick phrases';

  @override
  String get fishEmotes => 'Emotes';

  @override
  String get fishHistory => 'History';

  @override
  String fishBlocked(Object name) {
    return 'Blocked $name.';
  }

  @override
  String fishReportedAndBlocked(Object name) {
    return 'Reported and blocked $name.';
  }

  @override
  String fishBlockedCouldNotSendReport(Object name) {
    return 'Blocked $name. Could not send the report, try later.';
  }

  @override
  String get fishYourCatStickers => 'Your cat\'s';

  @override
  String get fishInteractionsGetCloseToFriend =>
      'Interactions (get close to a friend)';

  @override
  String get fishInteractWithNearestFriend =>
      'Interact with the nearest friend';

  @override
  String get fishTapMessageToModerate =>
      'Tap someone\'s message to block/report';

  @override
  String get fishUnblockedEveryone => 'Unblocked everyone.';

  @override
  String fishUnblock(Object blockedCount) {
    return 'Unblock ($blockedCount)';
  }

  @override
  String get fishNoMessagesYet => 'No messages yet';

  @override
  String get fishConnectingChat => 'Connecting chat…';

  @override
  String get fishTryReconnecting => 'Try reconnecting';

  @override
  String get fishTypeMessage => 'Type a message…';

  @override
  String get fishChatNotReady => 'Chat not ready';

  @override
  String get fishSendMessage => 'Send message';

  @override
  String get fishChooseCatToFish => 'CHOOSE A CAT TO FISH';

  @override
  String get commonRooms => 'Rooms';

  @override
  String get fishPickCatToEnterRoom => 'Pick a cat to enter the room';

  @override
  String get fishPickCatToStartYour => 'Pick a cat to start your fishing trip';

  @override
  String get fishLastTrip => 'Last trip';

  @override
  String get fishLegendaryBaitOnTapTo => 'Legendary bait: ON · Tap to turn off';

  @override
  String get fishLegendaryBaitOffTapTo =>
      'Legendary bait: OFF · Tap to turn on';

  @override
  String get fishHoldToReelReleaseTo => 'Hold to reel, release to give slack';

  @override
  String get fishStrike => 'Strike';

  @override
  String get fishSavingFishShort => 'Saving the fish';

  @override
  String get fishSaved => 'Retry saving';

  @override
  String get fishFishHere => 'Fish here';

  @override
  String get fishTreasureChest => 'TREASURE CHEST';

  @override
  String fishChestRefillsIn(Object time) {
    return 'Chest refills in $time';
  }

  @override
  String get fishFishAddedToBasket => 'Fish added to the basket!';

  @override
  String get fishClose => 'CLOSE';

  @override
  String get fishClaim => 'CLAIM';

  @override
  String get fishGoOutside => 'Go outside';

  @override
  String get fishShipCabin => 'SHIP CABIN';

  @override
  String get fishBedroom => 'BEDROOM';

  @override
  String fishMinutes(Object m) {
    return '$m min';
  }

  @override
  String fishHours(Object h) {
    return '$h h';
  }

  @override
  String fishHoursMinutes(Object h, Object m) {
    return '$h h $m min';
  }

  @override
  String get fishDistanceFromFishToBoat => 'Distance from fish to boat';

  @override
  String fishPercentLabel(Object percent) {
    return '$percent percent';
  }

  @override
  String get fishBoat => 'BOAT';

  @override
  String get fishLeft => 'LEFT';

  @override
  String get fishCaveCleared => 'CAVE CLEARED!';

  @override
  String get fishNewRecord => 'New record!';

  @override
  String fishFalls(Object falls) {
    return 'Falls $falls';
  }

  @override
  String fishChestGivesFishIncludingLanternfish(Object count) {
    return 'The chest gives $count fish, including a lanternfish!';
  }

  @override
  String fishChestGivesFish3Stars(Object count) {
    return 'The chest gives $count fish · 3 stars includes a lanternfish';
  }

  @override
  String fishGiftClaimedTodayNextGift(Object time) {
    return 'Gift claimed today · Next gift in $time';
  }

  @override
  String get fish3StarsCollect22Gold =>
      '3 stars: collect 22 gold fish, fall at most once';

  @override
  String fishCaveBest(Object stars, Object seconds) {
    return 'Best: $stars stars · $seconds s';
  }

  @override
  String get fishExit => 'EXIT';

  @override
  String get fishLeaveCave => 'Leave the cave';

  @override
  String fishCaveProgress(Object section, Object number, Object total,
      Object gold, Object goldTotal) {
    return '$section $number/$total  ·  Gold fish $gold/$goldTotal';
  }

  @override
  String get fishCaveStartHint =>
      'TAP TO RUN\nTap to jump · tap again in the air to double jump\nDodge stalactites, bats and falling ledges · collect gold fish for 3 stars';

  @override
  String get fishBoathouse => 'Boathouse';

  @override
  String get fishInUse => 'In use';

  @override
  String get fishChoose => 'Choose';

  @override
  String fishSoldCoins(Object count, Object coins) {
    return 'Sold $count · +$coins coins';
  }

  @override
  String get fishCouldNotSellTryAgain => 'Could not sell, try again';

  @override
  String get fishFloatingMarket => 'Floating market';

  @override
  String get commonFishBasket => 'Fish basket';

  @override
  String get fishTapFishToSell1 => 'Tap a fish to sell 1';

  @override
  String get fishBasketIsEmptyGoCatch =>
      'The basket is empty, go catch more fish and come back!';

  @override
  String get fishNoFishToSell => 'No fish to sell';

  @override
  String fishSellAllForCoins(Object sellAllCoins) {
    return 'Sell all for $sellAllCoins coins';
  }

  @override
  String get fishLegendaryFishAreKeptFor =>
      'Legendary fish are kept for the offering';

  @override
  String fishSellAllCoins(Object sellAllCoins) {
    return 'SELL ALL · $sellAllCoins COINS';
  }

  @override
  String fishSell1CoinsLeft(Object label, Object price, Object left) {
    return 'Sell 1 $label, $price coins, $left left';
  }

  @override
  String fishCoinsEach(Object label, Object price) {
    return '$label · $price coins each';
  }

  @override
  String get fishTodayOrder => 'TODAY\'S ORDER';

  @override
  String fishOrderCoinsEach(Object price) {
    return '$price coins each';
  }

  @override
  String fishYouHave(Object have) {
    return 'You have $have';
  }

  @override
  String get fishNotInBasket => 'Not in the basket';

  @override
  String fishNewOrderIn(Object time) {
    return 'New order in\n$time';
  }

  @override
  String get fishInBoat => ' · In the boat';

  @override
  String fishQuest(Object text, Object value) {
    return 'Quest: $text$value';
  }

  @override
  String get fishVillageFish => 'Village fish';

  @override
  String get fishMarket => 'Market';

  @override
  String get fishRareFish => 'Rare fish';

  @override
  String get fishActiveWater => 'Active water';

  @override
  String get fishFindShrine => 'Find shrine';

  @override
  String get fishExplore => 'Explore';

  @override
  String get commonMoonfish => 'Moonfish';

  @override
  String get fishSeaDragon => 'Sea dragon';

  @override
  String get fishOffering => 'Offering';

  @override
  String get fishVillage => 'Village';

  @override
  String get fishRiverMouth => 'River Mouth';

  @override
  String get fishBambooRiver => 'Bamboo River';

  @override
  String get fishAnyWater => 'Any water';

  @override
  String get fishRockyBaySeaCave => 'Rocky Bay → Sea Cave';

  @override
  String get fishAll7Areas => 'All 7 areas';

  @override
  String get fishSeaCaveNight => 'Sea Cave · night';

  @override
  String get fishOpenSea => 'Open Sea';

  @override
  String get fishSeaCaveShrine => 'Sea Cave shrine';

  @override
  String get fishFishingJourney => 'Fishing journey';

  @override
  String get fishLightUpShrineInSea => 'Light up the shrine in the Sea Cave';

  @override
  String fishStageIsStillSecretFinish(Object stage) {
    return 'Stage $stage is still secret. Finish the previous stage to unlock.';
  }

  @override
  String fishStage(Object stage) {
    return 'STAGE $stage';
  }

  @override
  String get fishDone => 'DONE';

  @override
  String fishLegendaryBaitReward(Object bait) {
    return '+$bait legendary bait';
  }

  @override
  String fishClaimed(Object text) {
    return 'Claimed $text';
  }

  @override
  String fishClaimReward(Object reward) {
    return 'Claim $reward';
  }

  @override
  String get fishCouldNotSaveRodTry => 'Could not save the rod, try again.';

  @override
  String get fishCouldNotBuyRodTry => 'Could not buy the rod, try again.';

  @override
  String get fishRodShop => 'Rod shop';

  @override
  String get fishUnlocksWhenYouFindSea =>
      'Unlocks when you find the Sea Cave shrine';

  @override
  String fishBuyCoins(Object price) {
    return 'Buy · $price coins';
  }

  @override
  String get fishCouldNotOfferFishTry => 'Could not offer the fish, try again.';

  @override
  String get fishShrineTitle => 'Sea Cave shrine';

  @override
  String get fishRitualComplete => 'RITUAL COMPLETE';

  @override
  String get fishOfferOneOfEachSpecies =>
      'Offer one of each species to light its statue';

  @override
  String get fishThreeStatuesHaveAwakenedSea =>
      'The three statues have awakened. The Sea Cave shrine shines!';

  @override
  String fishHabitatNight(Object habitat) {
    return '$habitat · night';
  }

  @override
  String get fishOffered => 'Offered';

  @override
  String get fishNoFishYet => 'No fish yet';

  @override
  String fishOffer1Left(Object stock) {
    return 'Offer 1 · $stock left';
  }

  @override
  String get fishRooms => 'ROOMS';

  @override
  String get fishJoinRoom => 'Join room';

  @override
  String get fishEnterRoomCode => 'Enter room code';

  @override
  String get fishJoinRoomButton => 'JOIN ROOM';

  @override
  String get fishMyRoom => 'MY ROOM';

  @override
  String get fishRejoinLastRoom => 'Rejoin the last room';

  @override
  String fishRejoin(Object room) {
    return 'Rejoin $room';
  }

  @override
  String get fishLighthouseIslandAndPirateShip =>
      'Lighthouse island and pirate ship in the game';

  @override
  String get fishYourRoomCode => 'YOUR ROOM CODE';

  @override
  String get fishNoCodeYet => 'No code yet';

  @override
  String get fishGetRoomCode => 'Get room code';

  @override
  String get fishCopyCode => 'Copy code';

  @override
  String get fishCopyInviteLink => 'Copy invite link';

  @override
  String get fishMoreAtNight => 'More at night';

  @override
  String get fishDayAndNight => 'Day and night';

  @override
  String get fishCollection => 'COLLECTION';

  @override
  String get fishCloseCollection => 'Close collection';

  @override
  String get commonFish => 'Fish';

  @override
  String get fishLostItemShort => 'Lost item';

  @override
  String get fishSmallTugsInShortBursts =>
      'Small, tugs in short bursts among mangrove roots.';

  @override
  String get fishGoggleEyedAndCuteDarts =>
      'Goggle-eyed and cute, darts across the mudflats.';

  @override
  String get fishSpottedBodySlowButStubborn =>
      'Spotted body, slow but stubborn in the rocky bay.';

  @override
  String get fishFinsYellowAsButterflyWings =>
      'Fins yellow as butterfly wings, glides close to rocks.';

  @override
  String get fishPaleWithTinyEyesDives =>
      'Pale, with tiny eyes. Dives deep now and then.';

  @override
  String get fishGlowingBlueDotsInCave =>
      'Glowing blue dots in the cave, swims in circles.';

  @override
  String get fishQuickTugsLineAgainAnd =>
      'Quick, tugs the line again and again.';

  @override
  String get fishGentleGoodForNewAnglers => 'Gentle, good for new anglers.';

  @override
  String get fishStrongAndStubbornSlowBut =>
      'Strong and stubborn, slow but powerful pull.';

  @override
  String get fishRisingBubblesMeanDiveGive =>
      'Rising bubbles mean a dive. Give slack, reel when it surfaces.';

  @override
  String get fishSwimsInCirclesSwipeAgainst =>
      'Swims in circles. Swipe against the arrow to hold the boat.';

  @override
  String get fishTinyButVeryFast => 'Tiny but very fast.';

  @override
  String get fishOnlyBitesOnBambooRiver =>
      'Only bites on Bamboo River. Pulls back suddenly, give slack.';

  @override
  String get fishOnlyBitesInOpenSea =>
      'Only bites in the Open Sea. Dashes in bursts, give slack.';

  @override
  String get fishOnlyBitesAtNightIn =>
      'Only bites at night in the Sea Cave. Reel hard when it glows silver.';

  @override
  String get fishSmallSeaFishInSchools =>
      'Small sea fish in schools, fairly easy to catch.';

  @override
  String get fishGiveSlackWhenItDashes =>
      'Give slack when it dashes. Reel when it rests.';

  @override
  String get fishOrangeAndWhiteStripesZigzags =>
      'Orange and white stripes, zigzags through the sea.';

  @override
  String get fishStopReelingWhenItPuffs =>
      'Stop reeling when it puffs up. Reel in when it deflates.';

  @override
  String get fishSomeoneDroppedItWadingStream =>
      'Someone dropped it wading the stream.';

  @override
  String get fishOldButSoleIsStill => 'Old, but the sole is still whole.';

  @override
  String get fishRememberToPickUpLitter =>
      'Remember to pick up litter to keep the lake clean.';

  @override
  String get fishPickedUpOnIslandBeach =>
      'Picked up on the island beach, 6 per day.';

  @override
  String fishCaught(Object count) {
    return 'Caught ×$count';
  }

  @override
  String get fishRecord => 'RECORD';

  @override
  String get fishNotWeighed => 'Not weighed';

  @override
  String get fishArea => 'Area';

  @override
  String get fishOftenIn => 'Often in';

  @override
  String get fishBites => 'Bites';

  @override
  String get fishPull => 'Pull';

  @override
  String get fishSpeed => 'Speed';

  @override
  String get fishNotCaughtYetVisitThis =>
      'Not caught yet. Visit this area to find it!';

  @override
  String get fishNotCaughtYet => 'Not caught yet';

  @override
  String get fishShowOffFish => 'Show off fish';

  @override
  String get fishBoatBasket => 'Basket boat';

  @override
  String get fishBoatBasketEffect => 'Fish pull the boat 30% less';

  @override
  String get fishBoatPaper => 'Paper boat';

  @override
  String get fishBoatPaperEffect => 'Rows 25% faster';

  @override
  String get fishBoatSwan => 'Swan';

  @override
  String get fishBoatSwanEffect => 'Sees active fish 50% farther';

  @override
  String get fishRodClassic => 'Spin rod';

  @override
  String get fishRodClassicEffect => 'Reels 10% faster';

  @override
  String get fishRodBamboo => 'Bamboo rod';

  @override
  String get fishRodBambooEffect => 'Bites come 25% sooner';

  @override
  String get fishRodLantern => 'Lantern rod';

  @override
  String get fishRodLanternEffect => 'Night fish ×1.5 after dark';

  @override
  String get fishRegionVillage => 'Village';

  @override
  String get fishRegionBamboo => 'Bamboo River';

  @override
  String get fishRegionMangrove => 'Mangroves';

  @override
  String get fishRegionCoast => 'River Mouth';

  @override
  String get fishRegionRockyBay => 'Rocky Bay';

  @override
  String get fishRegionOpenSea => 'Open Sea';

  @override
  String get fishRegionCave => 'Sea Cave';

  @override
  String get fishQuestVillageFish => 'Catch 3 fish in the Village';

  @override
  String get fishQuestVillageFishHint =>
      'Tap the water to row, tap the rod to cast.';

  @override
  String get fishQuestBambooRare => 'Catch 1 rare fish on Bamboo River';

  @override
  String get fishQuestBambooRareHint =>
      'Row to Bamboo River, try for catfish, koi or goldfish, then keep exploring.';

  @override
  String get fishQuestActiveWater => 'Fish where the water is active';

  @override
  String get fishQuestActiveWaterHint =>
      'Head on to the Mangroves and look for bubbles or jumping fish. Active spots in other areas count too.';

  @override
  String get fishQuestSell => 'Sell fish at the floating market';

  @override
  String get fishQuestSellHint =>
      'Head out to the River Mouth. Tap the floating market to sell fish for coins.';

  @override
  String get fishQuestFindShrine => 'Find the shrine in the Sea Cave';

  @override
  String get fishQuestFindShrineHint =>
      'The cave is on the upper shore of Rocky Bay. Row into the cave mouth.';

  @override
  String get fishQuestExploreWorld => 'Explore all 7 areas';

  @override
  String get fishQuestExploreWorldHint =>
      'Visit every area on the map, including the Sea Cave and Open Sea. Then start hunting the 3 legendary fish to offer.';

  @override
  String get fishQuestNessie => 'Catch the Nessie Cat';

  @override
  String get fishQuestNessieHint =>
      'Nessie only bites on Bamboo River. Legendary bait helps; after many misses there it is sure to appear.';

  @override
  String get fishQuestMoonfish => 'Catch the moonfish';

  @override
  String get fishQuestMoonfishHint =>
      'Only bites at night in the Sea Cave. When reeling, give slack while it dives and pull hard when it glows silver.';

  @override
  String get fishQuestSeaDragon => 'Catch the sea dragon';

  @override
  String get fishQuestSeaDragonHint =>
      'Only bites in the Open Sea. Legendary bait helps; when reeling, give slack while the dragon dashes.';

  @override
  String get fishQuestShrine => 'Offer all 3 legendary species';

  @override
  String get fishQuestShrineHint =>
      'Bring 3 legendary fish to the shrine in the Sea Cave.';

  @override
  String get fishDayPartNight => 'Late night';

  @override
  String get fishDayPartDawn => 'Dawn';

  @override
  String get fishDayPartMorning => 'Morning';

  @override
  String get fishDayPartNoon => 'Noon';

  @override
  String get fishDayPartAfternoon => 'Afternoon';

  @override
  String get fishDayPartSunset => 'Sunset';

  @override
  String get fishDayPartEvening => 'Evening';

  @override
  String get fishInteract1 => 'High five';

  @override
  String get fishInteract2 => 'Hug';

  @override
  String get fishInteract3 => 'Share fish';

  @override
  String get fishInteract4 => 'Cheek rub';

  @override
  String get fishInteract5 => 'Lean in';

  @override
  String get fishEmoteOrange1 => 'Lick lips';

  @override
  String get fishEmoteOrange2 => 'Craving fish';

  @override
  String get fishEmoteOrange3 => 'Full belly';

  @override
  String get fishEmoteOrange4 => 'Fast asleep';

  @override
  String get fishEmoteOrange5 => 'Wink';

  @override
  String get fishEmoteOrange6 => 'Fish nibble';

  @override
  String get fishEmoteOrange7 => 'So hungry';

  @override
  String get fishEmoteOrange8 => 'Hi there';

  @override
  String get fishEmoteBlack1 => 'Hiding';

  @override
  String get fishEmoteBlack2 => 'Hmph';

  @override
  String get fishEmoteBlack3 => 'Mystery';

  @override
  String get fishEmoteBlack4 => 'Peeking';

  @override
  String get fishEmoteBlack5 => 'Blushing';

  @override
  String get fishEmoteBlack6 => 'Startled';

  @override
  String get fishEmoteBlack7 => 'Face cover';

  @override
  String get fishEmoteBlack8 => 'Yawn';

  @override
  String get fishEmoteHimalaya1 => 'Shy';

  @override
  String get fishEmoteHimalaya2 => 'Spooked';

  @override
  String get fishEmoteHimalaya3 => 'Teary';

  @override
  String get fishEmoteHimalaya4 => 'Shy hello';

  @override
  String get fishEmoteHimalaya5 => 'Hug knees';

  @override
  String get fishEmoteHimalaya6 => 'Snow hide';

  @override
  String get fishEmoteHimalaya7 => 'Phew';

  @override
  String get fishEmoteHimalaya8 => 'Bashful';

  @override
  String get fishEmoteScottish1 => 'Meh';

  @override
  String get fishEmoteScottish2 => 'Behold';

  @override
  String get fishEmoteScottish3 => 'Tea time';

  @override
  String get fishEmoteScottish4 => 'Not bad';

  @override
  String get fishEmoteScottish5 => 'Cool';

  @override
  String get fishEmoteScottish6 => 'Speechless';

  @override
  String get fishEmoteScottish7 => 'Fluffball';

  @override
  String get fishEmoteScottish8 => 'Sulk';

  @override
  String get fishEmoteCalico1 => 'Tongue out';

  @override
  String get fishEmoteCalico2 => 'LOL';

  @override
  String get fishEmoteCalico3 => 'Yarn pounce';

  @override
  String get fishEmoteCalico4 => 'Jump for joy';

  @override
  String get fishEmoteCalico5 => 'Peace';

  @override
  String get fishEmoteCalico6 => 'Starry eyes';

  @override
  String get fishEmoteCalico7 => 'Bleh';

  @override
  String get fishEmoteCalico8 => 'Heart toss';

  @override
  String get fishSpeciesPerch => 'Perch';

  @override
  String get fishSpeciesTilapia => 'Tilapia';

  @override
  String get fishSpeciesCarp => 'Carp';

  @override
  String get fishSpeciesCatfish => 'Catfish';

  @override
  String get fishSpeciesKoi => 'Koi';

  @override
  String get fishSpeciesGoldfish => 'Goldfish';

  @override
  String get fishSpeciesCatMew => 'Nessie Cat';

  @override
  String get fishSpeciesSardine => 'Sardine';

  @override
  String get fishSpeciesMackerel => 'Mackerel';

  @override
  String get fishSpeciesClownfish => 'Clownfish';

  @override
  String get fishSpeciesPufferfish => 'Pufferfish';

  @override
  String get fishSpeciesFlipFlop => 'Flip-flop';

  @override
  String get fishSpeciesOldBoot => 'Old boot';

  @override
  String get fishSpeciesTinCan => 'Empty can';

  @override
  String get fishSpeciesGoby => 'Goby';

  @override
  String get fishSpeciesMudskipper => 'Mudskipper';

  @override
  String get fishSpeciesGrouper => 'Grouper';

  @override
  String get fishSpeciesButterflyfish => 'Butterflyfish';

  @override
  String get fishSpeciesCavefish => 'Blind cavefish';

  @override
  String get fishSpeciesLanternfish => 'Lanternfish';

  @override
  String get fishSpeciesSeaDragon => 'Sea dragon';

  @override
  String get fishSpeciesMoonfish => 'Moonfish';

  @override
  String get fishSpeciesSeashell => 'Seashell';

  @override
  String get fishRarityCommon => 'Common';

  @override
  String get fishRarityRare => 'Rare';

  @override
  String get fishRarityPrecious => 'Precious';

  @override
  String get fishRarityVeryRare => 'Very rare';

  @override
  String get fishRarityLegendary => 'Legendary';

  @override
  String get fishRarityJunk => 'Lost item';

  @override
  String get fishHabitatVillageSea => 'Village / Sea';

  @override
  String get fishHabitatAnyWater => 'Any water';

  @override
  String get fishHabitatIslandBeach => 'Island beach';

  @override
  String get nightCatsInCagesLingerFor => 'Cats in cages linger for 6 seconds';

  @override
  String get nightCatsStopSwitchingBushesFor =>
      'Cats stop switching bushes for 6 seconds';

  @override
  String get nightAllRaftsStopFor6 => 'All rafts stop for 6 seconds';

  @override
  String get nightStoppedTrainKeepsItsDoors =>
      'A stopped train keeps its doors open for 6 seconds';

  @override
  String get nightCatsInMachineLieStill =>
      'Cats in the machine lie still for 6 seconds';

  @override
  String get nightHelperCalmCages =>
      'Missed locks don\'t spook cats for 8 seconds';

  @override
  String get nightHittingCatOrMissingHerd =>
      'Hitting a cat or missing a herd isn\'t punished for 8 seconds';

  @override
  String get nightRaftsHittingRocksOrEach =>
      'Rafts hitting rocks or each other only pause for 8 seconds';

  @override
  String get nightHelperCalmClaw =>
      'Cats don\'t dodge the claw or wriggle loose for 8 seconds';

  @override
  String get nightCatsWalkToLinesTwice =>
      'Cats walk to lines twice as fast; wrong cars just wait for 8 seconds';

  @override
  String get nightCageLockWindowDrainsAt =>
      'The cage lock window drains at half speed for 10 seconds';

  @override
  String get nightCatsSwitchBushesAtHalf =>
      'Cats switch bushes at half speed for 10 seconds';

  @override
  String get nightWaterFlowsAtHalfSpeed =>
      'The water flows at half speed for 10 seconds';

  @override
  String get nightStoppedTrainClosesItsDoors =>
      'A stopped train closes its doors at half speed for 10 seconds';

  @override
  String get nightGrabRange50WiderFor => 'Grab range 50% wider for 10 seconds';

  @override
  String get nightLockWhenCatIs70 =>
      'Lock when a cat is 70% inside for 10 seconds';

  @override
  String get nightBushesWithCatsShakeFor =>
      'Bushes with cats shake for 10 seconds';

  @override
  String get nightEveryDockAcceptsEveryColour =>
      'Every dock accepts every colour for 10 seconds';

  @override
  String get nightEveryGrabHoldsCatsDon =>
      'Every grab holds, cats don\'t fall for 10 seconds';

  @override
  String get nightEveryCarAcceptsEveryBreed =>
      'Every car accepts every breed for 10 seconds';

  @override
  String get night2CatsTrustBaitAnd =>
      '2 cats trust the bait and linger 2 seconds longer in cages';

  @override
  String get night2CatsMove1Bush => '2 cats move 1 bush towards the basket';

  @override
  String get night2RaftsSwitchToLane =>
      '2 rafts switch to the lane of their matching dock';

  @override
  String get night2CatsWalkRightUp => '2 cats walk right up to the chute';

  @override
  String get night2WaitingCatsWalkTo =>
      '2 waiting cats walk to the right car line';

  @override
  String nightRescueRhythmMoonlight(Object reward) {
    return 'Rescue rhythm · +$reward Moonlight';
  }

  @override
  String get nightPairWithLongWickTo =>
      'Pair with Long wick to keep many lanterns lit at once.';

  @override
  String get nightPairWithPrismMoonSpots =>
      'Pair with Prism: moon spots still make light crossings.';

  @override
  String get nightPairWithBrightLanternTo =>
      'Pair with Bright lantern to widen the resting corner.';

  @override
  String get nightPairWithLanternRelayTo =>
      'Pair with Lantern relay to make up for fewer lanterns.';

  @override
  String get nightPairWithFragrantFishSo =>
      'Pair with Fragrant fish so cats reach cart-dropped fish faster.';

  @override
  String get nightPairWithClothWheelsTo =>
      'Pair with Cloth wheels to cut more noise.';

  @override
  String get nightPairWithClosingBellTo =>
      'Pair with Closing bell to rescue and lower noise for longer.';

  @override
  String get nightPairWithRescueRhythmTo =>
      'Pair with Rescue rhythm to lower noise and earn more.';

  @override
  String get nightPairWithSharedFishPlatter =>
      'Pair with Shared fish platter to welcome cats from both sides.';

  @override
  String get nightPairWithWidePlanksSo =>
      'Pair with Wide planks so cats cross bridges more easily.';

  @override
  String get nightPairWithFishReserveUnclaimed =>
      'Pair with Fish reserve: unclaimed fish is refunded, eaten portions are not.';

  @override
  String get nightPairWithLanternBellAuto =>
      'Pair with Lantern bell: the auto-reopen rings the bell.';

  @override
  String get nightPairWithEagerHelpersTo =>
      'Pair with Eager helpers to use skills more often.';

  @override
  String get nightFreeFishAndFishAlready =>
      'Free fish and fish already claimed by a cat aren\'t refunded.';

  @override
  String get nightWarmHugExtendsChainWindow =>
      'Warm hug extends the chain window by 2s/level.';

  @override
  String get nightPairWithFragrantFishTo =>
      'Pair with Fragrant fish to start the night faster.';

  @override
  String get nightPairFragrantSpread =>
      'Pair with Fragrant fish to spread 35%/level farther.';

  @override
  String get nightPairWithBlackCatHelper =>
      'Pair with the black cat helper to keep nearby cats from getting startled.';

  @override
  String get nightPairWithSharedTriggerTo =>
      'Pair with Shared trigger to watch many slots at once.';

  @override
  String get nightPairFragrantCages =>
      'Pair with Fragrant fish to make up time leading cats into cages.';

  @override
  String get nightPairWithDeepBaitSo =>
      'Pair with Deep bait so two cats are inside the lock window together.';

  @override
  String get nightPairWithStillReedsTo =>
      'Pair with Still reeds to follow each step more easily.';

  @override
  String get nightPairFragrantBushes =>
      'Pair with Fragrant fish to lure cats into the bush you chose.';

  @override
  String get nightPairBlackCatHerding =>
      'Pair with the black cat helper to herd cats more safely.';

  @override
  String get nightPairWithLanternBellFirst =>
      'Pair with Lantern bell: the first find rings the bell.';

  @override
  String get nightPairWithHiddenRocksTo =>
      'Pair with Hidden rocks to take risky shortcuts.';

  @override
  String get nightPairWithFragrantFishAnd =>
      'Pair with Fragrant fish and raft anchor fish for more time to switch gates.';

  @override
  String get nightPairWithDockRopeRafts =>
      'Pair with Dock rope: rafts next to the shared dock get pulled in too.';

  @override
  String get nightPairWithSharedDockSo =>
      'Pair with Shared dock so middle and side lanes dock easily.';

  @override
  String get nightPairWithStationPorterTo =>
      'Pair with Station porter to line up more cats each trip.';

  @override
  String get nightPairWithSharedCarSo =>
      'Pair with Shared car so late cats still catch the train.';

  @override
  String get nightHardToSortCatsCan =>
      'Hard-to-sort cats can go into the middle car.';

  @override
  String get nightPairWithEarlyWhistleTo =>
      'Pair with Early whistle to switch lines several times before the train arrives.';

  @override
  String get nightPairWithWideClawEasy =>
      'Pair with Wide claw: easy to aim and still a sure grab.';

  @override
  String get nightPairWithDoubleGrabSo =>
      'Pair with Double grab so the wide range catches two cats.';

  @override
  String get nightPairWithFishToGather =>
      'Pair with Fish to gather cats and grab nonstop.';

  @override
  String get nightDropFishSoCatsBunch =>
      'Drop fish so cats bunch up, then grab two at once.';

  @override
  String get nightLanternBell => 'Lantern bell';

  @override
  String nightChainX(Object chain) {
    return 'Chain x$chain';
  }

  @override
  String nightPrismMoonlight(Object reward) {
    return 'Prism · +$reward Moonlight';
  }

  @override
  String nightMoonPouchBanner(Object seconds) {
    return 'Moon pouch · helpers recharge ${seconds}s faster';
  }

  @override
  String nightHelpedCats(Object relicName, Object helped) {
    return '$relicName · helped $helped cats';
  }

  @override
  String nightRelicCatsStep(Object relicName, Object count) {
    return '$relicName · $count cats moved 1 step';
  }

  @override
  String get night2sAfterglow => '+2s afterglow';

  @override
  String get night1CatHearsBell20 => '+1 cat hears the bell, +20% range';

  @override
  String get night1sHelperRechargePerBeat => '+1s helper recharge per beat';

  @override
  String get night2sChainWindow => '+2s chain window';

  @override
  String get night1MoonlightPerRescueAt =>
      '+1 Moonlight per rescue at light crossings';

  @override
  String get nightLanternsGlowWhileAfterGoing =>
      'Lanterns glow a while after going out';

  @override
  String get nightQuietAfterCartsLastsLonger =>
      'Quiet after carts lasts longer';

  @override
  String get nightRetractedBridgesGlowWhileLonger =>
      'Retracted bridges glow a while longer';

  @override
  String get nightCatsLingerInCagesLonger => 'Cats linger in cages longer';

  @override
  String get nightPawPrintsStayVisibleLonger =>
      'Paw prints stay visible longer';

  @override
  String get nightRaftAnchorFishLastsLonger => 'Raft anchor fish lasts longer';

  @override
  String get nightTrainsStayAtPlatformLonger =>
      'Trains stay at the platform longer';

  @override
  String get nightFishKeepsCatsGatheredLonger =>
      'Fish keeps cats gathered longer';

  @override
  String nightCatsEdgeTowardsBasket(Object control) {
    return '$control: cats edge towards the basket';
  }

  @override
  String nightHoldNearbyRafts2s(Object control) {
    return '$control: hold nearby rafts 2s';
  }

  @override
  String nightCatsWalkToTheirLine(Object control) {
    return '$control: cats walk to their line';
  }

  @override
  String nightNearbyCatsLieStill(Object control) {
    return '$control: nearby cats lie still';
  }

  @override
  String nightNearbyCatsTrustBait(Object control) {
    return '$control: nearby cats trust the bait';
  }

  @override
  String nightNearbyCatsMoveStep(Object control) {
    return '$control: nearby cats move a step';
  }

  @override
  String nightHelpersRecharge2s(Object control) {
    return '$control: helpers recharge 2s';
  }

  @override
  String get nightChainRescuesHelpNearbyCats =>
      'Chain rescues: help nearby cats';

  @override
  String nightRescueWhereMoonMeets3(Object light) {
    return 'Rescue where moon meets $light: +3';
  }

  @override
  String get nightAfterglowStillChainsCharmAnd =>
      'Afterglow still chains the Charm and makes Prism light crossings.';

  @override
  String get nightMoonPouchTriggersTogetherOn =>
      'Moon pouch: triggers together on the first use.';

  @override
  String get nightLanternBellMovesCatsStep =>
      'Lantern bell: moves cats a step and recharges helpers.';

  @override
  String get nightPrismChainsOf3Give =>
      'Prism: chains of 3+ give 2 extra Moonlight.';

  @override
  String get nightChainCharmChainsOf3 =>
      'Chain charm: chains of 3+ give 2 extra Moonlight.';

  @override
  String nightArrivalRule(Object pace, Object description) {
    return 'Pace — $pace: $description';
  }

  @override
  String get nightCatsInLightBehaveBetter =>
      'Cats in the light behave better and wait twice as long to be picked up';

  @override
  String get nightThickCloudsMoonStaysCovered =>
      'Thick clouds: the moon stays covered longer';

  @override
  String nightBedsMoveEvery(Object seconds) {
    return 'Beds move every $seconds seconds';
  }

  @override
  String nightOnlyBaitFishAllNight(Object fishCount) {
    return 'Only $fishCount bait fish all night';
  }

  @override
  String get nightLastCatIsBossCat => 'The last cat is the boss cat';

  @override
  String get nightThickClouds => 'Thick clouds';

  @override
  String get nightMovingBeds => 'Moving beds';

  @override
  String nightFish(Object fishCount) {
    return '$fishCount fish';
  }

  @override
  String get nightAllCatsHaveArrived => 'All cats have arrived';

  @override
  String get nightNextWaveWaitsForSpace => 'Next wave waits for space';

  @override
  String nightNextWaveIn(Object seconds) {
    return 'Next wave: ${seconds}s';
  }

  @override
  String get nightDaybreakAlready => 'DAYBREAK ALREADY!';

  @override
  String get nightDrop => 'DROP';

  @override
  String get nightGrabMiddleIfClawLands =>
      'Grab the middle: if the claw lands off-centre the cat may slip out halfway';

  @override
  String get nightTemperBlackCatsDodgeClaw =>
      'Temper: black cats dodge the claw, calicos wriggle and fall easily';

  @override
  String get nightSwingingClawClawSwaysAs =>
      'Swinging claw: the claw sways as it drops';

  @override
  String get nightFastCatsCatsInMachine =>
      'Fast cats: cats in the machine move faster';

  @override
  String get nightDropFishInsideMachine => 'Drop fish inside the machine';

  @override
  String get nightMissedGrab => 'Missed grab!';

  @override
  String get nightCatSlippedOutOfClaw =>
      'The cat slipped out of the claw! Aim at the middle of the cat';

  @override
  String get nightGrabbedToy1Moonlight => 'Grabbed a toy! +1 Moonlight';

  @override
  String get nightSignalCartTapCartTo =>
      'Signal the cart: tap the cart to quiet it; tap while the sign is lit and it goes fully silent';

  @override
  String get nightQuietAfterCartCatsBehave =>
      'Quiet after the cart: cats behave and noise drops fast';

  @override
  String get nightFishCartUnclaimedFishBy =>
      'Fish cart: unclaimed fish by the road get carted away';

  @override
  String get nightCartWillGoFullySilent => 'The cart will go fully silent';

  @override
  String get nightCartGoesBitQuieter => 'The cart goes a bit quieter';

  @override
  String get nightMatchingDocksRaftsOnlyDock =>
      'Matching docks: rafts only dock where the colour matches the cat\'s flag';

  @override
  String nightRaftAnchorFishDropFish(Object seconds) {
    return 'Raft anchor fish: drop fish on a raft to hold it for ${seconds}s';
  }

  @override
  String get nightLinkedGatesOneGateTurns =>
      'Linked gates: one gate turns the whole column';

  @override
  String get nightRaftCollisionsTwoRaftsThat =>
      'Raft collisions: two rafts that get too close both turn back';

  @override
  String get nightDropFishOntoRaft => 'Drop fish onto a raft';

  @override
  String nightDockSwitchedTo(Object dock, Object breed) {
    return 'Dock $dock switched to $breed';
  }

  @override
  String get nightWrongDockRaftsMustReach =>
      'Wrong dock! Rafts must reach the dock of the same colour';

  @override
  String get nightTwoRaftsCollidedBackTo =>
      'Two rafts collided! Back to the start dock';

  @override
  String get nightRaftDriftedOffCourseBack =>
      'The raft drifted off course! Back to the start dock';

  @override
  String get nightLitZoneCatsBehaveAnd =>
      'Lit zone: cats behave and don\'t pull tricks';

  @override
  String get nightMoonSpotsBlueSpotStays =>
      'Moon spots: a blue spot stays lit after the moonbeam passes';

  @override
  String get nightLanternRelayLightingLanternAdds =>
      'Lantern relay: lighting a lantern adds time to the nearest one';

  @override
  String get nightLanternIsCoolingDownWait =>
      'The lantern is cooling down, wait a moment';

  @override
  String get nightCarSignsCatsOnlyBoard =>
      'Car signs: cats only board the car whose sign matches their collar colour';

  @override
  String get nightLineUpTapCatThen =>
      'Line up: tap a cat, then tap a car\'s line';

  @override
  String get nightLateSignsSignsOnlyAppear =>
      'Late signs: signs only appear when the train arrives';

  @override
  String get nightShortStopsTrainStaysAt =>
      'Short stops: the train stays at the platform for less time';

  @override
  String get nightBusyLineNextTrainComes =>
      'Busy line: the next train comes sooner';

  @override
  String get nightDropFishOnEmptyLine =>
      'Drop fish on an empty line to call a waiting cat';

  @override
  String nightWrongCarGoesBackTo(Object breed) {
    return 'Wrong car! $breed goes back to the bench';
  }

  @override
  String get nightThreeRoofsCatsAppearOn =>
      'Three roofs: cats appear on all three roofs';

  @override
  String get nightMiddleRoofOnlyPutFish =>
      'Middle roof: only put fish on the middle roof, lower bridges so cats can cross';

  @override
  String nightBridgeRepairing(Object seconds) {
    return 'Bridge under repair · ${seconds}s';
  }

  @override
  String get nightPlankBridgeIsBeingPulled =>
      'The plank bridge is being pulled back';

  @override
  String get nightCageTrapsEveryBreedWalks =>
      'Cage traps: every breed walks into cages, no carrying needed';

  @override
  String get nightGreenLockTapWhenCage =>
      'Green lock: tap when the cage glows green; bosses linger less';

  @override
  String get nightDropFishInEmptyCage => 'Drop fish in an empty cage';

  @override
  String get nightThisSlotIsBusyPick => 'This slot is busy, pick another';

  @override
  String get nightWaitForCatToGet =>
      'Wait for the cat to get in before locking';

  @override
  String get nightMissedWaitForGreenSignal =>
      'Missed! Wait for the green signal when the cat is fully inside';

  @override
  String get nightReedTracksCatThatMoves =>
      'Reed tracks: a cat that moves leaves yellow paw prints';

  @override
  String get nightHerdingTapBushNextTo =>
      'Herding: tap a bush next to a cat and it runs one bush away from the tap';

  @override
  String get nightMissedHerdIfNoCat =>
      'Missed herd: if no cat runs, nearby cats switch spots';

  @override
  String get nightTappingCatItPanicsAnd =>
      'Tapping a cat: it panics and counts as a mistake';

  @override
  String get nightPutFishInReedBush => 'Put fish in a reed bush';

  @override
  String get nightThisBushIsRustlingTap =>
      'This bush is rustling, tap it to search';

  @override
  String get nightBushNotReady => 'This bush can\'t be used yet';

  @override
  String get nightYouHitHidingSpotCat =>
      'You hit a hiding spot! The cat panics';

  @override
  String get nightMissedNearbyCatsSwitchSpots =>
      'Missed! Nearby cats switch spots';

  @override
  String nightHerdedCatsReachedExit(Object saved) {
    return 'Herded · $saved cats reached the exit';
  }

  @override
  String get nightCatWasHerdedToFarther =>
      'The cat was herded to a farther bush';

  @override
  String get nightCatIsHidingQuietlyIn =>
      'The cat is hiding quietly in the bush';

  @override
  String get nightNoCatNextToThis => 'No cat next to this bush';

  @override
  String get nightReedBellBushJustShook => 'Reed bell: a bush just shook hard';

  @override
  String get nightCatJustCreptIntoBush =>
      'A cat just crept into a bush with fish';

  @override
  String get nightPutFishOnMiddleRoof => 'PUT FISH ON THE MIDDLE ROOF';

  @override
  String nightBridgeFixing(Object seconds) {
    return 'FIXING ${seconds}s';
  }

  @override
  String nightNoise(Object noise) {
    return 'NOISE $noise/100';
  }

  @override
  String nightQuietRescueNow(Object seconds) {
    return 'QUIET ${seconds}s · RESCUE CATS NOW';
  }

  @override
  String get nightShhCatsAreSpooked => 'SHH! THE CATS ARE SPOOKED';

  @override
  String get nightSignalledCartWillGoQuietly =>
      'SIGNALLED · THE CART WILL GO QUIETLY';

  @override
  String get nightCartComingTapSignTo => 'CART COMING · TAP THE SIGN TO SIGNAL';

  @override
  String nightCageLabel(Object cage, Object lane) {
    return 'CAGE $cage$lane';
  }

  @override
  String get nightLockNow => 'LOCK NOW';

  @override
  String get nightWaiting => 'WAITING';

  @override
  String get nightAddBait => 'ADD BAIT';

  @override
  String get nightCatComing => 'CAT COMING';

  @override
  String get nightCatSniffing => 'CAT SNIFFING';

  @override
  String get nightEntering => 'ENTERING';

  @override
  String get nightEating => 'EATING';

  @override
  String get nightLocked => 'LOCKED';

  @override
  String get nightCatLeaving => 'CAT LEAVING';

  @override
  String nightCageWait(Object seconds) {
    return 'WAIT ${seconds}s';
  }

  @override
  String nightPickCardNightCleared(Object night) {
    return 'PICK A CARD · NIGHT $night CLEARED';
  }

  @override
  String nightWallet(Object lastSilverReward, Object silver) {
    return '+$lastSilverReward · Wallet $silver';
  }

  @override
  String nightNextNight(Object map) {
    return 'Next night: $map';
  }

  @override
  String get nightVisitShopAfterPicking => 'Visit the shop after picking';

  @override
  String get nightEveryCardIsFullyUpgraded => 'Every card is fully upgraded.';

  @override
  String get nightPick1CardHoldCard => 'Pick 1 card · Hold a card for details';

  @override
  String get nightPreviewCardsPickingOpensIn =>
      'Preview the cards · Picking opens in 2 seconds';

  @override
  String nightDeckHoldToView(Object count) {
    return 'Deck: $count · Hold to view';
  }

  @override
  String nightTradeOff(Object cost) {
    return 'Trade-off: $cost';
  }

  @override
  String nightPickNowMoonlight(Object mapCardBonus) {
    return 'Pick now: +$mapCardBonus Moonlight';
  }

  @override
  String get nightDeal => 'DEAL';

  @override
  String get nightMapCard => 'MAP CARD';

  @override
  String get nightGeneral => 'GENERAL';

  @override
  String nightPairingWith(Object title) {
    return 'Pairing with $title';
  }

  @override
  String nightPairsWith(Object title) {
    return 'Pairs with $title';
  }

  @override
  String get nightHasComboHoldToView => 'Has a combo · Hold to view';

  @override
  String nightPicked(Object count, Object limit) {
    return 'Picked $count/$limit';
  }

  @override
  String get nightBossNight => 'BOSS NIGHT';

  @override
  String get nightMission => 'MISSION';

  @override
  String nightRescueCats(Object quota) {
    return 'Rescue $quota cats';
  }

  @override
  String get nightConditions => 'CONDITIONS';

  @override
  String get nightNormalNight => 'Normal night';

  @override
  String get nightHowToPlay => 'HOW TO PLAY';

  @override
  String get nightLightUp => 'Light up';

  @override
  String get nightTapLanternToMakeLit => 'Tap a lantern to make a lit zone';

  @override
  String get nightLureCats => 'Lure cats';

  @override
  String get nightFeedOrPlayWithCats => 'Feed or play with cats';

  @override
  String get nightCarryToBed => 'Carry to bed';

  @override
  String get nightDragCatsToRightBed => 'Drag cats to the right bed';

  @override
  String get nightSignalCarts => 'Signal carts';

  @override
  String get nightTapSignWhenCartIs => 'Tap the sign when a cart is coming';

  @override
  String get nightStayQuiet => 'Stay quiet';

  @override
  String get nightGuideQuietInfo => 'Don\'t let the noise fill up';

  @override
  String get nightPlaceFish => 'Place fish';

  @override
  String get nightOnlyOnMiddleRoof => 'Only on the middle roof';

  @override
  String get nightLowerBridges => 'Lower bridges';

  @override
  String get nightOpenWayForCatsTo => 'Open the way for cats to cross';

  @override
  String get nightBait => 'Bait';

  @override
  String get nightDragFishIntoCage => 'Drag fish into a cage';

  @override
  String get nightWaitForGreen => 'Wait for green';

  @override
  String get nightCatIsFullyInside => 'The cat is fully inside';

  @override
  String get nightLock => 'Lock';

  @override
  String get nightTapWhenCageIsGreen => 'Tap when the cage is green';

  @override
  String get nightAim => 'Aim';

  @override
  String get nightHoldToMoveClaw => 'Hold ◀ ▶ to move the claw';

  @override
  String get nightDropClaw => 'Drop the claw';

  @override
  String get nightDropOnMiddleOfCat =>
      'Drop on the middle of the cat for a sure grab';

  @override
  String get nightToChute => 'To the chute';

  @override
  String get nightCatDroppedInChuteIs =>
      'A cat dropped in the chute is rescued';

  @override
  String get nightReadSigns => 'Read signs';

  @override
  String get nightSignColourIsCatS => 'The sign colour is the cat\'s car';

  @override
  String get nightLineUp => 'Line up';

  @override
  String get nightTapCatThenTapLine => 'Tap a cat, then tap a line';

  @override
  String get nightBoard => 'Board';

  @override
  String get nightCatsBoardWhenTrainStops => 'Cats board when the train stops';

  @override
  String get nightSwitchGates => 'Switch gates';

  @override
  String get nightTapToChangeWaterS => 'Tap to change the water\'s direction';

  @override
  String get nightMatchColours => 'Match colours';

  @override
  String get nightRaftFlagMatchesDockColour =>
      'Raft flag matches the dock colour';

  @override
  String get nightRightDock => 'Right dock';

  @override
  String get nightWrongColourTurnsBack => 'Wrong colour turns back';

  @override
  String get nightFollowTracks => 'Follow tracks';

  @override
  String get nightLookAtNewestReedTracks => 'Look at the newest reed tracks';

  @override
  String get nightTapBehindCats => 'Tap behind cats';

  @override
  String get nightNoisePushesCatsAlong => 'The noise pushes cats along';

  @override
  String get nightToBasket => 'To the basket';

  @override
  String get nightCatReachingExitIsRescued =>
      'A cat reaching the exit is rescued';

  @override
  String get nightRelics => 'RELICS';

  @override
  String get nightBuyAtShopAfterEven => 'Buy at the shop after even nights';

  @override
  String get nightTapSlotToSeeIts => 'Tap a slot to see its effect on this map';

  @override
  String get nightMoonlightRelics => 'MOONLIGHT RELICS';

  @override
  String nightContinueNight(Object night) {
    return 'CONTINUE · NIGHT $night';
  }

  @override
  String get nightBuyRelicYouOwnTo =>
      'Buy a relic you own to level it up · Tap a bag slot to view or sell';

  @override
  String nightRefreshCounterMoonlight(Object price) {
    return 'Refresh the counter · $price Moonlight';
  }

  @override
  String get nightBag => 'BAG';

  @override
  String nightRelicTier(Object title, Object tier) {
    return '$title · Level $tier/3';
  }

  @override
  String nightUnlock1MoreBagSlot(Object slotPrice) {
    return 'Unlock 1 more bag slot · $slotPrice Moonlight';
  }

  @override
  String nightEachLevelAdds(Object levelPerk) {
    return 'Each level adds: $levelPerk';
  }

  @override
  String nightRelicSell(Object price) {
    return 'SELL +$price';
  }

  @override
  String nightRelicNextTier(Object tier, Object levelPerk) {
    return 'Level $tier: $levelPerk';
  }

  @override
  String get nightBought => 'BOUGHT';

  @override
  String get nightBagFull => 'BAG FULL';

  @override
  String nightRelicBuyTier(Object tier, Object price) {
    return 'LEVEL $tier · $price';
  }

  @override
  String get nightSurviveAsManyNightsAs => 'Survive as many nights as you can';

  @override
  String get nightRescueEnoughCatsBeforeDawn =>
      'Rescue enough cats before dawn, then pick 1 card. Each rescue gives +1 Moonlight, plus a bonus per night. Pick up to 2 helpers. Visit the relic shop every 2 nights.';

  @override
  String get nightPickAtLeast1Cat => 'PICK AT LEAST 1 CAT';

  @override
  String nightStartWithHelpers(Object helpers) {
    return 'START · $helpers';
  }

  @override
  String get nightBuyAtCampShop => 'Buy at the camp shop';

  @override
  String nightHelperCooldown(Object seconds) {
    return 'Cooldown ${seconds}s';
  }

  @override
  String get nightMapBackyard => 'Moonlit backyard';

  @override
  String get nightMapBackyardRule =>
      'Tap lanterns to light them; cats in the light don\'t pull tricks';

  @override
  String get nightMapBackyardMission => 'Carry each cat to the right bed';

  @override
  String get nightMapBackyardControl => 'First lantern lit';

  @override
  String get nightMapBackyardLight => 'lantern';

  @override
  String get nightMapMarketAlley => 'Night market alley';

  @override
  String get nightMapMarketAlleyRule =>
      'Keep noise under 100; tap the sign to signal carts to go quietly';

  @override
  String get nightMapMarketAlleyControl => 'First cart signal';

  @override
  String get nightMapMarketAlleyLight => 'sign';

  @override
  String get nightMapRooftops => 'Rooftops';

  @override
  String get nightMapRooftopsRule =>
      'Put fish on the middle roof; lower bridges so cats from the side roofs can come eat';

  @override
  String get nightMapRooftopsControl => 'First bridge lowered';

  @override
  String get nightMapRooftopsLight => 'plank bridge';

  @override
  String get nightMapWarehouse => 'Warehouse';

  @override
  String get nightMapWarehouseRule =>
      'Bait the cages; wait for the green signal, then lock the door';

  @override
  String get nightMapWarehouseMission =>
      'Lock the cage when the cat is fully inside';

  @override
  String get nightMapWarehouseControl => 'First bait in each slot';

  @override
  String get nightMapWarehouseLight => 'cage';

  @override
  String get nightMapReedGarden => 'Reed garden';

  @override
  String get nightMapReedGardenRule =>
      'Tap bushes next to cats to herd them to the exit basket';

  @override
  String get nightMapReedGardenMission => 'Herd cats into the basket';

  @override
  String get nightMapReedGardenControl => 'First bush tapped';

  @override
  String get nightMapReedGardenLight => 'basket';

  @override
  String get nightMapHarbor => 'Harbour';

  @override
  String get nightMapHarborRule =>
      'Switch the water gates so rafts carrying cats float to their docks';

  @override
  String get nightMapHarborMission => 'Bring rafts to the matching dock';

  @override
  String get nightMapHarborControl => 'First gate switched';

  @override
  String get nightMapHarborLight => 'dock';

  @override
  String get nightMapStation => 'Night station';

  @override
  String get nightMapStationRule =>
      'Move cats to the right car line before the train stops';

  @override
  String get nightMapStationMission => 'Put cats on the right train car';

  @override
  String get nightMapStationControl => 'First line-up';

  @override
  String get nightMapStationLight => 'car door';

  @override
  String get nightMapClawMachine => 'Claw machine';

  @override
  String get nightMapClawMachineRule =>
      'Hold left/right to aim, press DROP to grab a cat into the chute';

  @override
  String get nightMapClawMachineMission =>
      'Grab cats and drop them in the chute';

  @override
  String get nightMapClawMachineControl => 'First claw drop';

  @override
  String get nightMapClawMachineLight => 'chute';

  @override
  String get nightCardScentedFish => 'Fragrant fish';

  @override
  String get nightCardScentedFishPerk => 'Cats run to fish 35% faster';

  @override
  String get nightCardWarmHug => 'Warm hug';

  @override
  String get nightCardWarmHugPerk => 'Carry cats 35% longer';

  @override
  String get nightCardPatience => 'Patient cats';

  @override
  String get nightCardPatiencePerk =>
      'Full cats wait to be picked up 35% longer';

  @override
  String get nightCardLazyLunch => 'Hearty lunch';

  @override
  String get nightCardLazyLunchPerk => 'Cats walk 12% slower';

  @override
  String get nightCardWideBeds => 'Wide beds';

  @override
  String get nightCardWideBedsPerk =>
      'Beds are 25% bigger, easier to drop into';

  @override
  String get nightCardFishBasketPerk => 'Limited-fish nights get 4 extra fish';

  @override
  String get nightCardNailedBeds => 'Nailed beds';

  @override
  String get nightCardNailedBedsPerk => 'Beds never move';

  @override
  String get nightCardLongNight => 'Long night';

  @override
  String get nightCardLongNightPerk => '+10 seconds every night';

  @override
  String get nightCardEagerHelpers => 'Eager helpers';

  @override
  String get nightCardEagerHelpersPerk => 'Helper skills recharge 25% faster';

  @override
  String get nightCardHotCoins => 'Moon pact';

  @override
  String get nightCardHotCoinsPerk => '+40% Moonlight per night';

  @override
  String get nightCardHotCoinsCost =>
      'Cats 15% faster; maps without carrying: nights 10% shorter';

  @override
  String get nightCardNightWind => 'Night wind';

  @override
  String get nightCardNightWindPerk => '+25% Moonlight per night';

  @override
  String get nightCardNightWindCost => 'Lanterns burn twice as fast';

  @override
  String get nightCardCrowd => 'Full house';

  @override
  String get nightCardCrowdCost => '1 extra cat in the yard';

  @override
  String get nightCardHiddenFish => 'Hidden fish';

  @override
  String get nightCardHiddenFishCost =>
      '8 fish per night; Warehouse: goal + 2 fish';

  @override
  String get nightCardLongWick => 'Long wick';

  @override
  String get nightCardLongWickPerk => 'Lanterns burn 50% longer';

  @override
  String get nightCardExtraLantern => 'Extra lantern';

  @override
  String get nightCardExtraLanternPerk => '1 extra lantern post in the yard';

  @override
  String get nightCardBrightLantern => 'Bright lantern';

  @override
  String get nightCardBrightLanternPerk => 'Lantern light reaches 25% wider';

  @override
  String get nightCardFullMoon => 'Full moon';

  @override
  String get nightCardFullMoonPerk => 'Clouds no longer cover the moon';

  @override
  String get nightCardQuietSteps => 'Soft paws';

  @override
  String get nightCardQuietStepsPerk => 'Mistakes make 50% less noise';

  @override
  String get nightCardSoftWheels => 'Cloth wheels';

  @override
  String get nightCardSoftWheelsPerk => 'Carts make 30% less noise';

  @override
  String get nightCardBackupPower => 'Early sign';

  @override
  String get nightCardBackupPowerPerk => 'Cart signs appear 1.5s/level earlier';

  @override
  String get nightCardQuietCorner => 'Quiet corner';

  @override
  String get nightCardQuietCornerPerk => 'Noise drops 1 extra point per second';

  @override
  String get nightCardBusyMarket => 'Busy market';

  @override
  String get nightCardBusyMarketCost => 'Carts arrive 25% faster';

  @override
  String get nightCardSturdyPlanks => 'Sturdy planks';

  @override
  String get nightCardSturdyPlanksPerk =>
      'Plank bridges stay open 8 seconds longer';

  @override
  String get nightCardQuickCarpenter => 'Quick carpenter';

  @override
  String get nightCardQuickCarpenterPerk => 'Plank bridges recharge 50% faster';

  @override
  String get nightCardWidePlanks => 'Wide planks';

  @override
  String get nightCardWidePlanksPerk => 'Bridge walkways are 50% wider';

  @override
  String get nightCardRailLights => 'Railing lights';

  @override
  String get nightCardRailLightsPerk => 'Wider light around bridges';

  @override
  String get nightCardStormyRoof => 'Roof wind';

  @override
  String get nightCardStormyRoofCost =>
      'Plank bridges stay open only half as long';

  @override
  String get nightCardLanternRelay => 'Lantern relay';

  @override
  String get nightCardLanternRelayPerk =>
      'Lighting a lantern: extend the nearest lantern by 2s/level';

  @override
  String get nightCardMoonEcho => 'Lingering moon spot';

  @override
  String get nightCardMoonEchoPerk =>
      'Moonlight leaves a 3s light spot; +2s/level';

  @override
  String get nightCardRestingLight => 'Resting corner';

  @override
  String get nightCardRestingLightPerk =>
      'In the light, wait/carry bars slow by 33%/50% more';

  @override
  String get nightCardFewerLanterns => 'Fewer lanterns';

  @override
  String get nightCardFewerLanternsCost => '1 fewer lantern in the backyard';

  @override
  String get nightCardCartFish => 'Fish crate on the cart';

  @override
  String get nightCardCartFishPerk =>
      'Each finished cart trip drops 1 free fish';

  @override
  String get nightCardGentleCart => 'Gentle cart';

  @override
  String get nightCardGentleCartPerk =>
      'Carts move slower and make 50% less noise';

  @override
  String get nightCardAfterHours => 'After hours';

  @override
  String get nightCardAfterHoursPerk =>
      'Quiet time after carts lasts 2s/level longer';

  @override
  String get nightCardClosingBell => 'Closing bell';

  @override
  String get nightCardClosingBellPerk => 'Rescue during quiet: −8 noise/level';

  @override
  String get nightCardPairedBridges => 'Paired bridges';

  @override
  String get nightCardPairedBridgesPerk =>
      'Opening a bridge: the opposite one in the row opens for 6s';

  @override
  String get nightCardLastStep => 'Last step';

  @override
  String get nightCardLastStepPerk =>
      'Bridges stay open while a cat is crossing';

  @override
  String get nightCardSharedFish => 'Shared fish platter';

  @override
  String get nightCardSharedFishPerk =>
      'Fish on the middle roof feeds 2 cats in turn';

  @override
  String get nightCardAutoBridge => 'Auto bridge';

  @override
  String get nightCardAutoBridgePerk =>
      'Each bridge reopens once by itself after recharging';

  @override
  String get nightCardRelayRescue => 'Relay';

  @override
  String get nightCardRelayRescuePerk =>
      'Rescuing a cat: helpers recharge 2s/level faster';

  @override
  String get nightCardFishReserve => 'Fish reserve';

  @override
  String get nightCardFishReservePerk =>
      'Fish unclaimed after 12s: refund the fish';

  @override
  String get nightCardRescueRhythm => 'Rescue rhythm';

  @override
  String get nightCardRescueRhythmPerk =>
      'Chain rescues within 8s: +1 Moonlight/level; max 6 per night';

  @override
  String get nightCardPreparedBait => 'Well prepared';

  @override
  String get nightCardPreparedBaitPerk =>
      'Each night starts with 1 free fish in the yard';

  @override
  String get nightCardNurturingMeal => 'Spreading care';

  @override
  String get nightCardNurturingMealPerk =>
      'Each meal: nearby cats wait to be picked up 2s/level longer';

  @override
  String get nightCardQuietDoors => 'Quiet doors';

  @override
  String get nightCardQuietDoorsPerk =>
      'Missed lock: panic area 50%/level smaller';

  @override
  String get nightCardTwinCages => 'Twin cages';

  @override
  String get nightCardTwinCagesPerk =>
      'Each cage has 2 slots, locked separately';

  @override
  String get nightCardDeepBait => 'Deep bait';

  @override
  String get nightCardDeepBaitPerk =>
      'Cats enter 25% slower and linger 0.6s/level longer';

  @override
  String get nightCardLinkedDoors => 'Shared trigger';

  @override
  String get nightCardLinkedDoorsPerk =>
      'Also locks the same-row slot of the next cage if a cat is inside';

  @override
  String get nightCardDewTracks => 'Dewy tracks';

  @override
  String get nightCardDewTracksPerk =>
      'Tracks of cats switching bushes last 2s/level longer';

  @override
  String get nightCardStillReeds => 'Still reeds';

  @override
  String get nightCardStillReedsPerk => 'Cats switch bushes 30%/level slower';

  @override
  String get nightCardSoftParting => 'Soft parting';

  @override
  String get nightCardSoftPartingPerk =>
      'Tapping a bush with a cat: the cat stays hidden calmly';

  @override
  String get nightCardReedBell => 'Reed bell';

  @override
  String get nightCardReedBellPerk => 'Every 8s, a bush with a cat shakes hard';

  @override
  String get nightCardSturdyRaft => 'Sturdy raft';

  @override
  String get nightCardSturdyRaftPerk =>
      'Hitting rocks only stops the raft for 1.5s';

  @override
  String get nightCardSlowCurrent => 'Slow current';

  @override
  String get nightCardSlowCurrentPerk => 'Rafts drift 20%/level slower';

  @override
  String get nightCardExtraDock => 'Shared dock';

  @override
  String get nightCardExtraDockPerk => 'One dock accepts every breed';

  @override
  String get nightCardDockRope => 'Dock rope';

  @override
  String get nightCardDockRopePerk =>
      'Rafts next to their matching dock get pulled in';

  @override
  String get nightCardEarlyWhistle => 'Early whistle';

  @override
  String get nightCardEarlyWhistlePerk => 'Trains arrive 3s/level later';

  @override
  String get nightCardLongStop => 'Long stop';

  @override
  String get nightCardLongStopPerk =>
      'Trains stay at the platform 1.5s/level longer';

  @override
  String get nightCardSharedCar => 'Shared car';

  @override
  String get nightCardSharedCarPerk => 'The middle car accepts every breed';

  @override
  String get nightCardPorter => 'Station porter';

  @override
  String get nightCardPorterPerk => 'Cats walk to their line 50% faster';

  @override
  String get nightCardStrongClaw => 'Sure claw';

  @override
  String get nightCardStrongClawPerk => 'Sure-grab zone 20%/level wider';

  @override
  String get nightCardWideClaw => 'Wide claw';

  @override
  String get nightCardWideClawPerk => 'Grab range 25%/level wider';

  @override
  String get nightCardFastClaw => 'Fast claw';

  @override
  String get nightCardFastClawPerk => 'The claw moves and drops 35% faster';

  @override
  String get nightCardDoubleGrab => 'Double grab';

  @override
  String get nightCardDoubleGrabPerk =>
      'Two cats within range are both grabbed';

  @override
  String get nightVariantYardNormal => 'Familiar yard';

  @override
  String get nightVariantYardNormalInfo =>
      'Lanterns and moonlight on their usual rhythm.';

  @override
  String get nightVariantYardSpread => 'Scattered lanterns';

  @override
  String get nightVariantYardSpreadInfo =>
      'Lanterns split to both sides and the far end; moonlight starts from the left.';

  @override
  String get nightVariantYardSweep => 'Sweeping moon';

  @override
  String get nightVariantYardSweepInfo =>
      'Lanterns in a diagonal; the moonbeam is narrower and sweeps 1.5× faster.';

  @override
  String get nightVariantMarketNormal => 'Normal market';

  @override
  String get nightVariantMarketNormalInfo =>
      'Carts pass evenly, with quiet time after each trip.';

  @override
  String get nightVariantMarketRush => 'Rush hour';

  @override
  String get nightVariantMarketRushInfo =>
      'Carts pass in alternating short and long gaps, each one announced.';

  @override
  String get nightVariantMarketConvoy => 'Cart bursts';

  @override
  String get nightVariantMarketConvoyInfo =>
      'Two trips close together, then a long break; carts switch direction after each trip.';

  @override
  String get nightVariantRoofNormal => 'Straight bridges';

  @override
  String get nightVariantRoofNormalInfo =>
      'Two rows of bridges link the three roofs straight across.';

  @override
  String get nightVariantRoofStaggered => 'Staggered bridges';

  @override
  String get nightVariantRoofStaggeredInfo =>
      'Bridges on each side are offset; cats must cross diagonally over the middle roof.';

  @override
  String get nightVariantRoofRepair => 'Bridge repairs';

  @override
  String get nightVariantRoofRepairInfo =>
      'One bridge needs 10 seconds of repairs at the start; the other on that side still works.';

  @override
  String get nightVariantWarehouseNormal => 'Three cages';

  @override
  String get nightVariantWarehouseNormalInfo =>
      'Three cages across the yard; lock the door when the cat is fully inside.';

  @override
  String get nightVariantWarehouseStaggered => 'Staggered cages';

  @override
  String get nightVariantWarehouseStaggeredInfo =>
      'Cages alternate front and back; choose where to bait to split cats between cages.';

  @override
  String get nightVariantWarehouseService => 'Cage maintenance';

  @override
  String get nightVariantWarehouseServiceInfo =>
      'One cage needs 8 seconds to get ready; the other two work right away.';

  @override
  String get nightVariantReedNormal => 'Calm reeds';

  @override
  String get nightVariantReedNormalInfo =>
      'Twelve reed bushes; cats switch evenly and leave a rustle trail.';

  @override
  String get nightVariantReedWindy => 'Reed wind';

  @override
  String get nightVariantReedWindyInfo =>
      'Wind makes cats switch bushes faster; follow the newest tracks.';

  @override
  String get nightVariantReedMist => 'Reed mist';

  @override
  String get nightVariantReedMistInfo =>
      'Tracks fade fast, but fish lures cats from two bushes away.';

  @override
  String get nightVariantHarborNormal => 'Middle dock';

  @override
  String get nightVariantHarborNormalInfo =>
      'One dock in the middle lane; switch gates to bring rafts there.';

  @override
  String get nightVariantHarborTwin => 'Two docks';

  @override
  String get nightVariantHarborTwinInfo =>
      'Docks in the top and bottom lanes; the middle lane drifts to the edge.';

  @override
  String get nightVariantHarborRocks => 'Hidden rocks';

  @override
  String get nightVariantHarborRocksInfo =>
      'Rocks block the middle of the river; go around through a side lane and back.';

  @override
  String get nightVariantStationNormal => 'Small station';

  @override
  String get nightVariantStationNormalInfo =>
      'Three-car trains; the board shows the next train\'s car signs early.';

  @override
  String get nightVariantStationLong => 'Long train';

  @override
  String get nightVariantStationLongInfo =>
      'Four-car trains, with an extra line to sort cats.';

  @override
  String get nightVariantStationLate => 'Sign swap';

  @override
  String get nightVariantStationLateInfo =>
      'Car signs only show while the train is pulling in.';

  @override
  String get nightVariantClawNormal => 'Standard machine';

  @override
  String get nightVariantClawNormalInfo =>
      'One chute on the left, the claw drops straight.';

  @override
  String get nightVariantClawTwin => 'Twin chutes';

  @override
  String get nightVariantClawTwinInfo =>
      'Chutes on both sides; the claw returns to the nearest one.';

  @override
  String get nightVariantClawSwing => 'Swinging claw';

  @override
  String get nightVariantClawSwingInfo =>
      'The claw sways as it drops; time it for when it swings to the centre.';

  @override
  String get nightArrivalSteady => 'Steady';

  @override
  String get nightArrivalSteadyInfo =>
      'Cats arrive one by one, 3 seconds apart; clearing the yard calls the next wave early.';

  @override
  String get nightArrivalWaves => 'Waves';

  @override
  String get nightArrivalWavesInfo =>
      'Each wave brings up to 3 cats, 9 seconds apart; the yard may hold 1 extra cat.';

  @override
  String get nightArrivalSurge => 'Surge';

  @override
  String get nightArrivalSurgeInfo =>
      'One cat first, then a crowd; small and big waves alternate.';

  @override
  String get nightHelperOrange => 'Hold time';

  @override
  String get nightHelperOrangeSummary =>
      'Cats, rafts and wait timers freeze; trains hold their doors for 6 seconds';

  @override
  String get nightHelperOrangeEffect =>
      'Wait and carry timers freeze for 6 seconds';

  @override
  String get nightHelperBlack => 'Calm';

  @override
  String get nightHelperBlackSummary =>
      'Cats don\'t panic and misses aren\'t punished for 8 seconds';

  @override
  String get nightHelperBlackEffect =>
      'Cats don\'t get startled or pull tricks for 8 seconds';

  @override
  String get nightHelperScottish => 'Slow down';

  @override
  String get nightHelperScottishSummary =>
      'Half speed for 10 seconds; claw machine: wider grab';

  @override
  String get nightHelperScottishEffect =>
      'Frozen yard: cats move at half speed for 10 seconds';

  @override
  String get nightHelperCalico => 'Sure thing';

  @override
  String get nightHelperCalicoSummary =>
      'Easier rescues for 10 seconds: any bed, dock or car accepts';

  @override
  String get nightHelperCalicoEffect =>
      'Any bed you drop into bounces to the right bed for 10 seconds';

  @override
  String get nightHelperHimalaya => 'Call cats';

  @override
  String get nightHelperHimalayaSummary =>
      'Instantly makes 2 cats easier to rescue';

  @override
  String get nightHelperHimalayaEffect =>
      '2 cats in the yard get full at once, ready to carry';

  @override
  String get nightRelicEmbers => 'Embers';

  @override
  String get nightRelicEmbersInfo =>
      'Extends the map\'s advantage: lanterns, bridges, cages, tracks, rafts, trains.';

  @override
  String get nightCombo2sAfterglowPerLevel => '+2s afterglow per level';

  @override
  String get nightCombo1sQuietAfterCarts => '+1s quiet after carts per level';

  @override
  String get nightComboExtendsLanternsBeforeSwitching =>
      'Extends lanterns before switching to afterglow';

  @override
  String get nightComboKeepsBridgesOpenUntil =>
      'Keeps bridges open until everyone crosses, then afterglow';

  @override
  String get nightRelicBellInfo =>
      'First use of each control point: helps 1 nearby cat.';

  @override
  String get nightCombo1CatHearsBell => '+1 cat hears the bell';

  @override
  String get nightCombo1CatHearsBellMax3 =>
      '+1 cat hears the bell per level (max 3)';

  @override
  String get nightCombo25BellRangePer => '+25% bell range per level';

  @override
  String get nightCombo50BellRange => '+50% bell range';

  @override
  String get nightComboBothBridgesOpenedFor =>
      'Both bridges opened for the first time ring the bell';

  @override
  String get nightComboAutoReopenRingsBell =>
      'The auto-reopen rings the bell again';

  @override
  String get nightRelicMoonPouch => 'Moon pouch';

  @override
  String get nightRelicMoonPouchInfo =>
      'First lantern/bridge or cage bait: helpers recharge 2s. Clouds come: recharge 3s (every 10s).';

  @override
  String get nightComboLanternBridgeBeatsRecharge =>
      'Lantern/bridge beats recharge 2s more';

  @override
  String get nightComboEachBeatRecharges1s =>
      'Each beat recharges 1s more per level';

  @override
  String get nightComboExtraHelperRechargeOn =>
      'Extra helper recharge on every rescue';

  @override
  String get nightComboBridgeAutoReopenAlso =>
      'The bridge auto-reopen also recharges';

  @override
  String get nightRelicFeastCharm => 'Chain charm';

  @override
  String get nightRelicFeastCharmInfo =>
      'Rescue in the light: a nearby cat moves 1 step. Chain within 8s: affects 2 cats.';

  @override
  String get nightCombo2sChainWindowPer => '+2s chain window per level';

  @override
  String get nightCombo35SpreadRangePer => '+35% spread range per level';

  @override
  String get nightComboChainsOf3Affects => 'Chains of 3+: affects 1 more cat';

  @override
  String get nightComboChainRescuesTogetherTo =>
      'Chain rescues together to earn Moonlight';

  @override
  String get nightComboCharmDrivenMealsAlso =>
      'Charm-driven meals also extend nearby cats\' wait';

  @override
  String get nightRelicPrism => 'Prism';

  @override
  String get nightRelicPrismInfo =>
      'Where moon meets lantern/cage: holds wait/carry bars or the cage lock. Rescue there: +3 Moonlight.';

  @override
  String get nightCombo2MoonlightPerRescue =>
      '+2 Moonlight per rescue at light crossings';

  @override
  String get nightCombo1MoonlightPerLevel =>
      '+1 Moonlight per level at light crossings';

  @override
  String get nightComboMoonSpotsCrossingLanterns =>
      'Moon spots crossing lanterns also trigger Prism';

  @override
  String get commonNotYet => 'not yet';

  @override
  String get commonProgressLoadedFromYourAccount =>
      'Progress loaded from your account.';

  @override
  String get commonProgressSavedToYourAccount =>
      'Progress saved to your account.';

  @override
  String get commonProgressIsInSync => 'Progress is in sync.';

  @override
  String get commonComingSoonOnIphone => 'Coming soon on iPhone';

  @override
  String get commonAccountComingLater => 'Accounts arrive in a later update.';

  @override
  String get commonSigningIn => 'Signing in…';

  @override
  String get commonSignInWithGoogle => 'Sign in with Google';

  @override
  String get commonSyncing => 'Syncing…';

  @override
  String commonAutoSaved(Object time) {
    return 'Auto-saved · last $time';
  }

  @override
  String get commonSaveConflict =>
      'This device and your account have different progress. Keep which one?';

  @override
  String get commonThisDevice => 'This device';

  @override
  String commonAccountWithTime(Object time) {
    return 'Account ($time)';
  }

  @override
  String get commonSignOut => 'Sign out';

  @override
  String get commonChangeAvatar => 'Change avatar';

  @override
  String get commonProgress => 'PROGRESS';

  @override
  String get commonNightShiftIsLocked => 'NIGHT SHIFT IS LOCKED';

  @override
  String get commonNightShiftUnlockHint =>
      'Finish chapter 5 · Dark Corner to unlock.';

  @override
  String get commonLater => 'Later';

  @override
  String get commonGoToLevels => 'Go to levels';

  @override
  String get commonFishing => 'FISHING';

  @override
  String get commonCatAdventure => 'CAT ADVENTURE';

  @override
  String get commonLeadHerd => 'LEAD THE HERD';

  @override
  String get commonCatCamp => 'CAT CAMP';

  @override
  String get commonChapter5 => 'CHAPTER 5';

  @override
  String get commonChooseAvatar => 'CHOOSE AVATAR';

  @override
  String get commonSettings => 'Settings';

  @override
  String get commonSound => 'Sound';

  @override
  String get commonAccount => 'Account';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonSettingsTitle => 'SETTINGS';

  @override
  String get commonCloseSettings => 'Close settings';

  @override
  String get commonMusic => 'Music';

  @override
  String get commonEffects => 'Effects';

  @override
  String get commonPlayMusic => 'Play music';

  @override
  String get commonVibration => 'Vibration';

  @override
  String commonPercentLabel(Object title, Object percent) {
    return '$title $percent percent';
  }

  @override
  String get commonChooseGameLanguage => 'Choose the game language.';

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonYourName => 'YOUR NAME';

  @override
  String get commonEnterName => 'Enter a name';

  @override
  String get commonSave => 'Save';

  @override
  String get commonBack => 'Back';

  @override
  String get commonMusicCredits =>
      'Music: Purr Box — Purrple Cat · CC BY 4.0\nhttps://purrplecat.itch.io/cat-nap\nhttps://creativecommons.org/licenses/by/4.0/';

  @override
  String get fishInCave => ' · In the cave';

  @override
  String nightWithinSeconds(Object seconds) {
    return 'within ${seconds}s';
  }

  @override
  String get nightTrainCar => 'CAR ';

  @override
  String get commonCoins => 'Coins';

  @override
  String get commonMoonlight => 'Moonlight';
}
