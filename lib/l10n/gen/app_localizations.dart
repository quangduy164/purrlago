import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi')
  ];

  /// adventure_buttons.dart
  ///
  /// In vi, this message translates to:
  /// **'Về Trang chủ'**
  String get commonBackToHome;

  /// adventure_skill_controls.dart
  ///
  /// In vi, this message translates to:
  /// **'Đến phân thân'**
  String get advGoToClone;

  /// adventure_victory_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CHIẾN THẮNG!'**
  String get advVictory;

  /// adventure_victory_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đã về nhà an toàn'**
  String get advCatMadeItHomeSafely;

  /// adventure_victory_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Thời gian'**
  String get commonTime;

  /// adventure_victory_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá thu thập'**
  String get advFishCollected;

  /// adventure_victory_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Xu nhận được'**
  String get advCoinsEarned;

  /// adventure_victory_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'+{amount} xu'**
  String commonPlusCoins(Object amount);

  /// adventure_victory_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chơi lại'**
  String get commonPlayAgain;

  /// adventure_victory_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Trang chủ'**
  String get commonHome;

  /// adventure_combo_help.dart
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn combo'**
  String get advComboGuide;

  /// adventure_combo_help.dart
  ///
  /// In vi, this message translates to:
  /// **'THẺ COMBO'**
  String get advComboCards;

  /// adventure_combo_help.dart
  ///
  /// In vi, this message translates to:
  /// **'Đóng hướng dẫn'**
  String get advCloseGuide;

  /// adventure_combo_help.dart
  ///
  /// In vi, this message translates to:
  /// **'Chọn mèo để xem combo · Trò chơi đang tạm dừng'**
  String get advComboHelpSubtitle;

  /// adventure_combo_help.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐANG CHƠI'**
  String get advPlaying;

  /// adventure_combo_help.dart
  ///
  /// In vi, this message translates to:
  /// **'BƯỚC {step}'**
  String advStep(Object step);

  /// adventure_combo_help.dart
  ///
  /// In vi, this message translates to:
  /// **'HIỆU ỨNG COMBO'**
  String get advComboEffect;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỌN MÈO'**
  String get advChooseCat;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'BÓNG TỐI'**
  String get advRoleShadow;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Dịch chuyển linh hoạt, đánh lạc hướng đối thủ.'**
  String get advRoleShadowInfo;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'BĂNG GIÁ'**
  String get advRoleFrost;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Đóng băng vật cản, mở lối qua suối.'**
  String get advRoleFrostInfo;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'PHÒNG THỦ'**
  String get advRoleDefense;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Đỡ đòn, đẩy lùi và phản công.'**
  String get advRoleDefenseInfo;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'HỖ TRỢ'**
  String get advRoleSupport;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Hồi phục, hút vật phẩm và gọi sấm sét.'**
  String get advRoleSupportInfo;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'HỎA LỰC'**
  String get advRoleFirepower;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Bứt tốc và dùng lửa phá chướng ngại.'**
  String get advRoleFirepowerInfo;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Không tải được mèo. Hãy thử lại.'**
  String get advLoadCatsFailed;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'BỘ KỸ NĂNG'**
  String get advSkillSet;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐANG TẢI'**
  String get advLoading;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'BẮT ĐẦU'**
  String get commonStart;

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'{skill} · Hồi chiêu {seconds} giây'**
  String advSkillCooldown(Object skill, Object seconds);

  /// adventure_cat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Chiêu chính · '**
  String get advMainSkillPrefix;

  /// adventure_boss_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'RỒNG LỬA XUẤT HIỆN!'**
  String get advFireDragonAppears;

  /// adventure_boss_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Đánh bại rồng để về nhà'**
  String get advDefeatDragonToGetHome;

  /// adventure_boss_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu checkpoint'**
  String get advCheckpointSaved;

  /// adventure_combat.dart
  ///
  /// In vi, this message translates to:
  /// **'ẢNH NỔ!'**
  String get advCloneBlast;

  /// adventure_combat.dart
  ///
  /// In vi, this message translates to:
  /// **'PHÚC LÀNH!'**
  String get advBlessing;

  /// adventure_combat.dart
  ///
  /// In vi, this message translates to:
  /// **'GẦM PHẢN CHẤN!'**
  String get advReflectRoar;

  /// adventure_combat.dart
  ///
  /// In vi, this message translates to:
  /// **'BÙNG CHÁY!'**
  String get advInferno;

  /// adventure_combat.dart
  ///
  /// In vi, this message translates to:
  /// **'PHÁ BĂNG!'**
  String get advIceBreak;

  /// adventure_combat.dart
  ///
  /// In vi, this message translates to:
  /// **'SÉT TINH ANH!'**
  String get advEliteLightning;

  /// adventure_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'RỒNG CUỒNG NỘ'**
  String get advEnragedDragon;

  /// adventure_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'RỒNG LỬA'**
  String get advFireDragon;

  /// adventure_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'MỆT! CÀO ĐI!'**
  String get advTiredScratchIt;

  /// adventure_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'GIAI ĐOẠN {phase}'**
  String advPhase(Object phase);

  /// Adventure skill name (HomeAttack.fireball)
  ///
  /// In vi, this message translates to:
  /// **'Cầu lửa'**
  String get advSkillFireball;

  /// Adventure skill name (HomeAttack.flameBreath)
  ///
  /// In vi, this message translates to:
  /// **'Phun lửa'**
  String get advSkillFlameBreath;

  /// Adventure skill name (HomeAttack.fireBomb)
  ///
  /// In vi, this message translates to:
  /// **'Bom lửa'**
  String get advSkillFireBomb;

  /// Adventure skill name (HomeAttack.shadowStep)
  ///
  /// In vi, this message translates to:
  /// **'Dịch chuyển bóng'**
  String get advSkillShadowStep;

  /// Adventure skill name (HomeAttack.decoy)
  ///
  /// In vi, this message translates to:
  /// **'Phân thân'**
  String get advSkillDecoy;

  /// Adventure skill name (HomeAttack.timeStop)
  ///
  /// In vi, this message translates to:
  /// **'Ngưng thời gian'**
  String get advSkillTimeStop;

  /// Adventure skill name (HomeAttack.iceShard)
  ///
  /// In vi, this message translates to:
  /// **'Mũi băng'**
  String get advSkillIceShard;

  /// Adventure skill name (HomeAttack.frostNova)
  ///
  /// In vi, this message translates to:
  /// **'Vùng băng giá'**
  String get advSkillFrostNova;

  /// Adventure skill name (HomeAttack.iceBridge)
  ///
  /// In vi, this message translates to:
  /// **'Cầu băng'**
  String get advSkillIceBridge;

  /// Adventure skill name (HomeAttack.roar)
  ///
  /// In vi, this message translates to:
  /// **'Tiếng gầm'**
  String get advSkillRoar;

  /// Adventure skill name (HomeAttack.stoneWall)
  ///
  /// In vi, this message translates to:
  /// **'Tường đá'**
  String get advSkillStoneWall;

  /// Adventure skill name (HomeAttack.reflect)
  ///
  /// In vi, this message translates to:
  /// **'Phản đòn'**
  String get advSkillReflect;

  /// Adventure skill name (HomeAttack.magnet)
  ///
  /// In vi, this message translates to:
  /// **'Móng nam châm'**
  String get advSkillMagnet;

  /// Adventure skill name (HomeAttack.catEye)
  ///
  /// In vi, this message translates to:
  /// **'Mắt mèo'**
  String get advSkillCatEye;

  /// Adventure skill name (HomeAttack.bolt)
  ///
  /// In vi, this message translates to:
  /// **'Sấm sét'**
  String get advSkillBolt;

  /// Adventure road stretch name (AdventureScenery.fence)
  ///
  /// In vi, this message translates to:
  /// **'Đường đất'**
  String get advRoadFence;

  /// Adventure road stretch name (AdventureScenery.garden)
  ///
  /// In vi, this message translates to:
  /// **'Vườn sau'**
  String get advRoadGarden;

  /// Adventure road stretch name (AdventureScenery.stream)
  ///
  /// In vi, this message translates to:
  /// **'Bờ suối'**
  String get advRoadStream;

  /// Adventure road stretch name (AdventureScenery.bamboo)
  ///
  /// In vi, this message translates to:
  /// **'Rừng tre'**
  String get advRoadBamboo;

  /// Adventure road stretch name (AdventureScenery.field)
  ///
  /// In vi, this message translates to:
  /// **'Cánh đồng'**
  String get advRoadField;

  /// Adventure road stretch name (AdventureScenery.bridge)
  ///
  /// In vi, this message translates to:
  /// **'Cầu gỗ'**
  String get advRoadBridge;

  /// Adventure road stretch name (AdventureScenery.village)
  ///
  /// In vi, this message translates to:
  /// **'Làng nhỏ'**
  String get advRoadVillage;

  /// Adventure road stretch name (AdventureScenery.lane)
  ///
  /// In vi, this message translates to:
  /// **'Ngõ về nhà'**
  String get advRoadLane;

  /// herd_farm_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'NẶNG'**
  String get herdHeavy;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Kéo joystick để di chuyển mèo có dấu vàng.'**
  String get herdDragJoystickToMoveCat;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Đến gần mèo để rủ vào đàn. Đi vòng qua đá nhé!'**
  String get herdGetCloseToCatsTo;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Dẫn cả đàn vào vòng sáng trước nhà.'**
  String get herdLeadWholeHerdIntoGlowing;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Đủ bạn rồi! Về nhà hoặc ghé cụm thưởng'**
  String get herdEnoughFriendsHeadHomeOr;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Đàn có {count}/{needed} bạn để mở nhà'**
  String herdHouseProgress(Object count, Object needed);

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhà chưa mở! Đón thêm {missing} bạn nữa'**
  String herdHouseLocked(Object missing);

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã dẫn {count} bạn về nhà! Bé Vàng +{bonus} điểm'**
  String herdBroughtHomeGolden(Object count, Object bonus);

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã dẫn {count} bạn về nhà!'**
  String herdBroughtFriendsHome(Object count);

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Hay Dỗi giận rồi! Đuổi theo đứng cạnh để dỗ'**
  String get herdSulkyIsUpsetChaseIt;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Mập vào đàn! Đi chậm, lên băng mỏng nặng bằng hai bé'**
  String get herdChubbyJoinedWalksSlowlyAnd;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Mập vào đàn! Đi chậm và mau nóng hơn'**
  String get herdChubbyJoinedWalksSlowlyAnd2;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Mập vào đàn! Cả đàn đi chậm lại một chút'**
  String get herdChubbyJoinedWholeHerdSlows;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Tò Mò vào đàn! Thấy dấu ! là bé sắp chạy theo bướm'**
  String get herdCuriousJoinedWhenYouSee;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Ngủ Say dậy rồi! Đi thôi'**
  String get herdSleepyWokeUp;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Vàng vào đàn! Đưa bé về nhà để được thêm {bonus} điểm'**
  String herdGoldenJoinedBringItHome(Object bonus);

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Nhát Gan vào đàn! Coi chừng tiếng còi tàu'**
  String get herdShyJoinedWatchOutFor;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Hay Dỗi vào đàn! Đừng bỏ rơi bé, bé giận lâu lắm'**
  String get herdSulkyJoined;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Nhát Gan hết sợ rồi, đi tiếp thôi!'**
  String get herdShyCalmed;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Tàu chạy rồi! {count} bé bị bỏ lại sân ga'**
  String herdTrainLeftCatsWereLeft(Object count);

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Ga cuối! Mời cả đàn xuống tàu'**
  String get herdLastStopEveryoneOffTrain;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Tuuu! Bé Nhát Gan sợ quá chạy đi trốn'**
  String get herdTootShyGotScaredAnd;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Mập kẹt ở cửa mèo! Đi cửa lớn với bé nhé'**
  String get herdChubbyIsStuckInCat;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Cổng đóng mất rồi! {count} bé bị nhốt lại'**
  String herdGateClosedCatsGotLocked(Object count);

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Mập ngồi đè bàn đạp, cổng chuồng gà mở rồi!'**
  String get herdChubbyIsSittingOnPlate;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Một bé ngồi giữ bàn đạp, cổng mở rồi! Nhớ quay lại đón bé'**
  String get herdCatIsHoldingPlateGate;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Hay Dỗi hết giận rồi!'**
  String get herdSulkyCalmed;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Quác quác! Ngỗng đuổi cả đàn chạy tán loạn'**
  String get herdHonkHonkGeeseScatteredWhole;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Robot hút bụi húc trúng! Đàn chạy tán loạn'**
  String get herdRobotVacuumBumpedYouHerd;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Cúc cu! Bé Ngủ Say giật mình tỉnh dậy'**
  String get herdCuckooSleepyWokeUpWith;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Ngủ Say đang ngáy... đứng cạnh để gọi bé dậy'**
  String get herdSleepyIsSnoringStandNext;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Tò Mò bị cuộn len, đĩa cá dụ mất rồi!'**
  String get herdCuriousGotLuredAwayBy;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Tò Mò chạy theo bướm rồi! Quay lại đón bé nhé'**
  String get herdCuriousRanAfterButterflyGo;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bão cát từ bên trái! Nấp sau đá hoặc lều'**
  String get herdSandstormFromLeftHideBehind;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bão cát từ bên phải! Nấp sau đá hoặc lều'**
  String get herdSandstormFromRightHideBehind;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Có bé nóng quá phải ngồi nghỉ! Quay lại đón khi bé hết mệt'**
  String get herdCatGotTooHotAnd;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Băng vỡ! {count} bé rơi xuống nước, đang run cầm cập'**
  String herdIceBrokeCatsFellIn(Object count);

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Bị bác bán hàng xua! Chờ bác quay đi hoặc đèn tắt nhé'**
  String get herdVendorShooedYouWaitUntil;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đầu đàn mệt rồi!'**
  String get herdLeaderIsTired;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Va chạm! Quay lại tìm các bạn'**
  String get herdCrashGoBackAndFind;

  /// herd_round.dart
  ///
  /// In vi, this message translates to:
  /// **'Đuôi đàn bị tản ra! Quay lại đón các bạn'**
  String get herdTailOfHerdScatteredGo;

  /// herd_station_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'GA TÂY'**
  String get herdWestStation;

  /// herd_station_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'GA ĐÔNG'**
  String get herdEastStation;

  /// herd_station_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'GA MÈO'**
  String get herdCatStation;

  /// herd_trait_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'Kẹt!'**
  String get herdStuck;

  /// herd_trait_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'Hứ!'**
  String get herdHmph;

  /// herd_grandma_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'Cúc cu!'**
  String get herdCuckoo;

  /// herd_traits.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Mập'**
  String get herdChubby;

  /// herd_traits.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Tò Mò'**
  String get herdCurious;

  /// herd_traits.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Ngủ Say'**
  String get herdSleepy;

  /// herd_traits.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Vàng'**
  String get herdGolden;

  /// herd_traits.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Nhát Gan'**
  String get herdShy;

  /// herd_traits.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Hay Dỗi'**
  String get herdSulky;

  /// herd_map_select.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỌN VÙNG KHÁM PHÁ'**
  String get herdChooseRegion;

  /// herd_map_select.dart
  ///
  /// In vi, this message translates to:
  /// **'TẬP CHƠI'**
  String get herdPractice;

  /// herd_map_select.dart
  ///
  /// In vi, this message translates to:
  /// **'{name}, đang khóa. Hãy qua vùng {region} trước'**
  String herdRegionLocked(Object name, Object region);

  /// herd_map_select.dart
  ///
  /// In vi, this message translates to:
  /// **'Chơi {name}'**
  String herdPlayRegion(Object name);

  /// herd_map_select.dart
  ///
  /// In vi, this message translates to:
  /// **'VÙNG {number}'**
  String herdRegion(Object number);

  /// herd_map_select.dart
  ///
  /// In vi, this message translates to:
  /// **'QUA VÙNG {region}'**
  String herdClearRegion(Object region);

  /// herd_map_select.dart
  ///
  /// In vi, this message translates to:
  /// **'CHƠI'**
  String get commonPlay;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'TẬP CHƠI HOÀN TẤT!'**
  String get herdPracticeComplete;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CẢ ĐÀN VỀ NHÀ!'**
  String get herdWholeHerdIsHome;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÃ VỀ NHÀ AN TOÀN!'**
  String get herdHomeSafe;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'THỬ LẠI NÀO!'**
  String get herdTryAgain;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã sẵn sàng dẫn đàn khám phá các vùng đất.'**
  String get herdTutorialDoneInfo;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã đưa {count} người bạn về nhà.'**
  String herdYouBroughtFriendsHome(Object count);

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo mệt rồi. Cùng thử một hành trình mới nhé!'**
  String get herdLostInfo;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Ở bản đồ chính, đón ít nhất {count} mèo để mở nhà.'**
  String herdOnMainMapsPickUp(Object count);

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đón ít nhất {count} mèo, tránh nguy hiểm rồi về nhà.'**
  String herdPickUpAtLeastCats(Object count);

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Không bỏ lại bạn nào — cả đàn đã về an toàn!'**
  String get herdNoOneLeftBehindWhole;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Lượt sau, thử đón đủ {count} mèo để tăng điểm nhé!'**
  String herdNextTimeTryToGather(Object count);

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'HOÀN THÀNH'**
  String get herdComplete;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CHƯA HOÀN THÀNH'**
  String get herdNotComplete;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã về nhà'**
  String get herdBroughtHome;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Điểm số'**
  String get herdScore;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Thưởng hoàn thành vùng: +{amount} xu'**
  String herdRegionClearBonusCoins(Object amount);

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Bản đồ'**
  String get herdMap;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỌN BẢN ĐỒ'**
  String get herdChooseMap;

  /// herd_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CHƠI LẠI'**
  String get commonPlayAgainCaps;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Đi nhờ tàu'**
  String get herdRideTrain;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Tàu dừng mở cửa 4 giây. Đi xuyên qua toa sang sân bên kia, hoặc ở lại toa để sang ga Đông.'**
  String get herdTrainsStopWithDoorsOpen;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Nghe còi tàu là chạy trốn dưới ghế. Đứng cạnh một lúc để dỗ bé ra.'**
  String get herdRunsToHideUnderBench;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Bàn đạp giữ cổng'**
  String get herdGatePlate;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé đầu tiên bước lên bàn đạp sẽ ngồi giữ cổng chuồng. Ra rồi nhớ quay lại đón bé.'**
  String get herdFirstCatToStepOn;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Bé Mập có ích!'**
  String get herdChubbyHelps;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Bàn đạp nặng ở chuồng gà chỉ Bé Mập đè xuống nổi.'**
  String get herdOnlyChubbyCanPressDown;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Bị bỏ lại là giận, quay lưng bỏ đi. Đuổi theo đứng cạnh để dỗ. Bé không chịu giữ cổng.'**
  String get herdSulksAndWalksOffIf;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Đàn ngỗng'**
  String get herdGeese;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Đi tuần ngoài đồng. Đụng phải là cả đàn chạy tán loạn.'**
  String get herdPatrolFieldsBumpIntoThem;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Đi chậm, kéo cả đàn chậm theo. Không chui lọt cửa mèo nhỏ.'**
  String get herdWalksSlowlyAndSlowsWhole;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Đứng cạnh một lúc để gọi dậy, hoặc chờ đồng hồ cúc cu reo.'**
  String get herdStandNextToItFor;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Thấy cuộn len, đĩa cá hay bướm là bỏ đàn chạy đi chơi.'**
  String get herdRunsOffToPlayWhen;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Hiếm có! Đưa bé về nhà được thêm 30 điểm.'**
  String get herdRareBringItHomeFor;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'CHÀO MỪNG ĐẾN NHÀ GA'**
  String get herdWelcomeToStation;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'CHÀO MỪNG ĐẾN NÔNG TRẠI'**
  String get herdWelcomeToFarm;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'GẶP CÁC BÉ CÓ TÍNH CÁCH'**
  String get herdMeetQuirkyCats;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Lên tàu thiếu bé nào là bé đó bị bỏ lại sân ga!'**
  String get herdAnyCatThatMissesTrain;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo trong chuồng chỉ ra được khi có bé giữ cổng mở.'**
  String get herdPennedCatsCanOnlyGet;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhà bà ngoại có vài bé hơi \"khó chiều\". Nhìn dấu trên đầu để nhận ra nhé!'**
  String get herdGrandmaIntro;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'VÀO GA'**
  String get herdEnterStation;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'VÀO TRẠI'**
  String get herdEnterFarm;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'VÀO NHÀ'**
  String get herdEnterHouse;

  /// herd_trait_intro.dart
  ///
  /// In vi, this message translates to:
  /// **'KẸT!'**
  String get herdStuckCaps;

  /// Herd map name (HerdMapKind.tutorial)
  ///
  /// In vi, this message translates to:
  /// **'SÂN TẬP DẪN ĐÀN'**
  String get herdMapTutorial;

  /// Herd map hint (HerdMapKind.tutorial)
  ///
  /// In vi, this message translates to:
  /// **'Tập joystick, né các tảng đá và đón đủ 12 bé về nhà.'**
  String get herdMapTutorialHint;

  /// Herd map name (HerdMapKind.playground)
  ///
  /// In vi, this message translates to:
  /// **'SÂN ĐỒ CHƠI'**
  String get herdMapPlayground;

  /// Herd map hint (HerdMapKind.playground)
  ///
  /// In vi, this message translates to:
  /// **'Len qua khối gỗ, canh xe chạy vòng và né bóng nảy. Bóng chỉ đẩy lệch đàn, không mất mạng.'**
  String get herdMapPlaygroundHint;

  /// Herd map name (HerdMapKind.nightMarket)
  ///
  /// In vi, this message translates to:
  /// **'PHỐ CHỢ ĐÊM'**
  String get herdMapNightMarket;

  /// Herd map hint (HerdMapKind.nightMarket)
  ///
  /// In vi, this message translates to:
  /// **'Bác bán hàng thấy mèo trong vùng sáng sẽ xua cả đàn. Chờ bác quay đi hoặc đèn lồng tắt rồi lẻn qua.'**
  String get herdMapNightMarketHint;

  /// Herd map name (HerdMapKind.dunes)
  ///
  /// In vi, this message translates to:
  /// **'ĐỒI CÁT'**
  String get herdMapDunes;

  /// Herd map hint (HerdMapKind.dunes)
  ///
  /// In vi, this message translates to:
  /// **'Nắng làm mèo trong đàn nóng dần; đi qua bóng râm để mát lại. Bão cát có báo trước: nấp sau đá hoặc lều.'**
  String get herdMapDunesHint;

  /// Herd map name (HerdMapKind.snow)
  ///
  /// In vi, this message translates to:
  /// **'XỨ TUYẾT'**
  String get herdMapSnow;

  /// Herd map hint (HerdMapKind.snow)
  ///
  /// In vi, this message translates to:
  /// **'Băng mỏng trên hồ chỉ chịu được ít mèo: đàn đông đi qua sẽ làm băng nứt vỡ. Làn trượt một chiều đưa đàn đi rất nhanh.'**
  String get herdMapSnowHint;

  /// Herd map name (HerdMapKind.grandma)
  ///
  /// In vi, this message translates to:
  /// **'NHÀ BÀ NGOẠI'**
  String get herdMapGrandma;

  /// Herd map hint (HerdMapKind.grandma)
  ///
  /// In vi, this message translates to:
  /// **'Bé Mập không chui lọt cửa mèo. Đồng hồ cúc cu reo sẽ gọi Bé Ngủ Say dậy. Né robot hút bụi!'**
  String get herdMapGrandmaHint;

  /// Herd map name (HerdMapKind.station)
  ///
  /// In vi, this message translates to:
  /// **'NHÀ GA TÀU NHỎ'**
  String get herdMapStation;

  /// Herd map hint (HerdMapKind.station)
  ///
  /// In vi, this message translates to:
  /// **'Tàu dừng mở cửa vài giây: dẫn cả đàn lên toa để qua đường ray hoặc đi nhờ sang ga bên kia. Còi tàu làm Bé Nhát Gan chạy trốn!'**
  String get herdMapStationHint;

  /// Herd map name (HerdMapKind.farm)
  ///
  /// In vi, this message translates to:
  /// **'NÔNG TRẠI BÁC BA'**
  String get herdMapFarm;

  /// Herd map hint (HerdMapKind.farm)
  ///
  /// In vi, this message translates to:
  /// **'Bé đầu tiên bước lên bàn đạp sẽ ngồi giữ cổng. Bàn đạp chuồng gà chỉ Bé Mập đè nổi. Né đàn ngỗng!'**
  String get herdMapFarmHint;

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'HẾT GIỜ RỒI!'**
  String get campTimeUpBanner;

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Xe cứu hộ chưa tới, chờ xe đỗ rồi thả lên'**
  String get campVanNotHere;

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Trùm {name} xuất hiện!'**
  String campBossAppears(Object name);

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Trùm xuất hiện!'**
  String get commonBossAppears;

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'MÈO ĐÃ CHẠY MẤT!'**
  String get campCatEscaped;

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'HẾT CÁ RỒI!'**
  String get commonOutOfFish;

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá trôi mất! Thả trên chỗ khô nhé'**
  String get campFishFloatedAwayDropIt;

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Chỉ đặt cá trong vùng đánh dấu trên mái giữa'**
  String get campOnlyPlaceFishInMarked;

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo không tới được chỗ này'**
  String get campCatsCantReach;

  /// purrlago_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Ổ sắp dời chỗ!'**
  String get campBedIsAboutToMove;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'{name} đã thân thiết với bạn!'**
  String campCatBonded(Object name);

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'{name} ăn {fish} · +{affection}'**
  String campAte(Object name, Object fish, Object affection);

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu được tên. Hãy thử lại.'**
  String get campSaveNameFailed;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'CỬA HÀNG'**
  String get campShop;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'GIỎ CÁ'**
  String get campFishBasket;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'THÂN THIẾT'**
  String get campBond;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐẶT TÊN CHO MÈO'**
  String get campNameYourCat;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐỔI TÊN MÈO'**
  String get campRenameCat;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Tên của bé'**
  String get campCatNameLabel;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Để trống để dùng tên giống mèo.'**
  String get campLeaveEmptyToUseBreed;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÓN VỀ · {price} XU'**
  String campAdoptCoins(Object price);

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'LƯU TÊN'**
  String get campSaveName;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo'**
  String get commonCat;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'✓ Đang ở trại'**
  String get campInCamp;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa mua được mèo. Hãy kiểm tra số xu và thử lại.'**
  String get campBuyCatFailed;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'✓ Đã có'**
  String get campOwned;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'{label} · +{affection} thân thiết · Còn {left}'**
  String campBasketFishInfo(Object label, Object affection, Object left);

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'{label}, còn {left}, kéo vào mèo để cho ăn'**
  String campBasketFishHint(Object label, Object left);

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả lên bé mèo để cho ăn {fish}'**
  String campDropOntoCatToFeed(Object fish);

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả cho {target} ăn · +{affection}'**
  String campFeed(Object target, Object affection);

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐỘ THÂN THIẾT'**
  String get campBondTitle;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Vuốt ve hoặc cho ăn cá trong giỏ để tăng độ thân thiết'**
  String get campPetCatOrFeedIt;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Đổi tên {name}'**
  String campRename(Object name);

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Mua ở cửa hàng'**
  String get campBuyInShop;

  /// camp_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Thân thiết ♥'**
  String get campBonded;

  /// game_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'TIẾP TỤC'**
  String get commonContinue;

  /// game_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'MÀN TIẾP'**
  String get campNextLevel;

  /// game_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Về chọn màn'**
  String get campBackToLevels;

  /// game_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ và hướng dẫn đêm này'**
  String get campNightGoalsTips;

  /// cat_guide_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CÁCH BẮT MÈO'**
  String get campHowToCatchCats;

  /// cat_guide_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÃ HIỂU'**
  String get campGotIt;

  /// cat_guide_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'TẬP'**
  String get campPractice;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CA TRỰC ĐÊM'**
  String get commonNightShift;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'MÀN TẬP'**
  String get campPracticeLevel;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'GIỎI LẮM!'**
  String get campWellDone;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'VỀ NHÀ RỒI!'**
  String get campHomeSafe;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'KỶ LỤC MỚI!'**
  String get commonNewRecord;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Kỷ lục: đêm {bestNight} · {bestNightCats} mèo'**
  String commonBestNightCats(Object bestNight, Object bestNightCats);

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Trụ tới đêm {night} · cứu {totalRescued} mèo\nKiếm {earnedMoonlight} Nguyệt quang · {length} cổ vật\nVí còn {silver} (kết thúc lượt) · Thưởng phụ: {coins} xu\n{record}'**
  String campNightRunSummary(
      Object night,
      Object totalRescued,
      Object earnedMoonlight,
      Object length,
      Object silver,
      Object coins,
      Object record);

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã biết cách bắt mèo này rồi'**
  String get campYouAlreadyKnowHowTo;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Cứu đủ {count} mèo · +{coins} xu'**
  String campRescueCatsCoins(Object count, Object coins);

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã cứu {rescued}/{total} mèo · thử lại nhé!'**
  String campRescuedCatsTryAgain(Object rescued, Object total);

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'TRỜI SÁNG'**
  String get campDaybreak;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Bình minh đã tới'**
  String get campDawnHasCome;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'HẾT GIỜ'**
  String get campTimeUp;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Hết thời gian'**
  String get campOutOfTime;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'HẾT CÁ'**
  String get campOutOfFish;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã hết cá mồi'**
  String get campOutOfBaitFish;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CHẠY'**
  String get campEscaped;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'TRỐN'**
  String get campHid;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đã chạy mất'**
  String get campCatRanAway;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÊM ĐẠT TỚI'**
  String get campNightsReached;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'MÈO ĐÃ CỨU'**
  String get campCatsRescued;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'NGUYỆT QUANG'**
  String get campMoonlight;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'XU NHẬN'**
  String get campCoinsEarned;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Thưởng phụ: +{coins} xu'**
  String campBonusCoins(Object coins);

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'KỶ LỤC MỚI'**
  String get campNewRecord;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Về trang chủ'**
  String get campBackToHome;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'TRANG CHỦ'**
  String get campHome;

  /// level_select_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỌN MÀN'**
  String get commonLevels;

  /// level_select_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'CHƯƠNG {number}'**
  String campChapter(Object number);

  /// level_select_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa mở khóa'**
  String get campLocked;

  /// level_select_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Đủ 5 giống mèo'**
  String get campAll5CatBreeds;

  /// level_goal.dart
  ///
  /// In vi, this message translates to:
  /// **'Còn ít nhất {seconds}s'**
  String campGoalTimeLeft(Object seconds);

  /// level_goal.dart
  ///
  /// In vi, this message translates to:
  /// **'Không mèo nào giật mình'**
  String get campGoalNoStartle;

  /// level_goal.dart
  ///
  /// In vi, this message translates to:
  /// **'Dùng tối đa {count} cá'**
  String campGoalFishMax(Object count);

  /// level_goal.dart
  ///
  /// In vi, this message translates to:
  /// **'Không thả nhầm ổ'**
  String get campGoalNoWrongBed;

  /// level_goal.dart
  ///
  /// In vi, this message translates to:
  /// **'Không đưa sai món'**
  String get campGoalNoWrongDish;

  /// level_goal.dart
  ///
  /// In vi, this message translates to:
  /// **'Không làm Himalaya sợ chạy về bụi'**
  String get campGoalNoScaredHimalayan;

  /// level_goal.dart
  ///
  /// In vi, this message translates to:
  /// **'Không để mèo khác hất len'**
  String get campGoalNoYarnKnock;

  /// level_goal.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm trùm đúng nhịp'**
  String get campGoalBossRhythm;

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Trụ qua càng nhiều đêm'**
  String get campSurviveAsManyNightsAs;

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Đưa {count} mèo lên xe cứu hộ'**
  String campGetCatsIntoRescueVan(Object count);

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Cứu {count} mèo vào {beds} ổ'**
  String campRescueCatsIntoBeds(Object count, Object beds);

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Trùm: {name}'**
  String campBoss(Object name);

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Kéo đúng món Scottish đang nghĩ trong bong bóng'**
  String get campDragDishScottishIsThinking;

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả cuộn len cho Tam thể chơi; mèo khác ở gần cũng chạy theo'**
  String get campDropYarnBallForCalico;

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Không có ổ! Chờ xe cứu hộ đỗ rồi thả mèo lên xe'**
  String get campNoBedsWaitForRescue;

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Cả nhà trùm kéo đến, từng con một'**
  String get campWholeBossFamilyArrivesOne;

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Chỉ có {count} cá mồi'**
  String campOnlyBaitFish(Object count);

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đến từng đợt'**
  String get campCatsArriveInWaves;

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Các ổ sẽ dời chỗ'**
  String get campBedsWillMoveAround;

  /// level_config.dart
  ///
  /// In vi, this message translates to:
  /// **'Tắt đèn! Thả cá để soi đường'**
  String get campLightsOutDropFishTo;

  /// moon_system.dart
  ///
  /// In vi, this message translates to:
  /// **'Hù! Ở đây nè!'**
  String get campBooOverHere;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo cam béo phải ăn 3 cá, no rồi sẽ về ổ rơm ngủ, ngủ rồi mới bế được'**
  String get campChubbyOrangeCatMustEat;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đen bóng ma nhảy giữa các góc tối; dấu chân tím chỉ chỗ sắp hiện'**
  String get campGhostBlackCatHopsBetween;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Tam thể quậy: chạm đúng nhịp vòng vàng 6 lần, sai nhịp mất 1 lần và bé hất len'**
  String get campWildCalicoTapOnYellow;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Himalaya siêu nhát lẻn từ bụi này sang bụi khác: thả cá thật xa để chặn đường'**
  String get campVeryShyHimalayanSneaksFrom;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Scottish sành ăn gọi 3 món theo thứ tự, ăn xong món đầu sẽ đổi ý'**
  String get campGourmetScottishOrders3Dishes;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo cam béo phải ăn 3 cá'**
  String get campChubbyOrangeCatMustEat2;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Himalaya siêu nhát: 2 cá, đặt thật xa'**
  String get campVeryShyHimalayan2Fish;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Scottish sành ăn phải ăn 4 cá'**
  String get campGourmetScottishMustEat4;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Tam thể quậy: chạm 6 lần liền'**
  String get campWildCalicoTap6Times;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đen bóng ma: 2 cá ở chỗ thật vắng'**
  String get campGhostBlackCat2Fish;

  /// cat_catch_rule.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo trùm'**
  String get campBossCat;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Ảnh nổ'**
  String get advComboCloneBlast;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Đặt phân thân rồi dịch chuyển từ hoặc vào vùng phân thân'**
  String get advComboPlaceCloneThenTeleportFrom;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Đặt phân thân. Trong 4 giây, bấm lại chiêu 2 để đến phân thân một lần.'**
  String get advComboPlaceCloneWithin4Seconds;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Dùng chiêu 1 từ trong vùng hoặc đáp vào vùng phân thân để kích nổ.'**
  String get advComboUseSkill1FromInside;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Dịch chuyển từ hoặc vào vùng phân thân đều kích nổ. Chiêu 2 chỉ dịch chuyển, không kích nổ. Combo gây 6 sát thương lên rồng.'**
  String get advComboTeleportingFromOrIntoClone;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Phá băng'**
  String get advComboIceBreak;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Đóng băng mục tiêu rồi bắn Mũi băng'**
  String get advComboFreezeTargetThenFireIce;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Dùng Vùng băng giá hoặc Lăn băng đến gần mục tiêu để đóng băng.'**
  String get advComboUseFrostZoneOrIce;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Bắn Mũi băng trúng mục tiêu trước khi băng tan.'**
  String get advComboHitTargetWithIceSpike;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Lăn tạo vùng băng nhỏ tại điểm đáp. Mũi băng phá địch đóng băng, gây 3 sát thương lên rồng rồi làm tan băng.'**
  String get advComboRollLeavesSmallIceZone;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Gầm phản chấn'**
  String get advComboReflectRoar;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Bật Phản đòn rồi Gầm đẩy đá vào địch'**
  String get advComboActivateCounterThenRoarTo;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Bật Phản đòn; có thể bật thêm Khiên phản chấn để đỡ đòn.'**
  String get advComboActivateCounterYouCanAlso;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Dùng Tiếng gầm hoặc để khiên vỡ, đẩy đá vào địch.'**
  String get advComboUseRoarOrLetShield;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Khiên đỡ một đòn rồi đẩy đá. Có Phản đòn, đá gây 4 sát thương lên rồng trong 2,5 giây và không hại mèo.'**
  String get advComboShieldBlocksOneHitAnd;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Sét tinh anh'**
  String get advComboEliteLightning;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Bật Mắt mèo rồi Sét trúng địch ở gần'**
  String get advComboActivateCatEyeThenHit;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Bật Mắt mèo. Dùng Phúc lành để kéo dài thêm 2 giây một lần.'**
  String get advComboActivateCatEyeUseBlessing;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả Sấm sét trúng mục tiêu khi Mắt mèo còn hiệu lực.'**
  String get advComboStrikeTargetWithThunderboltWhile;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Sét gây 6 sát thương lên rồng, giảm 2 giây hồi chiêu. Phúc lành hồi 1 tim; đầy máu nhận khiên 3 giây.'**
  String get advComboLightningDeals6DamageTo;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Bùng cháy'**
  String get advComboInferno;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Bom rơi rồi bắn Cầu lửa vào vùng cháy'**
  String get advComboDropBombThenShootFireball;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả Bom lửa vào mục tiêu, chờ bom nổ tạo vùng cháy.'**
  String get advComboDropFireBombOnTarget;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Bắn Cầu lửa, hoặc bật Bứt tốc lửa rồi Phun lửa vào vùng cháy.'**
  String get advComboShootFireballOrActivateFire;

  /// cat_breed.dart
  ///
  /// In vi, this message translates to:
  /// **'Bom nổ thêm một lần, gây 6 sát thương lên rồng. Khi đang bứt tốc, Phun lửa cũng kích nổ được bom.'**
  String get advComboBombExplodesOnceMoreDealing;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Đố anh bắt được em!'**
  String get campSayCatchMe;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhanh tay lên nào!'**
  String get campQuickHurryUp;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Bắt hụt rồi nha!'**
  String get campMissedMe;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Ú òa! Em đâu rồi?'**
  String get campPeekabooWhereAmI;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Thoắt ẩn, thoắt hiện!'**
  String get campSayNowYouSee;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhẹ tay, em chưa mua bảo hiểm!'**
  String get campSayNotInsured;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Đi nhờ một đoạn nha!'**
  String get campMindIfIHitchRide;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhầm nhà rồi sen ơi!'**
  String get campWrongHouseHuman;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Ổ này chưa hợp phong thủy!'**
  String get campSayFengShui;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Chốt ổ này nha!'**
  String get campSayTakeBed;

  /// cat_dialogue.dart
  ///
  /// In vi, this message translates to:
  /// **'Ở đây có bao ăn không?'**
  String get campAreMealsIncludedHere;

  /// cat_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Yên tĩnh rồi… ló ra chút thôi'**
  String get campQuietPeek;

  /// cat_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Ồn quá! Về bụi thôi!'**
  String get campTooNoisyBackToBush;

  /// cat_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Bị tìm thấy rồi!'**
  String get campFoundMe;

  /// cat_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Ồn quá!'**
  String get campTooNoisy;

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo cam no bụng ngủ khò rồi! Giữ và kéo mèo vào ổ'**
  String get campOrangeCatIsFullAnd;

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Tam thể chơi mệt rồi! Giữ và kéo mèo vào ổ'**
  String get campCalicoIsTiredFromPlaying;

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Thanh xanh hiện rồi! Giữ và kéo {name} vào ổ'**
  String campGreenBarIsUpHold(Object name);

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'{name} đang đến ăn cá…'**
  String campIsComingToEatFish(Object name);

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Himalaya nhút nhát: thả cá NGOÀI vòng tròn, xa mèo ra'**
  String get campShyHimalayanDropFishOutside;

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Scottish kén ăn: cho mèo ăn 2 con cá'**
  String get campPickyScottishFeedCat2;

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Mới {meals}/2 thôi! Thả thêm 1 con cá nữa'**
  String campOnly2Drop1More(Object meals);

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Tam thể không thèm cá! Chạm vào mèo 3 lần ({playTaps}/{calicoTaps})'**
  String campCalicoWantsPlay(Object playTaps, Object calicoTaps);

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đen cô độc: chỉ ăn cá ở chỗ không có mèo khác'**
  String get campLonelyBlackCatOnlyEats;

  /// catch_tutorial_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo cam ham ăn: kéo cá ở dưới đến cạnh mèo để cho ăn'**
  String get campHungryOrangeCatDragFish;

  /// hud_component.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÊM {night}'**
  String commonNight(Object night);

  /// hud_component.dart
  ///
  /// In vi, this message translates to:
  /// **'Có trùm'**
  String get commonBossNight;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Không ăn {dish} đâu! Muốn {wanted} cơ'**
  String campRefuseDish(Object dish, Object wanted);

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Á! Giật cả mình!'**
  String get campEekYouStartledMe;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'No căng bụng! Về ổ rơm ngủ thôi…'**
  String get campSoFullTimeToNap;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Đổi ý rồi! Giờ muốn {label} cơ'**
  String campChangedMyMindNowI(Object label);

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Ngon! Món tiếp: {label}'**
  String campYumNextDish(Object label);

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Bụng to lắm, thêm cá!'**
  String get campBigBellyMoreFish;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa no! Thêm cá nữa đi!'**
  String get campNotFullYetMoreFish;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'No quá… khò khò'**
  String get campSoFullZzz;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Được ban phước, ngoan rồi!'**
  String get campBlessedAndWellBehaved;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Khò khò… bế em đi'**
  String get campZzzPickMeUp;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Lăn nè!'**
  String get campRolling;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Len! Chạm theo nhịp với em nào!'**
  String get campYarnTapToBeatWith;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Chơi len vui quá… mệt rồi'**
  String get campPlayingWithYarnIsFun;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Sai nhịp rồi! Hứ!'**
  String get campOffBeatHmph;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Sai nhịp rồi!'**
  String get campOffBeat;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Chơi nữa đi!'**
  String get campPlayMore;

  /// cat_catch_behaviour.dart
  ///
  /// In vi, this message translates to:
  /// **'Mệt rồi, bế em đi…'**
  String get campTiredPickMe;

  /// Cat breed name (orange)
  ///
  /// In vi, this message translates to:
  /// **'Mèo cam'**
  String get campBreedOrange;

  /// Catch rule trait (orange)
  ///
  /// In vi, this message translates to:
  /// **'Ham ăn'**
  String get campBreedOrangeTrait;

  /// Catch rule explanation (orange)
  ///
  /// In vi, this message translates to:
  /// **'Cho ăn 1 con cá. Ăn xong mèo ngủ khò rất lâu, cứ thong thả bế vào ổ.'**
  String get campBreedOrangeHow;

  /// Adventure main skill of orange
  ///
  /// In vi, this message translates to:
  /// **'Bứt tốc lửa'**
  String get advMainSkillSprint;

  /// Cat breed name (black)
  ///
  /// In vi, this message translates to:
  /// **'Mèo đen'**
  String get campBreedBlack;

  /// Catch rule trait (black)
  ///
  /// In vi, this message translates to:
  /// **'Cô độc'**
  String get campBreedBlackTrait;

  /// Catch rule explanation (black)
  ///
  /// In vi, this message translates to:
  /// **'Chỉ ăn cá ở chỗ vắng: quanh con cá không được có mèo khác.'**
  String get campBreedBlackHow;

  /// Adventure main skill of black
  ///
  /// In vi, this message translates to:
  /// **'Hóa bóng'**
  String get advMainSkillVanish;

  /// Cat breed name (himalaya)
  ///
  /// In vi, this message translates to:
  /// **'Himalaya'**
  String get campBreedHimalaya;

  /// Catch rule trait (himalaya)
  ///
  /// In vi, this message translates to:
  /// **'Nhút nhát'**
  String get campBreedHimalayaTrait;

  /// Catch rule explanation (himalaya)
  ///
  /// In vi, this message translates to:
  /// **'Đặt cá cách xa mèo. Đặt sát quá mèo giật mình bỏ chạy.'**
  String get campBreedHimalayaHow;

  /// Adventure main skill of himalaya
  ///
  /// In vi, this message translates to:
  /// **'Lăn băng'**
  String get advMainSkillRoll;

  /// Cat breed name (scottish)
  ///
  /// In vi, this message translates to:
  /// **'Scottish'**
  String get campBreedScottish;

  /// Catch rule trait (scottish)
  ///
  /// In vi, this message translates to:
  /// **'Kén ăn'**
  String get campBreedScottishTrait;

  /// Catch rule explanation (scottish)
  ///
  /// In vi, this message translates to:
  /// **'Phải ăn đủ 2 con cá thì mèo mới chịu cho bế.'**
  String get campBreedScottishHow;

  /// Adventure main skill of scottish
  ///
  /// In vi, this message translates to:
  /// **'Khiên phản chấn'**
  String get advMainSkillShield;

  /// Cat breed name (calico)
  ///
  /// In vi, this message translates to:
  /// **'Tam thể'**
  String get campBreedCalico;

  /// Catch rule trait (calico)
  ///
  /// In vi, this message translates to:
  /// **'Ham chơi'**
  String get campBreedCalicoTrait;

  /// Catch rule explanation (calico)
  ///
  /// In vi, this message translates to:
  /// **'Không thèm cá! Chạm vào mèo 3 lần liền để chơi cùng, mèo mệt là bế được.'**
  String get campBreedCalicoHow;

  /// Adventure main skill of calico
  ///
  /// In vi, this message translates to:
  /// **'Phúc lành'**
  String get advMainSkillHeal;

  /// Rescue chapter title (first level 201)
  ///
  /// In vi, this message translates to:
  /// **'Sân trước'**
  String get campChapterFrontYard;

  /// Rescue chapter title (first level 204)
  ///
  /// In vi, this message translates to:
  /// **'Vườn hoa'**
  String get campChapterFlowerGarden;

  /// Rescue chapter title (first level 207)
  ///
  /// In vi, this message translates to:
  /// **'Bếp ăn'**
  String get campChapterKitchen;

  /// Rescue chapter title (first level 210)
  ///
  /// In vi, this message translates to:
  /// **'Phòng chơi'**
  String get campChapterRooms;

  /// Rescue chapter title (first level 213)
  ///
  /// In vi, this message translates to:
  /// **'Góc tối'**
  String get campChapterDarkCorner;

  /// Rescue chapter title (first level 216)
  ///
  /// In vi, this message translates to:
  /// **'Đại cứu hộ'**
  String get campChapterBigRescue;

  /// Rescue map name (kitchen)
  ///
  /// In vi, this message translates to:
  /// **'Bếp ăn'**
  String get campMapKitchen;

  /// Rescue map rule (kitchen)
  ///
  /// In vi, this message translates to:
  /// **'Bàn bếp và xe đẩy món chắn lối đi'**
  String get campMapKitchenRule;

  /// Rescue map name (hedge)
  ///
  /// In vi, this message translates to:
  /// **'Vườn hoa'**
  String get campMapHedge;

  /// Rescue map rule (hedge)
  ///
  /// In vi, this message translates to:
  /// **'Himalaya trốn trong bụi hoa, đủ yên tĩnh mới ló ra'**
  String get campMapHedgeRule;

  /// Rescue map name (playroom)
  ///
  /// In vi, this message translates to:
  /// **'Phòng chơi'**
  String get campMapPlayroom;

  /// Rescue map rule (playroom)
  ///
  /// In vi, this message translates to:
  /// **'Cuộn len lăn khắp phòng, nảy khỏi rương đồ chơi và lều'**
  String get campMapPlayroomRule;

  /// Rescue map name (attic)
  ///
  /// In vi, this message translates to:
  /// **'Gác xép'**
  String get campMapAttic;

  /// Rescue map rule (attic)
  ///
  /// In vi, this message translates to:
  /// **'Mèo đen chỉ ra ăn cá đặt trong vệt trăng; mây trôi qua sẽ che trăng'**
  String get campMapAtticRule;

  /// Rescue map name (yard)
  ///
  /// In vi, this message translates to:
  /// **'Sân trước'**
  String get campMapYard;

  /// Rescue map rule (yard)
  ///
  /// In vi, this message translates to:
  /// **'Giàn phơi rung là sắp rơi cá khô miễn phí; mèo cam lao tới ngay'**
  String get campMapYardRule;

  /// Rescue map name (storm)
  ///
  /// In vi, this message translates to:
  /// **'Trạm cứu hộ'**
  String get campMapStorm;

  /// Rescue map rule (storm)
  ///
  /// In vi, this message translates to:
  /// **'Đêm mưa bão: nước ngập làm mèo đi chậm, không thả cá xuống nước'**
  String get campMapStormRule;

  /// Camp shop section (toys)
  ///
  /// In vi, this message translates to:
  /// **'Đồ chơi'**
  String get campShopToys;

  /// Camp shop section (beds)
  ///
  /// In vi, this message translates to:
  /// **'Chỗ ngủ'**
  String get campShopBeds;

  /// Camp shop section (furniture)
  ///
  /// In vi, this message translates to:
  /// **'Nội thất'**
  String get campShopFurniture;

  /// Camp shop section (wall)
  ///
  /// In vi, this message translates to:
  /// **'Treo tường'**
  String get campShopWall;

  /// Camp shop section (plants)
  ///
  /// In vi, this message translates to:
  /// **'Cây & đèn'**
  String get campShopPlants;

  /// Camp decoration (yarn)
  ///
  /// In vi, this message translates to:
  /// **'Cuộn len'**
  String get campDecorYarn;

  /// Camp decoration (flowers)
  ///
  /// In vi, this message translates to:
  /// **'Chậu hoa'**
  String get campDecorFlowers;

  /// Camp decoration (frames)
  ///
  /// In vi, this message translates to:
  /// **'Tranh treo tường'**
  String get campDecorFrames;

  /// Camp decoration (bed)
  ///
  /// In vi, this message translates to:
  /// **'Ổ đệm êm'**
  String get campDecorBed;

  /// Camp decoration (shelf)
  ///
  /// In vi, this message translates to:
  /// **'Kệ sách'**
  String get campDecorShelf;

  /// Camp decoration (post)
  ///
  /// In vi, this message translates to:
  /// **'Trụ cào móng'**
  String get campDecorPost;

  /// Camp decoration (rug)
  ///
  /// In vi, this message translates to:
  /// **'Thảm tròn'**
  String get campDecorRug;

  /// Camp decoration (lantern)
  ///
  /// In vi, this message translates to:
  /// **'Đèn lồng'**
  String get campDecorLantern;

  /// Camp decoration (lamp)
  ///
  /// In vi, this message translates to:
  /// **'Đèn cây'**
  String get campDecorLamp;

  /// Camp decoration (bowl)
  ///
  /// In vi, this message translates to:
  /// **'Bể cá nhỏ'**
  String get campDecorBowl;

  /// Camp decoration (sofa)
  ///
  /// In vi, this message translates to:
  /// **'Ghế sofa'**
  String get campDecorSofa;

  /// Camp decoration (house)
  ///
  /// In vi, this message translates to:
  /// **'Nhà gỗ mèo'**
  String get campDecorHouse;

  /// CatSkill.sprint
  ///
  /// In vi, this message translates to:
  /// **'Chạy vọt'**
  String get campCatSkillSprint;

  /// CatSkill.feint
  ///
  /// In vi, this message translates to:
  /// **'Đổi hướng'**
  String get campCatSkillFeint;

  /// CatSkill.zigzag
  ///
  /// In vi, this message translates to:
  /// **'Zíc-zắc'**
  String get campCatSkillZigzag;

  /// CatSkill.slippery
  ///
  /// In vi, this message translates to:
  /// **'Tuột tay'**
  String get campCatSkillSlippery;

  /// CatSkill.vanish
  ///
  /// In vi, this message translates to:
  /// **'Biến mất'**
  String get campCatSkillVanish;

  /// Dish.fish
  ///
  /// In vi, this message translates to:
  /// **'Cá'**
  String get campDishFish;

  /// Dish.shrimp
  ///
  /// In vi, this message translates to:
  /// **'Tôm'**
  String get campDishShrimp;

  /// Dish.salmon
  ///
  /// In vi, this message translates to:
  /// **'Cá hồi'**
  String get campDishSalmon;

  /// Dish.yarn
  ///
  /// In vi, this message translates to:
  /// **'Cuộn len'**
  String get campDishYarn;

  /// Rescue level name (id 201)
  ///
  /// In vi, this message translates to:
  /// **'Làm quen'**
  String get campLevelGettingStarted;

  /// Rescue level name (id 202)
  ///
  /// In vi, this message translates to:
  /// **'Giàn phơi cá'**
  String get campLevelFishDryingRack;

  /// Rescue level name (id 203)
  ///
  /// In vi, this message translates to:
  /// **'Mèo cam béo'**
  String get campLevelChubbyOrangeCat;

  /// Rescue level name (id 204)
  ///
  /// In vi, this message translates to:
  /// **'Mèo rụt rè'**
  String get campLevelTimidCat;

  /// Rescue level name (id 205)
  ///
  /// In vi, this message translates to:
  /// **'Rón rén'**
  String get campLevelTiptoe;

  /// Rescue level name (id 206)
  ///
  /// In vi, this message translates to:
  /// **'Himalaya siêu nhát'**
  String get campLevelVeryShyHimalayan;

  /// Rescue level name (id 207)
  ///
  /// In vi, this message translates to:
  /// **'Món gì đây?'**
  String get campLevelWhatsOnMenu;

  /// Rescue level name (id 208)
  ///
  /// In vi, this message translates to:
  /// **'Mèo cam ăn chực'**
  String get campLevelFreeloadingOrangeCat;

  /// Rescue level name (id 209)
  ///
  /// In vi, this message translates to:
  /// **'Scottish sành ăn'**
  String get campLevelGourmetScottish;

  /// Rescue level name (id 210)
  ///
  /// In vi, this message translates to:
  /// **'Mèo ham chơi'**
  String get campLevelPlayfulCat;

  /// Rescue level name (id 211)
  ///
  /// In vi, this message translates to:
  /// **'Len rối'**
  String get campLevelTangledYarn;

  /// Rescue level name (id 212)
  ///
  /// In vi, this message translates to:
  /// **'Tam thể quậy'**
  String get campLevelWildCalico;

  /// Rescue level name (id 213)
  ///
  /// In vi, this message translates to:
  /// **'Ánh trăng'**
  String get campLevelMoonlight;

  /// Rescue level name (id 214)
  ///
  /// In vi, this message translates to:
  /// **'Mây che trăng'**
  String get campLevelCloudedMoon;

  /// Rescue level name (id 215)
  ///
  /// In vi, this message translates to:
  /// **'Mèo đen bóng ma'**
  String get campLevelGhostBlackCat;

  /// Rescue level name (id 216)
  ///
  /// In vi, this message translates to:
  /// **'Mưa bão'**
  String get campLevelRainstorm;

  /// Rescue level name (id 217)
  ///
  /// In vi, this message translates to:
  /// **'Nước dâng'**
  String get campLevelRisingWater;

  /// Rescue level name (id 218)
  ///
  /// In vi, this message translates to:
  /// **'Cả nhà trùm'**
  String get campLevelBossFamily;

  /// Rescue level name (id 99)
  ///
  /// In vi, this message translates to:
  /// **'Ca trực đêm'**
  String get campLevelNightShift;

  /// Practice round for one breed (ids 100+)
  ///
  /// In vi, this message translates to:
  /// **'Tập bắt mèo'**
  String get campLevelPractice;

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'MÀN {number} · {name}'**
  String campLevelTitle(Object number, Object name);

  /// round_result_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành màn'**
  String get campLevelComplete;

  /// cloud_save.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa đồng bộ được tiến độ. Kiểm tra mạng rồi thử lại.'**
  String get commonCouldNotSyncProgressCheck;

  /// cloud_save.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu được lên mạng. Sẽ thử lại sau.'**
  String get commonCouldNotSaveOnlineWill;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Ra đây câu cùng!'**
  String get fishComeFishWithMe;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá to quá!'**
  String get fishWhatBigFish;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Đợi tui!'**
  String get fishWaitForMe;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Đi ngủ thôi!'**
  String get fishBedtime;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Phòng chưa cho phép chat. Cần cập nhật quyền Firebase.'**
  String get fishChatIsNotAllowedIn;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa kết nối được chat trong phòng.'**
  String get fishCouldNotConnectToRoom;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Kết nối mạng để trò chuyện trong phòng.'**
  String get fishConnectToInternetToChat;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhập từ 1 đến 120 ký tự.'**
  String get fishEnter1To120Characters;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Đợi một chút rồi gửi tiếp nhé.'**
  String get fishWaitMomentBeforeSendingAgain;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Chat chưa sẵn sàng. Đợi một chút rồi thử lại.'**
  String get fishChatIsNotReadyWait;

  /// fishing_chat.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa gửi được tin. Kiểm tra kết nối rồi thử lại.'**
  String get fishCouldNotSendCheckYour;

  /// fishing_cave.dart
  ///
  /// In vi, this message translates to:
  /// **'Cửa hang'**
  String get fishCaveMouth;

  /// fishing_cave.dart
  ///
  /// In vi, this message translates to:
  /// **'Hang sâu'**
  String get fishDeepCave;

  /// fishing_cave.dart
  ///
  /// In vi, this message translates to:
  /// **'Lòng núi'**
  String get fishMountainHeart;

  /// fishing_boat_rides.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa kết nối ghế thuyền. Cần áp dụng Rules mới của game.'**
  String get fishBoatSeatsAreNotConnected;

  /// fishing_boat_rides.dart
  ///
  /// In vi, this message translates to:
  /// **'Kết nối chậm, chưa lên thuyền được.'**
  String get fishSlowConnectionCouldNotBoard;

  /// fishing_boat_rides.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghế sau đã có người ngồi.'**
  String get fishBackSeatIsTaken;

  /// fishing_boat_rides.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa lên được thuyền. Ghế có thể đã đầy hoặc Rules chưa cập nhật.'**
  String get fishCouldNotBoardSeatMay;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Đỉnh hải đăng'**
  String get fishLighthouseTop;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Dạo bờ sông'**
  String get fishRiversideWalk;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Đảo dừa'**
  String get fishCoconutIsland;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã rời phòng'**
  String get fishLeftRoom;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Đóng'**
  String get commonClose;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'BẢN ĐỒ · ĐÃ KHÁM PHÁ {percent}%'**
  String fishMapExplored(Object percent);

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Đóng bản đồ'**
  String get fishCloseMap;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Bạn'**
  String get fishYou;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Cùng phòng'**
  String get fishSameRoom;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Sao chép mã phòng'**
  String get fishCopyRoomCode;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa có mã phòng'**
  String get fishNoRoomCodeYet;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Mã phòng {code}'**
  String fishRoomCode(Object code);

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Mã phòng cần đủ 7 chữ số.'**
  String get fishRoomCodesNeed7Digits;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa kết nối được. Xóa mã phòng để chơi offline.'**
  String get fishCouldNotConnectClearRoom;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa vào được phòng này.'**
  String get fishCouldNotJoinThisRoom;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Mở bản đồ'**
  String get fishOpenMap;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập cá'**
  String get fishFishCollection;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Về thuyền'**
  String get fishBackToBoat;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Cất cần để chèo tiếp'**
  String get fishStowRodToKeepRowing;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Về thuyền riêng'**
  String get fishBackToOwnBoat;

  /// fishing_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua'**
  String get commonSkip;

  /// fishing_world_directory.dart
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy phòng có mã này.'**
  String get fishNoRoomHasThisCode;

  /// fishing_world_directory.dart
  ///
  /// In vi, this message translates to:
  /// **'Đây là mã phòng của bạn.'**
  String get fishThisIsYourOwnRoom;

  /// fishing_world_directory.dart
  ///
  /// In vi, this message translates to:
  /// **'Hai máy cần cùng phiên bản game.'**
  String get fishBothDevicesNeedSameGame;

  /// fishing_world_directory.dart
  ///
  /// In vi, this message translates to:
  /// **'Chủ phòng chưa vào chơi câu cá.'**
  String get fishHostHasNotStartedFishing;

  /// fishing_world.dart
  ///
  /// In vi, this message translates to:
  /// **'Bạn vẫn có thể chơi offline. Kết nối mạng để lấy mã phòng.'**
  String get fishYouCanStillPlayOffline;

  /// fishing_world.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang chơi offline. Có mạng thì bấm Kết nối lại.'**
  String get fishPlayingOfflineTapReconnectWhen;

  /// fishing_world.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã gồm 7 chữ số.'**
  String get fishEnter7DigitCode;

  /// fishing_world.dart
  ///
  /// In vi, this message translates to:
  /// **'Cần kết nối mạng để vào phòng khác.'**
  String get fishConnectToInternetToJoin;

  /// fishing_world.dart
  ///
  /// In vi, this message translates to:
  /// **'Chủ phòng cần cập nhật game rồi vào lại câu cá.'**
  String get fishHostNeedsToUpdateGame;

  /// fishing_world.dart
  ///
  /// In vi, this message translates to:
  /// **'Thế giới đã đủ 8 người.'**
  String get fishThisWorldAlreadyHas8;

  /// fishing_world.dart
  ///
  /// In vi, this message translates to:
  /// **'Chủ phòng đã rời đi.'**
  String get fishHostHasLeft;

  /// fishing_world.dart
  ///
  /// In vi, this message translates to:
  /// **'Lỗi kết nối mạng.'**
  String get fishNetworkError;

  /// fishing_arrival_notice.dart
  ///
  /// In vi, this message translates to:
  /// **'{name} đã vào phòng'**
  String fishJoinedRoom(Object name);

  /// player_name.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo {number}'**
  String commonDefaultCatName(Object number);

  /// game_account.dart
  ///
  /// In vi, this message translates to:
  /// **'Cần kết nối mạng để đăng nhập.'**
  String get commonConnectToInternetToSign;

  /// game_account.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa đăng nhập được Google. Thử lại sau.'**
  String get commonCouldNotSignInWith;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận 1 mồi huyền thoại!'**
  String get fishGot1LegendaryBait;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa đổi được mồi, hãy thử lại.'**
  String get fishCouldNotTradeForBait;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu được, hãy thử lại.'**
  String get fishCouldNotSaveTryAgain;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhà pha mồi'**
  String get fishBaitHouse;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Đổi cá'**
  String get fishTradeFish;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'{cost} cá phổ biến'**
  String fishCommonFish(Object cost);

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang có {fishHave} cá'**
  String fishYouHaveFish(Object fishHave);

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐỔI 5 CÁ LẤY 1 MỒI'**
  String get fishTrade5FishFor1;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Mua bằng xu'**
  String get fishBuyWithCoins;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'{price} xu'**
  String fishCoins(Object price);

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang có {coins} xu'**
  String fishYouHaveCoins(Object coins);

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'MUA 1 MỒI · {price} XU'**
  String fishBuy1BaitCoins(Object price);

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Mồi huyền thoại'**
  String get fishLegendaryBait;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá huyền thoại ×6'**
  String get fishLegendaryFish6;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'1 mồi cho 1 lần câu'**
  String get fish1BaitFor1Cast;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang đổi…'**
  String get fishTrading;

  /// fishing_bait_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Giỏ chưa có cá phổ biến · Câu ở Làng là dễ nhất'**
  String get fishNoCommonFishInBasket;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 5/5 · Bấm giỏ cá ở góc trái dưới để xem cá vừa câu'**
  String get fishStep55TapFish;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 1/5 · Bấm vào mặt nước để chèo thuyền tới đó'**
  String get fishStep15TapWater;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 2/5 · Bấm nút cần câu ở góc phải để thả câu'**
  String get fishStep25TapRod;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 3/5 · Chờ phao chìm xuống, đừng bấm vội…'**
  String get fishStep35WaitFor;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 3/5 · Cá cắn rồi! Bấm nút giật cần!'**
  String get fishStep35BiteTap;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 4/5 · Thả tay ra! Cá đang giật mạnh'**
  String get fishStep45LetGo;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 4/5 · Dây căng quá, thả tay cho dây chùng'**
  String get fishStep45LineToo;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 4/5 · Giữ nút để kéo cá vào'**
  String get fishStep45HoldButton;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Câu được rồi! Giỏi lắm'**
  String get fishCaughtItWellDone;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang chèo tới thuyền gỗ…'**
  String get fishRowingToWoodenShip;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bấm thuyền lớn để vào khoang nghỉ'**
  String get fishTapBigShipToEnter;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Ngắm toàn vùng biển · Bấm để leo xuống'**
  String get fishViewingWholeSeaTapTo;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang tới nhà đổi cần câu…'**
  String get fishHeadingToRodShop;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đang tới nhà thuyền…'**
  String get fishHeadingToBoathouse;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang chèo về bến nhà thuyền…'**
  String get fishRowingBackToBoathousePier;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang chèo tới chợ cá nổi…'**
  String get fishRowingToFloatingMarket;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang chèo tới đền hiến tế…'**
  String get fishRowingToShrine;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang chèo tới nhà pha mồi…'**
  String get fishRowingToBaitHouse;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đền Hang biển đã thức tỉnh'**
  String get fishSeaCaveShrineHasAwakened;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bấm đền đá để dâng 3 loài huyền thoại'**
  String get fishTapStoneShrineToOffer;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bấm chợ cá nổi để bán cá lấy xu'**
  String get fishTapFloatingMarketToSell;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhà pha mồi · Đổi 5 cá phổ biến lấy mồi huyền thoại'**
  String get fishBaitHouseTrade5Common;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đang tới hải đăng…'**
  String get fishHeadingToLighthouse;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đang tới cửa hang trong núi…'**
  String get fishHeadingToCaveInMountain;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đang ra mép nước để câu…'**
  String get fishWalkingToShore;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đang quay lại thuyền…'**
  String get fishHeadingBackToBoat;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bấm trên bờ để đi · Về thuyền để chèo tiếp'**
  String get fishTapShoreToWalkBack;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Sò {count}/6 · Bấm Về thuyền để quay lại bến'**
  String fishShells6TapBackTo(Object count);

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang cập bến…'**
  String get fishDocking;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bấm cầu gỗ trên đảo để cập bến khám phá'**
  String get fishTapWoodenPierOnIsland;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang chèo · Bấm cần câu góc phải để câu tại đây'**
  String get fishRowingTapRodOnRight;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Có cá động gần đây! Bấm cần câu để thử vận may'**
  String get fishActiveFishNearbyTapRod;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bấm nước để chèo · Bấm bờ để xuống đi bộ'**
  String get fishTapWaterToRowTap;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả vào chỗ cá động · Cơ hội cá hiếm tăng!'**
  String get fishCastIntoActiveSpotBetter;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đang thả cần…'**
  String get fishCasting;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Chờ phao động rồi bấm giật cần'**
  String get fishWaitForFloatToMove;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá cắn! Bấm nút giật cần!'**
  String get fishBiteTapToStrike;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang cất cá vào giỏ…'**
  String get fishPuttingFishInBasket;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'{result} · Bấm cần câu để thử lại'**
  String fishTapRodToTryAgain(Object result);

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'SÔNG CÂU'**
  String get fishRiverFishing;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang thả câu'**
  String get fishCastingTitle;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Chờ cá cắn…'**
  String get fishWaitingForBite;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'CÁ CẮN!'**
  String get fishBite;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá đang vùng mạnh!'**
  String get fishFishIsThrashing;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang kéo cá'**
  String get fishReelingIn;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang lưu cá…'**
  String get fishSavingFish;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Ối! Câu được {item}'**
  String fishOopsCaught(Object item);

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'+1 {label} · Đã vào giỏ cá'**
  String fish1AddedToBasket(Object label);

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá đã thoát'**
  String get fishFishGotAway;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá đã nhả mồi'**
  String get fishFishLetGoOfBait;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 4/5 · Dây sắp đứt! Thả tay ra'**
  String get fishStep45LineAbout;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Dây câu bị đứt'**
  String get fishLineSnapped;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá đã tuột khỏi lưỡi câu'**
  String get fishFishSlippedOffHook;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa chuẩn bị được mồi câu, hãy thử lại'**
  String get fishCouldNotPrepareBaitTry;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu được mồi câu, hãy thử lại'**
  String get fishCouldNotSaveBaitTry;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Bước 3/5 · Chưa đâu! Chờ phao chìm hẳn rồi mới bấm'**
  String get fishStep35NotYet;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Giật cần quá sớm'**
  String get fishStruckTooEarly;

  /// fishing_controller.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu được cá'**
  String get fishCouldNotSaveFish;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá trê đang bơi · Kéo đều'**
  String get fishCatfishSwimmingReelSteadily;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Sắp lặn! Chuẩn bị nới dây'**
  String get fishAboutToDiveGetReady;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá lặn! Thả nút kéo'**
  String get fishDivingLetGoOfReel;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá nổi lại · Tranh thủ kéo!'**
  String get fishBackUpReelWhileYou;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá đang xẹp · Kéo vào!'**
  String get fishFishIsDeflatedReelIn;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Sắp phồng! Chuẩn bị thả'**
  String get fishAboutToPuffGetReady;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá phồng! Nới dây, đợi xẹp'**
  String get fishPuffedUpGiveSlackWait;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Xẹp rồi! Kéo vào!'**
  String get fishDeflatedReelIn;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá đang nghỉ · Kéo vào!'**
  String get fishFishIsRestingReelIn;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Sắp lao! Chuẩn bị nới dây'**
  String get fishAboutToDashGetReady;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá lao nhanh! Thả nút kéo'**
  String get fishFastDashLetGoOf;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá mệt rồi · Kéo vào!'**
  String get fishFishIsTiredReelIn;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá vòng xuống · Vuốt lên để ghìm'**
  String get fishCirclingDownSwipeUpTo;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá vòng lên · Vuốt xuống để ghìm'**
  String get fishCirclingUpSwipeDownTo;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Đổi vòng · Giữ thuyền giữa sông'**
  String get fishChangingCircleKeepBoatMid;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá chép lì · Giữ lực kéo ổn định'**
  String get fishStubbornCarpKeepSteadyPull;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá rô giật ngắn · Kéo vừa tay'**
  String get fishPerchTuggingReelGently;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá lượn nhanh · Vuốt lái và kéo đều'**
  String get fishFastSwimmerSteerAndReel;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Nước lặng · Tranh thủ kéo'**
  String get fishCalmWaterReelWhileYou;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Đuôi quẫy ngược · Chuẩn bị nới dây'**
  String get fishTailKickingBackGetReady;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Kéo ngược! Nới dây và ghìm thuyền'**
  String get fishPullingBackGiveSlackAnd;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Ngừng quẫy · Kéo vào!'**
  String get fishStoppedKickingReelIn;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Sóng dồn lại · Chuẩn bị nới dây'**
  String get fishWavesBuildingGetReadyTo;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Lao đợt đầu · Thả nút kéo'**
  String get fishFirstDashLetGoOf;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Lao nhanh hơn · Thả nút và ghìm thuyền'**
  String get fishFasterDashLetGoAnd;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Sóng cuộn mạnh · Nới dây!'**
  String get fishBigWavesGiveSlack;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Sóng dịu xuống · Tranh thủ kéo!'**
  String get fishWavesCalmingReelWhileYou;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Ánh bạc hiện lên · Tranh thủ kéo'**
  String get fishSilverGlowReelWhileYou;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Bóng cá chìm dần · Chuẩn bị nới dây'**
  String get fishShadowSinkingGetReadyTo;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá lặn mất bóng · Nới dây, chờ nổi'**
  String get fishGoneDeepGiveSlackWait;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá lượn vòng · Ghìm thuyền rồi kéo đều'**
  String get fishCirclingHoldBoatThenReel;

  /// fishing_fight.dart
  ///
  /// In vi, this message translates to:
  /// **'Kéo đều · Canh kim trong khung vàng'**
  String get fishReelSteadilyKeepNeedleIn;

  /// fishing_catch_popup.dart
  ///
  /// In vi, this message translates to:
  /// **'CÂU ĐƯỢC RỒI!'**
  String get fishCaughtIt;

  /// fishing_catch_popup.dart
  ///
  /// In vi, this message translates to:
  /// **'Đồ vật thất lạc'**
  String get fishLostItem;

  /// fishing_catch_popup.dart
  ///
  /// In vi, this message translates to:
  /// **'CÂU TIẾP'**
  String get fishFishAgain;

  /// fishing_chat_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Chat chưa sẵn sàng.'**
  String get fishChatIsNotReady;

  /// fishing_chat_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Kéo để chọn'**
  String get fishDragToChoose;

  /// fishing_chat_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Trò chuyện trong phòng'**
  String get fishRoomChat;

  /// fishing_quests.dart
  ///
  /// In vi, this message translates to:
  /// **'{bait} mồi huyền thoại'**
  String fishLegendaryBaitCount(Object bait);

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Chặn {name}'**
  String fishBlock(Object name);

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo'**
  String get fishReport;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Câu nói nhanh'**
  String get fishQuickPhrases;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Biểu cảm'**
  String get fishEmotes;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử'**
  String get fishHistory;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã chặn {name}.'**
  String fishBlocked(Object name);

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi báo cáo và chặn {name}.'**
  String fishReportedAndBlocked(Object name);

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã chặn {name}. Chưa gửi được báo cáo, thử lại sau.'**
  String fishBlockedCouldNotSendReport(Object name);

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Của mèo bạn'**
  String get fishYourCatStickers;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Tương tác (lại gần một bạn)'**
  String get fishInteractionsGetCloseToFriend;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Tương tác với bạn gần nhất'**
  String get fishInteractWithNearestFriend;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm tin của người khác để chặn/báo cáo'**
  String get fishTapMessageToModerate;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã bỏ chặn tất cả.'**
  String get fishUnblockedEveryone;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Bỏ chặn ({blockedCount})'**
  String fishUnblock(Object blockedCount);

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tin nhắn'**
  String get fishNoMessagesYet;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang kết nối chat…'**
  String get fishConnectingChat;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Thử kết nối lại'**
  String get fishTryReconnecting;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhập tin nhắn…'**
  String get fishTypeMessage;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Chat chưa sẵn sàng'**
  String get fishChatNotReady;

  /// fishing_chat_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Gửi tin nhắn'**
  String get fishSendMessage;

  /// fishing_cat_selection.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỌN MÈO ĐI CÂU'**
  String get fishChooseCatToFish;

  /// fishing_cat_selection.dart
  ///
  /// In vi, this message translates to:
  /// **'Phòng chơi'**
  String get commonRooms;

  /// fishing_cat_selection.dart
  ///
  /// In vi, this message translates to:
  /// **'Chọn một bé mèo để vào phòng'**
  String get fishPickCatToEnterRoom;

  /// fishing_cat_selection.dart
  ///
  /// In vi, this message translates to:
  /// **'Chọn một bé mèo để bắt đầu chuyến đi câu'**
  String get fishPickCatToStartYour;

  /// fishing_cat_selection.dart
  ///
  /// In vi, this message translates to:
  /// **'Chuyến trước'**
  String get fishLastTrip;

  /// fishing_controls.dart
  ///
  /// In vi, this message translates to:
  /// **'Mồi huyền thoại: BẬT · Chạm để tắt'**
  String get fishLegendaryBaitOnTapTo;

  /// fishing_controls.dart
  ///
  /// In vi, this message translates to:
  /// **'Mồi huyền thoại: TẮT · Chạm để bật'**
  String get fishLegendaryBaitOffTapTo;

  /// fishing_controls.dart
  ///
  /// In vi, this message translates to:
  /// **'Giữ để kéo cá, thả để nới dây'**
  String get fishHoldToReelReleaseTo;

  /// fishing_controls.dart
  ///
  /// In vi, this message translates to:
  /// **'Giật cần'**
  String get fishStrike;

  /// fishing_controls.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang lưu cá'**
  String get fishSavingFishShort;

  /// fishing_controls.dart
  ///
  /// In vi, this message translates to:
  /// **'Lưu lại'**
  String get fishSaved;

  /// fishing_controls.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả câu tại đây'**
  String get fishFishHere;

  /// fishing_cabin_room.dart
  ///
  /// In vi, this message translates to:
  /// **'RƯƠNG KHO BÁU'**
  String get fishTreasureChest;

  /// fishing_cabin_room.dart
  ///
  /// In vi, this message translates to:
  /// **'Rương đầy lại sau {time}'**
  String fishChestRefillsIn(Object time);

  /// fishing_cabin_room.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã cho cá vào giỏ!'**
  String get fishFishAddedToBasket;

  /// fishing_cabin_room.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÓNG'**
  String get fishClose;

  /// fishing_cabin_room.dart
  ///
  /// In vi, this message translates to:
  /// **'NHẬN'**
  String get fishClaim;

  /// fishing_cabin_room.dart
  ///
  /// In vi, this message translates to:
  /// **'Ra ngoài thuyền'**
  String get fishGoOutside;

  /// fishing_cabin_room.dart
  ///
  /// In vi, this message translates to:
  /// **'KHOANG THUYỀN'**
  String get fishShipCabin;

  /// fishing_cabin_room.dart
  ///
  /// In vi, this message translates to:
  /// **'PHÒNG NGỦ'**
  String get fishBedroom;

  /// fishing_dialog_kit.dart
  ///
  /// In vi, this message translates to:
  /// **'{m} phút'**
  String fishMinutes(Object m);

  /// fishing_dialog_kit.dart
  ///
  /// In vi, this message translates to:
  /// **'{h} giờ'**
  String fishHours(Object h);

  /// fishing_dialog_kit.dart
  ///
  /// In vi, this message translates to:
  /// **'{h} giờ {m} phút'**
  String fishHoursMinutes(Object h, Object m);

  /// fishing_distance.dart
  ///
  /// In vi, this message translates to:
  /// **'Khoảng cách từ cá đến thuyền'**
  String get fishDistanceFromFishToBoat;

  /// fishing_distance.dart
  ///
  /// In vi, this message translates to:
  /// **'{percent} phần trăm'**
  String fishPercentLabel(Object percent);

  /// fishing_distance.dart
  ///
  /// In vi, this message translates to:
  /// **'THUYỀN'**
  String get fishBoat;

  /// fishing_distance.dart
  ///
  /// In vi, this message translates to:
  /// **'CÒN LẠI'**
  String get fishLeft;

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'VƯỢT QUA HANG!'**
  String get fishCaveCleared;

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'Kỷ lục mới!'**
  String get fishNewRecord;

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'Ngã {falls}'**
  String fishFalls(Object falls);

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'Rương tặng {count} cá, có cá đèn lồng!'**
  String fishChestGivesFishIncludingLanternfish(Object count);

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'Rương tặng {count} cá · 3 sao có cá đèn lồng'**
  String fishChestGivesFish3Stars(Object count);

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận quà hôm nay · Có quà lại sau {time}'**
  String fishGiftClaimedTodayNextGift(Object time);

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'3 sao: gom 22 cá vàng, ngã tối đa 1 lần'**
  String get fish3StarsCollect22Gold;

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'Kỷ lục: {stars} sao · {seconds} giây'**
  String fishCaveBest(Object stars, Object seconds);

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'RA NGOÀI'**
  String get fishExit;

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'Ra khỏi hang'**
  String get fishLeaveCave;

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'{section} {number}/{total}  ·  Cá vàng {gold}/{goldTotal}'**
  String fishCaveProgress(Object section, Object number, Object total,
      Object gold, Object goldTotal);

  /// fishing_cave_run.dart
  ///
  /// In vi, this message translates to:
  /// **'CHẠM ĐỂ CHẠY\nChạm để nhảy · chạm lần nữa trên không để nhảy đôi\nNé thạch nhũ, dơi, gờ đá sập · gom cá vàng để được 3 sao'**
  String get fishCaveStartHint;

  /// fishing_boat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhà thuyền'**
  String get fishBoathouse;

  /// fishing_boat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang dùng'**
  String get fishInUse;

  /// fishing_boat_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'Chọn'**
  String get fishChoose;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã bán {count} con · +{coins} xu'**
  String fishSoldCoins(Object count, Object coins);

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa bán được, thử lại nhé'**
  String get fishCouldNotSellTryAgain;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chợ cá nổi'**
  String get fishFloatingMarket;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Giỏ cá'**
  String get commonFishBasket;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm cá để bán 1 con'**
  String get fishTapFishToSell1;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Giỏ trống rồi, đi câu thêm cá rồi quay lại nhé!'**
  String get fishBasketIsEmptyGoCatch;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa có cá để bán'**
  String get fishNoFishToSell;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Bán hết được {sellAllCoins} xu'**
  String fishSellAllForCoins(Object sellAllCoins);

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá huyền thoại được giữ lại để hiến tế'**
  String get fishLegendaryFishAreKeptFor;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'BÁN HẾT · {sellAllCoins} XU'**
  String fishSellAllCoins(Object sellAllCoins);

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Bán 1 {label}, {price} xu, còn {left}'**
  String fishSell1CoinsLeft(Object label, Object price, Object left);

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'{label} · {price} xu/con'**
  String fishCoinsEach(Object label, Object price);

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐƠN HÀNG HÔM NAY'**
  String get fishTodayOrder;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'{price} xu/con'**
  String fishOrderCoinsEach(Object price);

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Bạn có {have} con'**
  String fishYouHave(Object have);

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa có trong giỏ'**
  String get fishNotInBasket;

  /// fishing_market_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Đổi đơn sau\n{time}'**
  String fishNewOrderIn(Object time);

  /// fishing_minimap.dart
  ///
  /// In vi, this message translates to:
  /// **' · Trong thuyền'**
  String get fishInBoat;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ: {text}{value}'**
  String fishQuest(Object text, Object value);

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá Làng'**
  String get fishVillageFish;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Chợ nổi'**
  String get fishMarket;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá hiếm'**
  String get fishRareFish;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Nước động'**
  String get fishActiveWater;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Tìm đền'**
  String get fishFindShrine;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Khám phá'**
  String get fishExplore;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Nguyệt quang'**
  String get commonMoonfish;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Rồng biển'**
  String get fishSeaDragon;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Hiến tế'**
  String get fishOffering;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Làng'**
  String get fishVillage;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Cửa biển'**
  String get fishRiverMouth;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Sông tre'**
  String get fishBambooRiver;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Mọi vùng nước'**
  String get fishAnyWater;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Vịnh đá → Hang biển'**
  String get fishRockyBaySeaCave;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Tất cả 7 vùng'**
  String get fishAll7Areas;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Hang biển · ban đêm'**
  String get fishSeaCaveNight;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Biển rộng'**
  String get fishOpenSea;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Đền Hang biển'**
  String get fishSeaCaveShrine;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Hành trình câu cá'**
  String get fishFishingJourney;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Thắp sáng đền trong Hang biển'**
  String get fishLightUpShrineInSea;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Chặng {stage} còn bí mật. Hoàn thành chặng trước để mở.'**
  String fishStageIsStillSecretFinish(Object stage);

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'CHẶNG {stage}'**
  String fishStage(Object stage);

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÃ XONG'**
  String get fishDone;

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'+{bait} mồi huyền thoại'**
  String fishLegendaryBaitReward(Object bait);

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận {text}'**
  String fishClaimed(Object text);

  /// fishing_quest_hud.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhận {reward}'**
  String fishClaimReward(Object reward);

  /// fishing_rod_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu được cần câu, hãy thử lại.'**
  String get fishCouldNotSaveRodTry;

  /// fishing_rod_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa mua được cần, hãy thử lại.'**
  String get fishCouldNotBuyRodTry;

  /// fishing_rod_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhà đổi cần câu'**
  String get fishRodShop;

  /// fishing_rod_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Mở khi tìm thấy đền Hang biển'**
  String get fishUnlocksWhenYouFindSea;

  /// fishing_rod_house.dart
  ///
  /// In vi, this message translates to:
  /// **'Mua · {price} xu'**
  String fishBuyCoins(Object price);

  /// fishing_shrine.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa dâng được cá, hãy thử lại.'**
  String get fishCouldNotOfferFishTry;

  /// fishing_shrine.dart
  ///
  /// In vi, this message translates to:
  /// **'Đền hiến tế Hang biển'**
  String get fishShrineTitle;

  /// fishing_shrine.dart
  ///
  /// In vi, this message translates to:
  /// **'NGHI LỄ HOÀN THÀNH'**
  String get fishRitualComplete;

  /// fishing_shrine.dart
  ///
  /// In vi, this message translates to:
  /// **'Dâng mỗi loài 1 con để thắp sáng tượng của nó'**
  String get fishOfferOneOfEachSpecies;

  /// fishing_shrine.dart
  ///
  /// In vi, this message translates to:
  /// **'Ba tượng thần đã thức tỉnh. Đền Hang biển tỏa sáng!'**
  String get fishThreeStatuesHaveAwakenedSea;

  /// fishing_shrine.dart
  ///
  /// In vi, this message translates to:
  /// **'{habitat} · ban đêm'**
  String fishHabitatNight(Object habitat);

  /// fishing_shrine.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã dâng'**
  String get fishOffered;

  /// fishing_shrine.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa có cá'**
  String get fishNoFishYet;

  /// fishing_shrine.dart
  ///
  /// In vi, this message translates to:
  /// **'Dâng 1 · Còn {stock}'**
  String fishOffer1Left(Object stock);

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'PHÒNG CHƠI'**
  String get fishRooms;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'Vào phòng'**
  String get fishJoinRoom;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã phòng'**
  String get fishEnterRoomCode;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'VÀO PHÒNG'**
  String get fishJoinRoomButton;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'PHÒNG CỦA TÔI'**
  String get fishMyRoom;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'Vào lại phòng gần nhất'**
  String get fishRejoinLastRoom;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'Vào lại {room}'**
  String fishRejoin(Object room);

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'Đảo hải đăng và thuyền cướp biển trong game'**
  String get fishLighthouseIslandAndPirateShip;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'MÃ PHÒNG CỦA BẠN'**
  String get fishYourRoomCode;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa có mã'**
  String get fishNoCodeYet;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'Lấy mã phòng'**
  String get fishGetRoomCode;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'Sao chép mã'**
  String get fishCopyCode;

  /// fishing_world_lobby.dart
  ///
  /// In vi, this message translates to:
  /// **'Sao chép link mời'**
  String get fishCopyInviteLink;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Ban đêm nhiều hơn'**
  String get fishMoreAtNight;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Cả ngày lẫn đêm'**
  String get fishDayAndNight;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'BỘ SƯU TẬP'**
  String get fishCollection;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Đóng bộ sưu tập'**
  String get fishCloseCollection;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá'**
  String get commonFish;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Đồ thất lạc'**
  String get fishLostItemShort;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhỏ nhắn, giật dây từng nhịp ngắn trong rễ đước.'**
  String get fishSmallTugsInShortBursts;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Mắt lồi ngộ nghĩnh, quẫy nhanh ở bãi bùn.'**
  String get fishGoggleEyedAndCuteDarts;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Thân đốm, kéo chậm nhưng rất lì trong vịnh đá.'**
  String get fishSpottedBodySlowButStubborn;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Vây vàng như cánh bướm, bơi lượn sát đá.'**
  String get fishFinsYellowAsButterflyWings;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Màu nhạt, mắt tiêu giảm. Thỉnh thoảng lặn sâu.'**
  String get fishPaleWithTinyEyesDives;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chấm sáng xanh trong hang, bơi theo vòng.'**
  String get fishGlowingBlueDotsInCave;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhanh nhẹn, hay giật dây liên tục.'**
  String get fishQuickTugsLineAgainAnd;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Hiền lành, hợp với người mới câu.'**
  String get fishGentleGoodForNewAnglers;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Khoẻ và lì, kéo chậm nhưng mạnh.'**
  String get fishStrongAndStubbornSlowBut;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Bọt nổi báo sắp lặn. Nới dây, chờ cá nổi mới kéo.'**
  String get fishRisingBubblesMeanDiveGive;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Lượn vòng. Vuốt ngược mũi tên để ghìm thuyền.'**
  String get fishSwimsInCirclesSwipeAgainst;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhỏ xíu mà lượn rất nhanh.'**
  String get fishTinyButVeryFast;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chỉ cắn câu ở Sông tre. Lùi ngược bất ngờ, nhớ nới dây.'**
  String get fishOnlyBitesOnBambooRiver;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chỉ cắn câu ở Biển rộng. Lao mạnh từng đợt, nhớ nới dây.'**
  String get fishOnlyBitesInOpenSea;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chỉ cắn câu ban đêm trong Hang biển. Kéo mạnh lúc cá sáng bạc.'**
  String get fishOnlyBitesAtNightIn;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá biển nhỏ, đi theo đàn và khá dễ câu.'**
  String get fishSmallSeaFishInSchools;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Nới dây lúc lao nhanh. Kéo khi cá dừng nghỉ.'**
  String get fishGiveSlackWhenItDashes;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Áo sọc cam trắng, lượn zíc zắc ở biển.'**
  String get fishOrangeAndWhiteStripesZigzags;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Phồng lên thì ngừng kéo. Xẹp xuống hãy thu dây.'**
  String get fishStopReelingWhenItPuffs;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Ai đó làm rơi khi lội suối.'**
  String get fishSomeoneDroppedItWadingStream;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã cũ nhưng vẫn còn nguyên đế.'**
  String get fishOldButSoleIsStill;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhớ nhặt rác giúp hồ sạch nhé.'**
  String get fishRememberToPickUpLitter;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhặt trên bãi cát của đảo, mỗi ngày 6 chiếc.'**
  String get fishPickedUpOnIslandBeach;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã câu ×{count}'**
  String fishCaught(Object count);

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'KỶ LỤC'**
  String get fishRecord;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa cân'**
  String get fishNotWeighed;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Khu vực'**
  String get fishArea;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Hay gặp'**
  String get fishOftenIn;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Hay cắn'**
  String get fishBites;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Sức kéo'**
  String get fishPull;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Tốc độ'**
  String get fishSpeed;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa câu được. Ghé khu vực này để tìm nhé!'**
  String get fishNotCaughtYetVisitThis;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Chưa câu được'**
  String get fishNotCaughtYet;

  /// fish_collection_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Giơ cá lên'**
  String get fishShowOffFish;

  /// FishingBoat.basket name
  ///
  /// In vi, this message translates to:
  /// **'Thúng chai'**
  String get fishBoatBasket;

  /// FishingBoat.basket effect
  ///
  /// In vi, this message translates to:
  /// **'Cá kéo trôi ít hơn 30%'**
  String get fishBoatBasketEffect;

  /// FishingBoat.paper name
  ///
  /// In vi, this message translates to:
  /// **'Thuyền giấy'**
  String get fishBoatPaper;

  /// FishingBoat.paper effect
  ///
  /// In vi, this message translates to:
  /// **'Chèo nhanh hơn 25%'**
  String get fishBoatPaperEffect;

  /// FishingBoat.swan name
  ///
  /// In vi, this message translates to:
  /// **'Thiên nga'**
  String get fishBoatSwan;

  /// FishingBoat.swan effect
  ///
  /// In vi, this message translates to:
  /// **'Thấy cá động xa hơn 50%'**
  String get fishBoatSwanEffect;

  /// FishingRod.classic name
  ///
  /// In vi, this message translates to:
  /// **'Cần máy'**
  String get fishRodClassic;

  /// FishingRod.classic effect
  ///
  /// In vi, this message translates to:
  /// **'Kéo cá nhanh hơn 10%'**
  String get fishRodClassicEffect;

  /// FishingRod.bamboo name
  ///
  /// In vi, this message translates to:
  /// **'Cần tre'**
  String get fishRodBamboo;

  /// FishingRod.bamboo effect
  ///
  /// In vi, this message translates to:
  /// **'Cá cắn câu sớm hơn 25%'**
  String get fishRodBambooEffect;

  /// FishingRod.lantern name
  ///
  /// In vi, this message translates to:
  /// **'Cần đèn lồng'**
  String get fishRodLantern;

  /// FishingRod.lantern effect
  ///
  /// In vi, this message translates to:
  /// **'Cá đêm ×1,5 khi trời tối'**
  String get fishRodLanternEffect;

  /// Fishing region name (village)
  ///
  /// In vi, this message translates to:
  /// **'Làng'**
  String get fishRegionVillage;

  /// Fishing region name (bamboo)
  ///
  /// In vi, this message translates to:
  /// **'Sông tre'**
  String get fishRegionBamboo;

  /// Fishing region name (mangrove)
  ///
  /// In vi, this message translates to:
  /// **'Rừng ngập mặn'**
  String get fishRegionMangrove;

  /// Fishing region name (coast)
  ///
  /// In vi, this message translates to:
  /// **'Cửa biển'**
  String get fishRegionCoast;

  /// Fishing region name (rockyBay)
  ///
  /// In vi, this message translates to:
  /// **'Vịnh đá'**
  String get fishRegionRockyBay;

  /// Fishing region name (openSea)
  ///
  /// In vi, this message translates to:
  /// **'Biển rộng'**
  String get fishRegionOpenSea;

  /// Fishing region name (cave)
  ///
  /// In vi, this message translates to:
  /// **'Hang biển'**
  String get fishRegionCave;

  /// Fishing quest title (villageFish)
  ///
  /// In vi, this message translates to:
  /// **'Câu 3 con cá ở Làng'**
  String get fishQuestVillageFish;

  /// Fishing quest hint (villageFish)
  ///
  /// In vi, this message translates to:
  /// **'Bấm nước để chèo, bấm cần câu để thả câu.'**
  String get fishQuestVillageFishHint;

  /// Fishing quest title (bambooRare)
  ///
  /// In vi, this message translates to:
  /// **'Câu 1 cá hiếm ở Sông tre'**
  String get fishQuestBambooRare;

  /// Fishing quest hint (bambooRare)
  ///
  /// In vi, this message translates to:
  /// **'Chèo tới Sông tre, thử câu cá trê, koi hoặc cá vàng rồi tiếp tục khám phá.'**
  String get fishQuestBambooRareHint;

  /// Fishing quest title (activeWater)
  ///
  /// In vi, this message translates to:
  /// **'Câu ở chỗ nước có cá động'**
  String get fishQuestActiveWater;

  /// Fishing quest hint (activeWater)
  ///
  /// In vi, this message translates to:
  /// **'Đi tiếp đến Rừng ngập mặn, tìm nước sủi bọt hoặc cá quẫy. Điểm cá động ở vùng khác cũng được tính.'**
  String get fishQuestActiveWaterHint;

  /// Fishing quest title (sell)
  ///
  /// In vi, this message translates to:
  /// **'Bán cá ở chợ cá nổi'**
  String get fishQuestSell;

  /// Fishing quest hint (sell)
  ///
  /// In vi, this message translates to:
  /// **'Đi tiếp ra Cửa biển. Bấm chợ nổi để bán cá lấy xu.'**
  String get fishQuestSellHint;

  /// Fishing quest title (findShrine)
  ///
  /// In vi, this message translates to:
  /// **'Tìm đền trong Hang biển'**
  String get fishQuestFindShrine;

  /// Fishing quest hint (findShrine)
  ///
  /// In vi, this message translates to:
  /// **'Hang nằm ở bờ trên Vịnh đá. Chèo vào cửa hang.'**
  String get fishQuestFindShrineHint;

  /// Fishing quest title (exploreWorld)
  ///
  /// In vi, this message translates to:
  /// **'Khám phá đủ 7 vùng'**
  String get fishQuestExploreWorld;

  /// Fishing quest hint (exploreWorld)
  ///
  /// In vi, this message translates to:
  /// **'Ghé đủ các vùng trên bản đồ, gồm cả Hang biển và Biển rộng. Sau đó bắt đầu tìm 3 cá huyền thoại để hiến tế.'**
  String get fishQuestExploreWorldHint;

  /// Fishing quest title (nessie)
  ///
  /// In vi, this message translates to:
  /// **'Câu được Mèo Nessie'**
  String get fishQuestNessie;

  /// Fishing quest hint (nessie)
  ///
  /// In vi, this message translates to:
  /// **'Nessie chỉ cắn câu ở Sông tre. Mồi huyền thoại giúp dễ gặp hơn; câu hụt nhiều lần ở đó chắc chắn sẽ gặp.'**
  String get fishQuestNessieHint;

  /// Fishing quest title (moonfish)
  ///
  /// In vi, this message translates to:
  /// **'Câu cá nguyệt quang'**
  String get fishQuestMoonfish;

  /// Fishing quest hint (moonfish)
  ///
  /// In vi, this message translates to:
  /// **'Chỉ cắn câu ban đêm trong Hang biển. Khi kéo, nới dây lúc cá lặn và kéo mạnh lúc cá sáng bạc.'**
  String get fishQuestMoonfishHint;

  /// Fishing quest title (seaDragon)
  ///
  /// In vi, this message translates to:
  /// **'Câu Rồng biển'**
  String get fishQuestSeaDragon;

  /// Fishing quest hint (seaDragon)
  ///
  /// In vi, this message translates to:
  /// **'Chỉ cắn câu ở Biển rộng. Mồi huyền thoại giúp dễ gặp hơn; khi kéo, nới dây lúc rồng lao.'**
  String get fishQuestSeaDragonHint;

  /// Fishing quest title (shrine)
  ///
  /// In vi, this message translates to:
  /// **'Hiến đủ 3 loài huyền thoại'**
  String get fishQuestShrine;

  /// Fishing quest hint (shrine)
  ///
  /// In vi, this message translates to:
  /// **'Mang 3 cá huyền thoại tới đền trong Hang biển.'**
  String get fishQuestShrineHint;

  /// Part of the day in the fishing HUD
  ///
  /// In vi, this message translates to:
  /// **'Đêm khuya'**
  String get fishDayPartNight;

  /// Part of the day in the fishing HUD
  ///
  /// In vi, this message translates to:
  /// **'Bình minh'**
  String get fishDayPartDawn;

  /// Part of the day in the fishing HUD
  ///
  /// In vi, this message translates to:
  /// **'Buổi sáng'**
  String get fishDayPartMorning;

  /// Part of the day in the fishing HUD
  ///
  /// In vi, this message translates to:
  /// **'Buổi trưa'**
  String get fishDayPartNoon;

  /// Part of the day in the fishing HUD
  ///
  /// In vi, this message translates to:
  /// **'Buổi chiều'**
  String get fishDayPartAfternoon;

  /// Part of the day in the fishing HUD
  ///
  /// In vi, this message translates to:
  /// **'Hoàng hôn'**
  String get fishDayPartSunset;

  /// Part of the day in the fishing HUD
  ///
  /// In vi, this message translates to:
  /// **'Buổi tối'**
  String get fishDayPartEvening;

  /// Two-cat chat sticker 0
  ///
  /// In vi, this message translates to:
  /// **'Đập tay'**
  String get fishInteract1;

  /// Two-cat chat sticker 1
  ///
  /// In vi, this message translates to:
  /// **'Ôm'**
  String get fishInteract2;

  /// Two-cat chat sticker 2
  ///
  /// In vi, this message translates to:
  /// **'Chia cá'**
  String get fishInteract3;

  /// Two-cat chat sticker 3
  ///
  /// In vi, this message translates to:
  /// **'Cọ má'**
  String get fishInteract4;

  /// Two-cat chat sticker 4
  ///
  /// In vi, this message translates to:
  /// **'Tựa vai'**
  String get fishInteract5;

  /// orange chat sticker 0
  ///
  /// In vi, this message translates to:
  /// **'Liếm mép'**
  String get fishEmoteOrange1;

  /// orange chat sticker 1
  ///
  /// In vi, this message translates to:
  /// **'Thèm cá'**
  String get fishEmoteOrange2;

  /// orange chat sticker 2
  ///
  /// In vi, this message translates to:
  /// **'No căng bụng'**
  String get fishEmoteOrange3;

  /// orange chat sticker 3
  ///
  /// In vi, this message translates to:
  /// **'Ngủ khò'**
  String get fishEmoteOrange4;

  /// orange chat sticker 4
  ///
  /// In vi, this message translates to:
  /// **'Nháy mắt'**
  String get fishEmoteOrange5;

  /// orange chat sticker 5
  ///
  /// In vi, this message translates to:
  /// **'Gặm cá'**
  String get fishEmoteOrange6;

  /// orange chat sticker 6
  ///
  /// In vi, this message translates to:
  /// **'Đói quá'**
  String get fishEmoteOrange7;

  /// orange chat sticker 7
  ///
  /// In vi, this message translates to:
  /// **'Chào nha'**
  String get fishEmoteOrange8;

  /// black chat sticker 0
  ///
  /// In vi, this message translates to:
  /// **'Ẩn mình'**
  String get fishEmoteBlack1;

  /// black chat sticker 1
  ///
  /// In vi, this message translates to:
  /// **'Hứ'**
  String get fishEmoteBlack2;

  /// black chat sticker 2
  ///
  /// In vi, this message translates to:
  /// **'Bí ẩn'**
  String get fishEmoteBlack3;

  /// black chat sticker 3
  ///
  /// In vi, this message translates to:
  /// **'Lén nhìn'**
  String get fishEmoteBlack4;

  /// black chat sticker 4
  ///
  /// In vi, this message translates to:
  /// **'Ngại đỏ mặt'**
  String get fishEmoteBlack5;

  /// black chat sticker 5
  ///
  /// In vi, this message translates to:
  /// **'Giật mình'**
  String get fishEmoteBlack6;

  /// black chat sticker 6
  ///
  /// In vi, this message translates to:
  /// **'Che mặt'**
  String get fishEmoteBlack7;

  /// black chat sticker 7
  ///
  /// In vi, this message translates to:
  /// **'Ngáp'**
  String get fishEmoteBlack8;

  /// himalaya chat sticker 0
  ///
  /// In vi, this message translates to:
  /// **'Xấu hổ'**
  String get fishEmoteHimalaya1;

  /// himalaya chat sticker 1
  ///
  /// In vi, this message translates to:
  /// **'Hết hồn'**
  String get fishEmoteHimalaya2;

  /// himalaya chat sticker 2
  ///
  /// In vi, this message translates to:
  /// **'Rưng rưng'**
  String get fishEmoteHimalaya3;

  /// himalaya chat sticker 3
  ///
  /// In vi, this message translates to:
  /// **'Rụt rè chào'**
  String get fishEmoteHimalaya4;

  /// himalaya chat sticker 4
  ///
  /// In vi, this message translates to:
  /// **'Ôm gối'**
  String get fishEmoteHimalaya5;

  /// himalaya chat sticker 5
  ///
  /// In vi, this message translates to:
  /// **'Trốn tuyết'**
  String get fishEmoteHimalaya6;

  /// himalaya chat sticker 6
  ///
  /// In vi, this message translates to:
  /// **'Phù'**
  String get fishEmoteHimalaya7;

  /// himalaya chat sticker 7
  ///
  /// In vi, this message translates to:
  /// **'Bẽn lẽn'**
  String get fishEmoteHimalaya8;

  /// scottish chat sticker 0
  ///
  /// In vi, this message translates to:
  /// **'Chê'**
  String get fishEmoteScottish1;

  /// scottish chat sticker 1
  ///
  /// In vi, this message translates to:
  /// **'Ta đây'**
  String get fishEmoteScottish2;

  /// scottish chat sticker 2
  ///
  /// In vi, this message translates to:
  /// **'Uống trà'**
  String get fishEmoteScottish3;

  /// scottish chat sticker 3
  ///
  /// In vi, this message translates to:
  /// **'Được đấy'**
  String get fishEmoteScottish4;

  /// scottish chat sticker 4
  ///
  /// In vi, this message translates to:
  /// **'Ngầu'**
  String get fishEmoteScottish5;

  /// scottish chat sticker 5
  ///
  /// In vi, this message translates to:
  /// **'Cạn lời'**
  String get fishEmoteScottish6;

  /// scottish chat sticker 6
  ///
  /// In vi, this message translates to:
  /// **'Cục bột'**
  String get fishEmoteScottish7;

  /// scottish chat sticker 7
  ///
  /// In vi, this message translates to:
  /// **'Dỗi'**
  String get fishEmoteScottish8;

  /// calico chat sticker 0
  ///
  /// In vi, this message translates to:
  /// **'Lè lưỡi'**
  String get fishEmoteCalico1;

  /// calico chat sticker 1
  ///
  /// In vi, this message translates to:
  /// **'Cười lăn'**
  String get fishEmoteCalico2;

  /// calico chat sticker 2
  ///
  /// In vi, this message translates to:
  /// **'Vồ len'**
  String get fishEmoteCalico3;

  /// calico chat sticker 3
  ///
  /// In vi, this message translates to:
  /// **'Nhảy cẫng'**
  String get fishEmoteCalico4;

  /// calico chat sticker 4
  ///
  /// In vi, this message translates to:
  /// **'Chữ V'**
  String get fishEmoteCalico5;

  /// calico chat sticker 5
  ///
  /// In vi, this message translates to:
  /// **'Mắt sao'**
  String get fishEmoteCalico6;

  /// calico chat sticker 6
  ///
  /// In vi, this message translates to:
  /// **'Bleh'**
  String get fishEmoteCalico7;

  /// calico chat sticker 7
  ///
  /// In vi, this message translates to:
  /// **'Tung tim'**
  String get fishEmoteCalico8;

  /// Fish species name (perch)
  ///
  /// In vi, this message translates to:
  /// **'Cá rô'**
  String get fishSpeciesPerch;

  /// Fish species name (tilapia)
  ///
  /// In vi, this message translates to:
  /// **'Cá rô phi'**
  String get fishSpeciesTilapia;

  /// Fish species name (carp)
  ///
  /// In vi, this message translates to:
  /// **'Cá chép'**
  String get fishSpeciesCarp;

  /// Fish species name (catfish)
  ///
  /// In vi, this message translates to:
  /// **'Cá trê'**
  String get fishSpeciesCatfish;

  /// Fish species name (koi)
  ///
  /// In vi, this message translates to:
  /// **'Cá koi'**
  String get fishSpeciesKoi;

  /// Fish species name (goldfish)
  ///
  /// In vi, this message translates to:
  /// **'Cá vàng'**
  String get fishSpeciesGoldfish;

  /// Fish species name (catMew)
  ///
  /// In vi, this message translates to:
  /// **'Mèo Nessie'**
  String get fishSpeciesCatMew;

  /// Fish species name (sardine)
  ///
  /// In vi, this message translates to:
  /// **'Cá mòi'**
  String get fishSpeciesSardine;

  /// Fish species name (mackerel)
  ///
  /// In vi, this message translates to:
  /// **'Cá thu'**
  String get fishSpeciesMackerel;

  /// Fish species name (clownfish)
  ///
  /// In vi, this message translates to:
  /// **'Cá hề'**
  String get fishSpeciesClownfish;

  /// Fish species name (pufferfish)
  ///
  /// In vi, this message translates to:
  /// **'Cá nóc'**
  String get fishSpeciesPufferfish;

  /// Fish species name (flipFlop)
  ///
  /// In vi, this message translates to:
  /// **'Dép tông'**
  String get fishSpeciesFlipFlop;

  /// Fish species name (oldBoot)
  ///
  /// In vi, this message translates to:
  /// **'Ủng cũ'**
  String get fishSpeciesOldBoot;

  /// Fish species name (tinCan)
  ///
  /// In vi, this message translates to:
  /// **'Lon rỗng'**
  String get fishSpeciesTinCan;

  /// Fish species name (goby)
  ///
  /// In vi, this message translates to:
  /// **'Cá bống'**
  String get fishSpeciesGoby;

  /// Fish species name (mudskipper)
  ///
  /// In vi, this message translates to:
  /// **'Cá thòi lòi'**
  String get fishSpeciesMudskipper;

  /// Fish species name (grouper)
  ///
  /// In vi, this message translates to:
  /// **'Cá mú'**
  String get fishSpeciesGrouper;

  /// Fish species name (butterflyfish)
  ///
  /// In vi, this message translates to:
  /// **'Cá bướm'**
  String get fishSpeciesButterflyfish;

  /// Fish species name (cavefish)
  ///
  /// In vi, this message translates to:
  /// **'Cá hang mù'**
  String get fishSpeciesCavefish;

  /// Fish species name (lanternfish)
  ///
  /// In vi, this message translates to:
  /// **'Cá đèn lồng'**
  String get fishSpeciesLanternfish;

  /// Fish species name (seaDragon)
  ///
  /// In vi, this message translates to:
  /// **'Cá rồng biển'**
  String get fishSpeciesSeaDragon;

  /// Fish species name (moonfish)
  ///
  /// In vi, this message translates to:
  /// **'Cá nguyệt quang'**
  String get fishSpeciesMoonfish;

  /// Fish species name (seashell)
  ///
  /// In vi, this message translates to:
  /// **'Vỏ sò'**
  String get fishSpeciesSeashell;

  /// Fish rarity label
  ///
  /// In vi, this message translates to:
  /// **'Phổ biến'**
  String get fishRarityCommon;

  /// Fish rarity label
  ///
  /// In vi, this message translates to:
  /// **'Hiếm'**
  String get fishRarityRare;

  /// Fish rarity label
  ///
  /// In vi, this message translates to:
  /// **'Quý'**
  String get fishRarityPrecious;

  /// Fish rarity label
  ///
  /// In vi, this message translates to:
  /// **'Cực hiếm'**
  String get fishRarityVeryRare;

  /// Fish rarity label
  ///
  /// In vi, this message translates to:
  /// **'Huyền thoại'**
  String get fishRarityLegendary;

  /// Fish rarity label
  ///
  /// In vi, this message translates to:
  /// **'Đồ thất lạc'**
  String get fishRarityJunk;

  /// Fish habitat
  ///
  /// In vi, this message translates to:
  /// **'Làng / Biển'**
  String get fishHabitatVillageSea;

  /// Fish habitat
  ///
  /// In vi, this message translates to:
  /// **'Mọi vùng nước'**
  String get fishHabitatAnyWater;

  /// Fish habitat
  ///
  /// In vi, this message translates to:
  /// **'Bãi cát trên đảo'**
  String get fishHabitatIslandBeach;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo trong lồng nán lại 6 giây'**
  String get nightCatsInCagesLingerFor;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo ngừng đổi bụi 6 giây'**
  String get nightCatsStopSwitchingBushesFor;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Mọi bè đứng yên 6 giây'**
  String get nightAllRaftsStopFor6;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Tàu đang dừng giữ cửa mở 6 giây'**
  String get nightStoppedTrainKeepsItsDoors;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo trong thùng nằm yên 6 giây'**
  String get nightCatsInMachineLieStill;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Đóng hụt không làm mèo hoảng 8 giây'**
  String get nightHelperCalmCages;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm trúng hay lùa hụt không bị phạt 8 giây'**
  String get nightHittingCatOrMissingHerd;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Bè đâm đá hay va nhau chỉ dừng lại 8 giây'**
  String get nightRaftsHittingRocksOrEach;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo không né càng, không quẫy rơi 8 giây'**
  String get nightHelperCalmClaw;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo ra vạch nhanh gấp đôi, sai toa đứng chờ 8 giây'**
  String get nightCatsWalkToLinesTwice;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Cửa sổ chốt lồng hao chậm một nửa 10 giây'**
  String get nightCageLockWindowDrainsAt;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo đổi bụi chậm một nửa 10 giây'**
  String get nightCatsSwitchBushesAtHalf;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Dòng nước chảy chậm một nửa 10 giây'**
  String get nightWaterFlowsAtHalfSpeed;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Tàu đang dừng đóng cửa chậm một nửa 10 giây'**
  String get nightStoppedTrainClosesItsDoors;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Tầm gắp rộng thêm 50% trong 10 giây'**
  String get nightGrabRange50WiderFor;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Chốt được khi mèo đã vào 70% trong 10 giây'**
  String get nightLockWhenCatIs70;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Bụi có mèo rung lên trong 10 giây'**
  String get nightBushesWithCatsShakeFor;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Bến nào cũng nhận mọi màu 10 giây'**
  String get nightEveryDockAcceptsEveryColour;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Gắp đâu chắc đó, mèo không rơi 10 giây'**
  String get nightEveryGrabHoldsCatsDon;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'Toa nào cũng nhận mọi giống 10 giây'**
  String get nightEveryCarAcceptsEveryBreed;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'2 mèo tin mồi, vào lồng nán thêm 2 giây'**
  String get night2CatsTrustBaitAnd;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'2 mèo nhích 1 bụi về phía giỏ'**
  String get night2CatsMove1Bush;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'2 bè tự chuyển sang luồng bến đúng màu'**
  String get night2RaftsSwitchToLane;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'2 mèo tự đi về sát miệng thả'**
  String get night2CatsWalkRightUp;

  /// night_helpers.dart
  ///
  /// In vi, this message translates to:
  /// **'2 mèo đang chờ tự ra đúng vạch toa'**
  String get night2WaitingCatsWalkTo;

  /// night_card_effects.dart
  ///
  /// In vi, this message translates to:
  /// **'Cứu đúng nhịp · +{reward} Nguyệt quang'**
  String nightRescueRhythmMoonlight(Object reward);

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Bấc dài để giữ nhiều đèn sáng cùng lúc.'**
  String get nightPairWithLongWickTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Lăng kính: đốm trăng vẫn tạo giao sáng.'**
  String get nightPairWithPrismMoonSpots;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Đèn sáng để mở rộng góc nghỉ.'**
  String get nightPairWithBrightLanternTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Đèn nối tiếp để bù số đèn ít.'**
  String get nightPairWithLanternRelayTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Cá thơm để mèo tới cá xe thả nhanh hơn.'**
  String get nightPairWithFragrantFishSo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Bánh xe bọc vải để giảm thêm ồn.'**
  String get nightPairWithClothWheelsTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Chuông tan chợ để cứu và giảm ồn lâu hơn.'**
  String get nightPairWithClosingBellTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Cứu đúng nhịp để vừa giảm ồn vừa kiếm thêm.'**
  String get nightPairWithRescueRhythmTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Mâm cá chung để đón mèo từ hai phía.'**
  String get nightPairWithSharedFishPlatter;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Ván rộng để mèo qua cầu dễ hơn.'**
  String get nightPairWithWidePlanksSo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Cá dự trữ: hoàn cá chưa ai nhận, không hoàn phần đã ăn.'**
  String get nightPairWithFishReserveUnclaimed;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Chuông đèn: lần tự mở lại có nhịp chuông.'**
  String get nightPairWithLanternBellAuto;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Trợ thủ hăng hái để dùng kỹ năng thường xuyên.'**
  String get nightPairWithEagerHelpersTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá miễn phí và cá đã có mèo nhận không được hoàn.'**
  String get nightFreeFishAndFishAlready;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Vòng tay ấm kéo dài cửa sổ nối chuỗi thêm 2s/cấp.'**
  String get nightWarmHugExtendsChainWindow;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Cá thơm để bắt đầu đêm nhanh hơn.'**
  String get nightPairWithFragrantFishTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Cá thơm để tăng tầm lan tỏa 35%/cấp.'**
  String get nightPairFragrantSpread;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép trợ thủ mèo đen để hạn chế mèo gần giật mình.'**
  String get nightPairWithBlackCatHelper;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Dây giật chung để canh nhiều ngăn cùng lúc.'**
  String get nightPairWithSharedTriggerTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Cá thơm để bù thời gian dẫn mèo vào lồng.'**
  String get nightPairFragrantCages;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Mồi sâu để hai mèo cùng ở trong cửa sổ chốt.'**
  String get nightPairWithDeepBaitSo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Lau lặng gió để lần theo từng bước dễ hơn.'**
  String get nightPairWithStillReedsTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Cá thơm để dụ mèo vào bụi đã chọn.'**
  String get nightPairFragrantBushes;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép trợ thủ mèo đen để lùa mèo an toàn hơn.'**
  String get nightPairBlackCatHerding;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Chuông đèn: lần tìm thấy đầu tiên kích hoạt chuông.'**
  String get nightPairWithLanternBellFirst;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Đá ngầm để đi đường ngắn mạo hiểm.'**
  String get nightPairWithHiddenRocksTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Cá thơm và cá neo bè để có thêm thời gian bẻ cửa.'**
  String get nightPairWithFragrantFishAnd;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Dây kéo bến: bè cạnh bến chung cũng được kéo vào.'**
  String get nightPairWithDockRopeRafts;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Bến chung để luồng giữa và hai bên dễ cập bến.'**
  String get nightPairWithSharedDockSo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Nhân viên ga để kịp xếp nhiều mèo mỗi chuyến.'**
  String get nightPairWithStationPorterTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Toa chung để mèo tới muộn vẫn kịp lên tàu.'**
  String get nightPairWithSharedCarSo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo khó xếp có thể đưa vào toa giữa.'**
  String get nightHardToSortCatsCan;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Còi báo sớm để đổi vạch nhiều lần trước khi tàu tới.'**
  String get nightPairWithEarlyWhistleTo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Càng rộng: ngắm dễ mà gắp vẫn chắc.'**
  String get nightPairWithWideClawEasy;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Gắp đôi để tầm rộng bắt được hai mèo.'**
  String get nightPairWithDoubleGrabSo;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép Cá để gom mèo rồi gắp liên tục.'**
  String get nightPairWithFishToGather;

  /// night_cards.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả cá cho mèo tụ lại rồi gắp một lần hai con.'**
  String get nightDropFishSoCatsBunch;

  /// night_relic_effects.dart
  ///
  /// In vi, this message translates to:
  /// **'Chuông đèn'**
  String get nightLanternBell;

  /// night_relic_effects.dart
  ///
  /// In vi, this message translates to:
  /// **'Liên hoàn x{chain}'**
  String nightChainX(Object chain);

  /// night_relic_effects.dart
  ///
  /// In vi, this message translates to:
  /// **'Lăng kính · +{reward} Nguyệt quang'**
  String nightPrismMoonlight(Object reward);

  /// night_relic_effects.dart
  ///
  /// In vi, this message translates to:
  /// **'Túi trăng · trợ thủ hồi nhanh {seconds}s'**
  String nightMoonPouchBanner(Object seconds);

  /// night_relic_effects.dart
  ///
  /// In vi, this message translates to:
  /// **'{relicName} · giúp {helped} mèo'**
  String nightHelpedCats(Object relicName, Object helped);

  /// night_relic_effects.dart
  ///
  /// In vi, this message translates to:
  /// **'{relicName} · {count} mèo tiến 1 bước'**
  String nightRelicCatsStep(Object relicName, Object count);

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'+2s dư sáng'**
  String get night2sAfterglow;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'+1 mèo nhận chuông, +20% tầm'**
  String get night1CatHearsBell20;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'+1s hồi trợ thủ mỗi nhịp'**
  String get night1sHelperRechargePerBeat;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'+2s cửa sổ nối chuỗi'**
  String get night2sChainWindow;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'+1 Nguyệt quang mỗi lần cứu ở giao sáng'**
  String get night1MoonlightPerRescueAt;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Đèn tắt còn sáng thêm'**
  String get nightLanternsGlowWhileAfterGoing;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Yên tĩnh sau xe lâu hơn'**
  String get nightQuietAfterCartsLastsLonger;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Cầu thu lại còn sáng thêm'**
  String get nightRetractedBridgesGlowWhileLonger;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo nán trong lồng lâu hơn'**
  String get nightCatsLingerInCagesLonger;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Vết chân hiện lâu hơn'**
  String get nightPawPrintsStayVisibleLonger;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá neo bè lâu hơn'**
  String get nightRaftAnchorFishLastsLonger;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Tàu dừng ga lâu hơn'**
  String get nightTrainsStayAtPlatformLonger;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá giữ mèo tụ lâu hơn'**
  String get nightFishKeepsCatsGatheredLonger;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'{control}: mèo nhích về giỏ'**
  String nightCatsEdgeTowardsBasket(Object control);

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'{control}: giữ bè gần 2s'**
  String nightHoldNearbyRafts2s(Object control);

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'{control}: mèo tự ra vạch'**
  String nightCatsWalkToTheirLine(Object control);

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'{control}: mèo gần nằm yên'**
  String nightNearbyCatsLieStill(Object control);

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'{control}: mèo gần tin mồi'**
  String nightNearbyCatsTrustBait(Object control);

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'{control}: mèo gần tiến bước'**
  String nightNearbyCatsMoveStep(Object control);

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'{control}: trợ thủ hồi 2s'**
  String nightHelpersRecharge2s(Object control);

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Cứu liên tiếp: giúp mèo gần'**
  String get nightChainRescuesHelpNearbyCats;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Cứu ở giao trăng và {light}: +3'**
  String nightRescueWhereMoonMeets3(Object light);

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Dư sáng vẫn nối chuỗi Bùa và giao sáng Lăng kính.'**
  String get nightAfterglowStillChainsCharmAnd;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Túi trăng: cùng kích hoạt ở lần dùng đầu tiên.'**
  String get nightMoonPouchTriggersTogetherOn;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Chuông đèn: vừa tiến bước vừa hồi trợ thủ.'**
  String get nightLanternBellMovesCatsStep;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Lăng kính: chuỗi từ 3 thưởng thêm 2 Nguyệt quang.'**
  String get nightPrismChainsOf3Give;

  /// night_relics.dart
  ///
  /// In vi, this message translates to:
  /// **'Bùa liên hoàn: chuỗi từ 3 thưởng thêm 2 Nguyệt quang.'**
  String get nightChainCharmChainsOf3;

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhịp {pace}: {description}'**
  String nightArrivalRule(Object pace, Object description);

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo trong vùng sáng ngoan hơn, chờ bế lâu gấp đôi'**
  String get nightCatsInLightBehaveBetter;

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Mây dày: trăng bị che lâu hơn'**
  String get nightThickCloudsMoonStaysCovered;

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Các ổ dời chỗ sau mỗi {seconds} giây'**
  String nightBedsMoveEvery(Object seconds);

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Chỉ có {fishCount} cá mồi cả đêm'**
  String nightOnlyBaitFishAllNight(Object fishCount);

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Con mèo cuối cùng là mèo trùm'**
  String get nightLastCatIsBossCat;

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Mây dày'**
  String get nightThickClouds;

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Ổ dời chỗ'**
  String get nightMovingBeds;

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'{fishCount} cá'**
  String nightFish(Object fishCount);

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã tới đủ mèo'**
  String get nightAllCatsHaveArrived;

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Đợt tới chờ chỗ'**
  String get nightNextWaveWaitsForSpace;

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'Đợt tới: {seconds}s'**
  String nightNextWaveIn(Object seconds);

  /// night_game.dart
  ///
  /// In vi, this message translates to:
  /// **'TRỜI SÁNG MẤT RỒI!'**
  String get nightDaybreakAlready;

  /// claw_machine_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'THẢ'**
  String get nightDrop;

  /// claw_machine_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Gắp giữa người: càng hạ lệch thì mèo dễ tuột giữa chừng'**
  String get nightGrabMiddleIfClawLands;

  /// claw_machine_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Tính nết: mèo đen né càng, tam thể quẫy dễ rơi'**
  String get nightTemperBlackCatsDodgeClaw;

  /// claw_machine_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Càng lắc: càng đung đưa khi hạ'**
  String get nightSwingingClawClawSwaysAs;

  /// claw_machine_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo nhanh: mèo trong thùng đi nhanh hơn'**
  String get nightFastCatsCatsInMachine;

  /// claw_machine_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả cá vào trong thùng máy'**
  String get nightDropFishInsideMachine;

  /// claw_machine_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Gắp trượt!'**
  String get nightMissedGrab;

  /// claw_machine_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo tuột khỏi càng! Ngắm vào giữa người mèo'**
  String get nightCatSlippedOutOfClaw;

  /// claw_machine_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Gắp được đồ chơi! +1 Nguyệt quang'**
  String get nightGrabbedToy1Moonlight;

  /// night_market_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Ra hiệu xe: chạm xe đẩy để nó đi nhẹ; chạm khi biển báo còn sáng thì xe đi êm hẳn'**
  String get nightSignalCartTapCartTo;

  /// night_market_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Yên tĩnh sau xe: mèo ngoan, độ ồn giảm nhanh'**
  String get nightQuietAfterCartCatsBehave;

  /// night_market_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Xe chở cá: cá chưa ai nhận ven đường được chở đi'**
  String get nightFishCartUnclaimedFishBy;

  /// night_market_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Xe sẽ đi êm hẳn'**
  String get nightCartWillGoFullySilent;

  /// night_market_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Xe đi nhẹ lại'**
  String get nightCartGoesBitQuieter;

  /// harbor_flow_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Bến cùng màu: bè chỉ cập bến có màu giống cờ mèo'**
  String get nightMatchingDocksRaftsOnlyDock;

  /// harbor_flow_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Cá neo bè: thả cá lên bè để giữ bè {seconds}s'**
  String nightRaftAnchorFishDropFish(Object seconds);

  /// harbor_flow_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Cửa nối cột: một cửa đổi hướng cả cột'**
  String get nightLinkedGatesOneGateTurns;

  /// harbor_flow_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Va bè: hai bè đi sát nhau cùng quay lại'**
  String get nightRaftCollisionsTwoRaftsThat;

  /// harbor_flow_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả cá lên một chiếc bè'**
  String get nightDropFishOntoRaft;

  /// harbor_flow_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Bến {dock} đổi sang {breed}'**
  String nightDockSwitchedTo(Object dock, Object breed);

  /// harbor_flow_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhầm bến! Bè phải về bến cùng màu'**
  String get nightWrongDockRaftsMustReach;

  /// harbor_flow_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Hai bè va nhau! Quay lại bến xuất phát'**
  String get nightTwoRaftsCollidedBackTo;

  /// harbor_flow_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Bè lạc luồng! Quay lại bến xuất phát'**
  String get nightRaftDriftedOffCourseBack;

  /// moonlit_yard_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Vùng sáng: mèo ngoan, không giở chiêu'**
  String get nightLitZoneCatsBehaveAnd;

  /// moonlit_yard_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Đốm trăng: đốm xanh còn sáng sau khi vệt trăng qua'**
  String get nightMoonSpotsBlueSpotStays;

  /// moonlit_yard_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Đèn nối tiếp: bật đèn nối giờ cho đèn gần nhất'**
  String get nightLanternRelayLightingLanternAdds;

  /// moonlit_yard_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Đèn đang nguội, chờ một chút'**
  String get nightLanternIsCoolingDownWait;

  /// night_station_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Biển toa: mèo chỉ lên toa có biển cùng màu vòng chân'**
  String get nightCarSignsCatsOnlyBoard;

  /// night_station_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Xếp vạch: chạm mèo rồi chạm vạch toa'**
  String get nightLineUpTapCatThen;

  /// night_station_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Biển muộn: biển chỉ hiện khi tàu vào ga'**
  String get nightLateSignsSignsOnlyAppear;

  /// night_station_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Dừng ngắn: tàu đứng ga ít hơn'**
  String get nightShortStopsTrainStaysAt;

  /// night_station_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Tàu dày: chuyến sau tới sớm hơn'**
  String get nightBusyLineNextTrainComes;

  /// night_station_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả cá vào vạch trống để gọi mèo đang chờ'**
  String get nightDropFishOnEmptyLine;

  /// night_station_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Sai toa! {breed} quay lại ghế chờ'**
  String nightWrongCarGoesBackTo(Object breed);

  /// rooftop_bridges_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Ba mái: mèo xuất hiện ở cả ba mái'**
  String get nightThreeRoofsCatsAppearOn;

  /// rooftop_bridges_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Mái giữa: chỉ đặt cá ở mái giữa, hạ cầu cho mèo sang'**
  String get nightMiddleRoofOnlyPutFish;

  /// rooftop_bridges_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Cầu đang sửa · {seconds}s'**
  String nightBridgeRepairing(Object seconds);

  /// rooftop_bridges_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Cầu ván đang được kéo lại'**
  String get nightPlankBridgeIsBeingPulled;

  /// warehouse_traps_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Lồng bắt: mọi giống mèo đều vào lồng, không cần bế'**
  String get nightCageTrapsEveryBreedWalks;

  /// warehouse_traps_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Chốt xanh: chạm khi lồng sáng xanh; trùm nán ngắn hơn'**
  String get nightGreenLockTapWhenCage;

  /// warehouse_traps_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả cá vào trong lồng trống'**
  String get nightDropFishInEmptyCage;

  /// warehouse_traps_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Ngăn này đang bận, hãy chọn ngăn khác'**
  String get nightThisSlotIsBusyPick;

  /// warehouse_traps_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Chờ mèo vào rồi mới chốt cửa'**
  String get nightWaitForCatToGet;

  /// warehouse_traps_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Đóng hụt! Chờ tín hiệu xanh khi mèo vào trọn lồng'**
  String get nightMissedWaitForGreenSignal;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Vết lau: mèo đổi bụi để lại vết chân vàng'**
  String get nightReedTracksCatThatMoves;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Lùa mèo: chạm bụi sát mèo, mèo chạy thẳng 1 bụi ra xa chỗ chạm'**
  String get nightHerdingTapBushNextTo;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Lùa hụt: chạm mà không mèo nào chạy, mèo gần đó đổi chỗ'**
  String get nightMissedHerdIfNoCat;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm trúng mèo: mèo chạy loạn, tính lỗi'**
  String get nightTappingCatItPanicsAnd;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Đặt cá vào một bụi lau'**
  String get nightPutFishInReedBush;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Bụi này có tiếng động, hãy chạm để tìm'**
  String get nightThisBushIsRustlingTap;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Bụi này chưa dùng được'**
  String get nightBushNotReady;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm trúng chỗ nấp! Mèo chạy loạn'**
  String get nightYouHitHidingSpotCat;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Lùa hụt! Mèo quanh đó đổi chỗ'**
  String get nightMissedNearbyCatsSwitchSpots;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Lùa thành công · {saved} mèo ra lối'**
  String nightHerdedCatsReachedExit(Object saved);

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo bị lùa sang bụi xa hơn'**
  String get nightCatWasHerdedToFarther;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo nép yên trong bụi'**
  String get nightCatIsHidingQuietlyIn;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Không có mèo cạnh bụi này'**
  String get nightNoCatNextToThis;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Chuông lau: có bụi vừa rung mạnh'**
  String get nightReedBellBushJustShook;

  /// reed_garden_scene.dart
  ///
  /// In vi, this message translates to:
  /// **'Có mèo vừa chui vào bụi có cá'**
  String get nightCatJustCreptIntoBush;

  /// rooftop_bridges_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐẶT CÁ Ở MÁI GIỮA'**
  String get nightPutFishOnMiddleRoof;

  /// rooftop_bridges_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'SỬA {seconds}s'**
  String nightBridgeFixing(Object seconds);

  /// night_market_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐỘ ỒN {noise}/100'**
  String nightNoise(Object noise);

  /// night_market_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'YÊN TĨNH {seconds}s · CỨU MÈO LÚC NÀY'**
  String nightQuietRescueNow(Object seconds);

  /// night_market_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'SUỴT! MÈO ĐANG HOẢNG'**
  String get nightShhCatsAreSpooked;

  /// night_market_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÃ RA HIỆU · XE SẼ ĐI ÊM'**
  String get nightSignalledCartWillGoQuietly;

  /// night_market_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'XE ĐẨY SẮP QUA · CHẠM BIỂN ĐỂ RA HIỆU'**
  String get nightCartComingTapSignTo;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'LỒNG {cage}{lane}'**
  String nightCageLabel(Object cage, Object lane);

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỐT NGAY'**
  String get nightLockNow;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỜ MÈO'**
  String get nightWaiting;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'THẢ MỒI'**
  String get nightAddBait;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'MÈO ĐANG TỚI'**
  String get nightCatComing;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'MÈO DÒ ĐƯỜNG'**
  String get nightCatSniffing;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐANG VÀO'**
  String get nightEntering;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐANG ĂN'**
  String get nightEating;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÃ CHỐT'**
  String get nightLocked;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'MÈO ĐANG RA'**
  String get nightCatLeaving;

  /// warehouse_traps_painter.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỜ {seconds}s'**
  String nightCageWait(Object seconds);

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỌN THẺ · QUA ĐÊM {night}'**
  String nightPickCardNightCleared(Object night);

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'+{lastSilverReward} · Ví {silver}'**
  String nightWallet(Object lastSilverReward, Object silver);

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đêm tới: {map}'**
  String nightNextNight(Object map);

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chọn xong ghé cửa hàng'**
  String get nightVisitShopAfterPicking;

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã nâng tối đa mọi thẻ.'**
  String get nightEveryCardIsFullyUpgraded;

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chọn 1 thẻ · Giữ thẻ để xem chi tiết'**
  String get nightPick1CardHoldCard;

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Xem thẻ trước · Mở chọn sau 2 giây'**
  String get nightPreviewCardsPickingOpensIn;

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Bộ thẻ: {count} · Giữ để xem'**
  String nightDeckHoldToView(Object count);

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đổi lại: {cost}'**
  String nightTradeOff(Object cost);

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngay: +{mapCardBonus} Nguyệt quang'**
  String nightPickNowMoonlight(Object mapCardBonus);

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'GIAO KÈO'**
  String get nightDeal;

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'THẺ BẢN ĐỒ'**
  String get nightMapCard;

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'DÙNG CHUNG'**
  String get nightGeneral;

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang ghép {title}'**
  String nightPairingWith(Object title);

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Ghép {title}'**
  String nightPairsWith(Object title);

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Có combo · Giữ để xem'**
  String get nightHasComboHoldToView;

  /// night_cards_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã chọn {count}/{limit}'**
  String nightPicked(Object count, Object limit);

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CÓ TRÙM'**
  String get nightBossNight;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'NHIỆM VỤ'**
  String get nightMission;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Cứu {quota} mèo'**
  String nightRescueCats(Object quota);

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐIỀU KIỆN'**
  String get nightConditions;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đêm thường'**
  String get nightNormalNight;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CÁCH CHƠI'**
  String get nightHowToPlay;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Bật đèn'**
  String get nightLightUp;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm đèn để tạo vùng sáng'**
  String get nightTapLanternToMakeLit;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Dụ mèo'**
  String get nightLureCats;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Cho ăn hoặc chơi với mèo'**
  String get nightFeedOrPlayWithCats;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Bế vào ổ'**
  String get nightCarryToBed;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Kéo mèo vào đúng ổ'**
  String get nightDragCatsToRightBed;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Ra hiệu xe'**
  String get nightSignalCarts;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm biển báo khi xe sắp qua'**
  String get nightTapSignWhenCartIs;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Giữ yên'**
  String get nightStayQuiet;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Tránh để độ ồn đầy'**
  String get nightGuideQuietInfo;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đặt cá'**
  String get nightPlaceFish;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chỉ đặt ở mái giữa'**
  String get nightOnlyOnMiddleRoof;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Hạ cầu'**
  String get nightLowerBridges;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Mở đường cho mèo sang'**
  String get nightOpenWayForCatsTo;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả mồi'**
  String get nightBait;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Kéo cá vào lồng'**
  String get nightDragFishIntoCage;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chờ xanh'**
  String get nightWaitForGreen;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo vào trọn lồng'**
  String get nightCatIsFullyInside;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chốt lồng'**
  String get nightLock;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm khi lồng xanh'**
  String get nightTapWhenCageIsGreen;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Ngắm'**
  String get nightAim;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Giữ nút ◀ ▶ để dời càng'**
  String get nightHoldToMoveClaw;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Thả càng'**
  String get nightDropClaw;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Hạ giữa người mèo thì chắc'**
  String get nightDropOnMiddleOfCat;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Về miệng'**
  String get nightToChute;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo rơi vào miệng là cứu'**
  String get nightCatDroppedInChuteIs;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Xem biển'**
  String get nightReadSigns;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Màu biển là toa cho mèo'**
  String get nightSignColourIsCatS;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Ra vạch'**
  String get nightLineUp;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm mèo rồi chạm vạch'**
  String get nightTapCatThenTapLine;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Lên tàu'**
  String get nightBoard;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Tàu dừng là mèo lên'**
  String get nightCatsBoardWhenTrainStops;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Bẻ cửa'**
  String get nightSwitchGates;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm để đổi hướng nước'**
  String get nightTapToChangeWaterS;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhìn màu'**
  String get nightMatchColours;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Cờ bè hợp màu bến'**
  String get nightRaftFlagMatchesDockColour;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Đúng bến'**
  String get nightRightDock;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Sai màu thì quay lại'**
  String get nightWrongColourTurnsBack;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Theo vết'**
  String get nightFollowTracks;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhìn vết lau mới nhất'**
  String get nightLookAtNewestReedTracks;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm sau mèo'**
  String get nightTapBehindCats;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Tiếng động đẩy mèo đi'**
  String get nightNoisePushesCatsAlong;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Về giỏ'**
  String get nightToBasket;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Mèo tới lối ra là cứu'**
  String get nightCatReachingExitIsRescued;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CỔ VẬT'**
  String get nightRelics;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Mua ở tiệm sau đêm chẵn'**
  String get nightBuyAtShopAfterEven;

  /// night_info_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Chạm ô để xem tác dụng ở map này'**
  String get nightTapSlotToSeeIts;

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'CỔ VẬT DƯỚI TRĂNG'**
  String get nightMoonlightRelics;

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐI TIẾP · ĐÊM {night}'**
  String nightContinueNight(Object night);

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'Mua lại cổ vật đã có để lên bậc · Chạm ô trong túi để xem hoặc bán'**
  String get nightBuyRelicYouOwnTo;

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'Đổi hàng trên quầy · {price} Nguyệt quang'**
  String nightRefreshCounterMoonlight(Object price);

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'TÚI'**
  String get nightBag;

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'{title} · Bậc {tier}/3'**
  String nightRelicTier(Object title, Object tier);

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'Mở thêm 1 ô túi · {slotPrice} Nguyệt quang'**
  String nightUnlock1MoreBagSlot(Object slotPrice);

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'Mỗi bậc thêm: {levelPerk}'**
  String nightEachLevelAdds(Object levelPerk);

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'BÁN +{price}'**
  String nightRelicSell(Object price);

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'Lên bậc {tier}: {levelPerk}'**
  String nightRelicNextTier(Object tier, Object levelPerk);

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'ĐÃ MUA'**
  String get nightBought;

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'TÚI ĐẦY'**
  String get nightBagFull;

  /// night_relic_shop.dart
  ///
  /// In vi, this message translates to:
  /// **'BẬC {tier} · {price}'**
  String nightRelicBuyTier(Object tier, Object price);

  /// night_setup_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Trụ qua càng nhiều đêm càng tốt'**
  String get nightSurviveAsManyNightsAs;

  /// night_setup_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Cứu đủ mèo trước trời sáng, rồi chọn 1 thẻ. Cứu mèo +1 Nguyệt quang, qua đêm thưởng thêm. Chọn tối đa 2 trợ thủ. Qua mỗi 2 đêm ghé tiệm cổ vật.'**
  String get nightRescueEnoughCatsBeforeDawn;

  /// night_setup_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỌN ÍT NHẤT 1 MÈO'**
  String get nightPickAtLeast1Cat;

  /// night_setup_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'BẮT ĐẦU · {helpers}'**
  String nightStartWithHelpers(Object helpers);

  /// night_setup_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Mua ở cửa hàng trại mèo'**
  String get nightBuyAtCampShop;

  /// night_setup_overlay.dart
  ///
  /// In vi, this message translates to:
  /// **'Hồi {seconds}s'**
  String nightHelperCooldown(Object seconds);

  /// Night map title (backyard)
  ///
  /// In vi, this message translates to:
  /// **'Sân sau dưới trăng'**
  String get nightMapBackyard;

  /// Night map rule (backyard)
  ///
  /// In vi, this message translates to:
  /// **'Chạm đèn lồng để thắp; mèo trong vùng sáng không giở chiêu'**
  String get nightMapBackyardRule;

  /// Night map mission (backyard)
  ///
  /// In vi, this message translates to:
  /// **'Bế mỗi mèo vào đúng ổ'**
  String get nightMapBackyardMission;

  /// Night map control (backyard)
  ///
  /// In vi, this message translates to:
  /// **'Thắp đèn lần đầu'**
  String get nightMapBackyardControl;

  /// Night map light (backyard)
  ///
  /// In vi, this message translates to:
  /// **'đèn lồng'**
  String get nightMapBackyardLight;

  /// Night map title (marketAlley)
  ///
  /// In vi, this message translates to:
  /// **'Hẻm chợ đêm'**
  String get nightMapMarketAlley;

  /// Night map rule (marketAlley)
  ///
  /// In vi, this message translates to:
  /// **'Giữ độ ồn dưới 100; chạm biển báo để ra hiệu xe đẩy đi êm'**
  String get nightMapMarketAlleyRule;

  /// Night map control (marketAlley)
  ///
  /// In vi, this message translates to:
  /// **'Ra hiệu xe lần đầu'**
  String get nightMapMarketAlleyControl;

  /// Night map light (marketAlley)
  ///
  /// In vi, this message translates to:
  /// **'biển báo'**
  String get nightMapMarketAlleyLight;

  /// Night map title (rooftops)
  ///
  /// In vi, this message translates to:
  /// **'Mái nhà'**
  String get nightMapRooftops;

  /// Night map rule (rooftops)
  ///
  /// In vi, this message translates to:
  /// **'Đặt cá ở mái giữa; hạ cầu để mèo hai mái bên sang ăn'**
  String get nightMapRooftopsRule;

  /// Night map control (rooftops)
  ///
  /// In vi, this message translates to:
  /// **'Hạ cầu lần đầu'**
  String get nightMapRooftopsControl;

  /// Night map light (rooftops)
  ///
  /// In vi, this message translates to:
  /// **'cầu ván'**
  String get nightMapRooftopsLight;

  /// Night map title (warehouse)
  ///
  /// In vi, this message translates to:
  /// **'Kho hàng'**
  String get nightMapWarehouse;

  /// Night map rule (warehouse)
  ///
  /// In vi, this message translates to:
  /// **'Đặt mồi trong lồng; chờ tín hiệu xanh rồi chốt cửa'**
  String get nightMapWarehouseRule;

  /// Night map mission (warehouse)
  ///
  /// In vi, this message translates to:
  /// **'Chốt lồng khi mèo vào trọn'**
  String get nightMapWarehouseMission;

  /// Night map control (warehouse)
  ///
  /// In vi, this message translates to:
  /// **'Mồi mỗi ngăn lần đầu'**
  String get nightMapWarehouseControl;

  /// Night map light (warehouse)
  ///
  /// In vi, this message translates to:
  /// **'lồng'**
  String get nightMapWarehouseLight;

  /// Night map title (reedGarden)
  ///
  /// In vi, this message translates to:
  /// **'Vườn lau'**
  String get nightMapReedGarden;

  /// Night map rule (reedGarden)
  ///
  /// In vi, this message translates to:
  /// **'Chạm bụi cạnh mèo để lùa nó tới giỏ lối ra'**
  String get nightMapReedGardenRule;

  /// Night map mission (reedGarden)
  ///
  /// In vi, this message translates to:
  /// **'Lùa mèo chạy vào giỏ'**
  String get nightMapReedGardenMission;

  /// Night map control (reedGarden)
  ///
  /// In vi, this message translates to:
  /// **'Chạm bụi lần đầu'**
  String get nightMapReedGardenControl;

  /// Night map light (reedGarden)
  ///
  /// In vi, this message translates to:
  /// **'giỏ'**
  String get nightMapReedGardenLight;

  /// Night map title (harbor)
  ///
  /// In vi, this message translates to:
  /// **'Bến thuyền'**
  String get nightMapHarbor;

  /// Night map rule (harbor)
  ///
  /// In vi, this message translates to:
  /// **'Đổi cửa nước để bè chở mèo trôi về bến'**
  String get nightMapHarborRule;

  /// Night map mission (harbor)
  ///
  /// In vi, this message translates to:
  /// **'Đưa bè về bến cùng màu'**
  String get nightMapHarborMission;

  /// Night map control (harbor)
  ///
  /// In vi, this message translates to:
  /// **'Bẻ cửa nước lần đầu'**
  String get nightMapHarborControl;

  /// Night map light (harbor)
  ///
  /// In vi, this message translates to:
  /// **'bến'**
  String get nightMapHarborLight;

  /// Night map title (station)
  ///
  /// In vi, this message translates to:
  /// **'Nhà ga đêm'**
  String get nightMapStation;

  /// Night map rule (station)
  ///
  /// In vi, this message translates to:
  /// **'Đưa mèo ra đúng vạch toa trước khi tàu dừng'**
  String get nightMapStationRule;

  /// Night map mission (station)
  ///
  /// In vi, this message translates to:
  /// **'Đưa mèo lên đúng toa tàu'**
  String get nightMapStationMission;

  /// Night map control (station)
  ///
  /// In vi, this message translates to:
  /// **'Xếp vạch lần đầu'**
  String get nightMapStationControl;

  /// Night map light (station)
  ///
  /// In vi, this message translates to:
  /// **'cửa toa'**
  String get nightMapStationLight;

  /// Night map title (clawMachine)
  ///
  /// In vi, this message translates to:
  /// **'Máy gắp mèo'**
  String get nightMapClawMachine;

  /// Night map rule (clawMachine)
  ///
  /// In vi, this message translates to:
  /// **'Giữ nút trái phải để ngắm, bấm THẢ để gắp mèo vào miệng máy'**
  String get nightMapClawMachineRule;

  /// Night map mission (clawMachine)
  ///
  /// In vi, this message translates to:
  /// **'Gắp mèo thả vào miệng máy'**
  String get nightMapClawMachineMission;

  /// Night map control (clawMachine)
  ///
  /// In vi, this message translates to:
  /// **'Thả càng lần đầu'**
  String get nightMapClawMachineControl;

  /// Night map light (clawMachine)
  ///
  /// In vi, this message translates to:
  /// **'miệng thả'**
  String get nightMapClawMachineLight;

  /// Night card name (scentedFish)
  ///
  /// In vi, this message translates to:
  /// **'Cá thơm'**
  String get nightCardScentedFish;

  /// Night card perk (scentedFish)
  ///
  /// In vi, this message translates to:
  /// **'Mèo chạy tới cá nhanh hơn 35%'**
  String get nightCardScentedFishPerk;

  /// Night card name (warmHug)
  ///
  /// In vi, this message translates to:
  /// **'Vòng tay ấm'**
  String get nightCardWarmHug;

  /// Night card perk (warmHug)
  ///
  /// In vi, this message translates to:
  /// **'Bế mèo được lâu hơn 35%'**
  String get nightCardWarmHugPerk;

  /// Night card name (patience)
  ///
  /// In vi, this message translates to:
  /// **'Mèo kiên nhẫn'**
  String get nightCardPatience;

  /// Night card perk (patience)
  ///
  /// In vi, this message translates to:
  /// **'Mèo no chờ bế lâu hơn 35%'**
  String get nightCardPatiencePerk;

  /// Night card name (lazyLunch)
  ///
  /// In vi, this message translates to:
  /// **'Bữa trưa no nê'**
  String get nightCardLazyLunch;

  /// Night card perk (lazyLunch)
  ///
  /// In vi, this message translates to:
  /// **'Mèo đi chậm hơn 12%'**
  String get nightCardLazyLunchPerk;

  /// Night card name (wideBeds)
  ///
  /// In vi, this message translates to:
  /// **'Ổ rộng'**
  String get nightCardWideBeds;

  /// Night card perk (wideBeds)
  ///
  /// In vi, this message translates to:
  /// **'Ổ to hơn 25%, dễ thả trúng'**
  String get nightCardWideBedsPerk;

  /// Night card perk (fishBasket)
  ///
  /// In vi, this message translates to:
  /// **'Đêm giới hạn cá có thêm 4 cá'**
  String get nightCardFishBasketPerk;

  /// Night card name (nailedBeds)
  ///
  /// In vi, this message translates to:
  /// **'Ổ đóng đinh'**
  String get nightCardNailedBeds;

  /// Night card perk (nailedBeds)
  ///
  /// In vi, this message translates to:
  /// **'Ổ không bao giờ dời chỗ'**
  String get nightCardNailedBedsPerk;

  /// Night card name (longNight)
  ///
  /// In vi, this message translates to:
  /// **'Đêm dài'**
  String get nightCardLongNight;

  /// Night card perk (longNight)
  ///
  /// In vi, this message translates to:
  /// **'Mỗi đêm thêm 10 giây'**
  String get nightCardLongNightPerk;

  /// Night card name (eagerHelpers)
  ///
  /// In vi, this message translates to:
  /// **'Trợ thủ hăng hái'**
  String get nightCardEagerHelpers;

  /// Night card perk (eagerHelpers)
  ///
  /// In vi, this message translates to:
  /// **'Kỹ năng trợ thủ hồi nhanh hơn 25%'**
  String get nightCardEagerHelpersPerk;

  /// Night card name (hotCoins)
  ///
  /// In vi, this message translates to:
  /// **'Khế ước trăng'**
  String get nightCardHotCoins;

  /// Night card perk (hotCoins)
  ///
  /// In vi, this message translates to:
  /// **'+40% Nguyệt quang qua đêm'**
  String get nightCardHotCoinsPerk;

  /// Night deal card trade-off (hotCoins)
  ///
  /// In vi, this message translates to:
  /// **'Mèo nhanh hơn 15%; map không bế mèo: đêm ngắn hơn 10%'**
  String get nightCardHotCoinsCost;

  /// Night card name (nightWind)
  ///
  /// In vi, this message translates to:
  /// **'Gió đêm'**
  String get nightCardNightWind;

  /// Night card perk (nightWind)
  ///
  /// In vi, this message translates to:
  /// **'+25% Nguyệt quang qua đêm'**
  String get nightCardNightWindPerk;

  /// Night deal card trade-off (nightWind)
  ///
  /// In vi, this message translates to:
  /// **'Đèn lồng cháy nhanh gấp đôi'**
  String get nightCardNightWindCost;

  /// Night card name (crowd)
  ///
  /// In vi, this message translates to:
  /// **'Nhà đông vui'**
  String get nightCardCrowd;

  /// Night deal card trade-off (crowd)
  ///
  /// In vi, this message translates to:
  /// **'Thêm 1 mèo trên sân'**
  String get nightCardCrowdCost;

  /// Night card name (hiddenFish)
  ///
  /// In vi, this message translates to:
  /// **'Giấu cá'**
  String get nightCardHiddenFish;

  /// Night deal card trade-off (hiddenFish)
  ///
  /// In vi, this message translates to:
  /// **'8 cá/đêm; Kho hàng: chỉ tiêu + 2 cá'**
  String get nightCardHiddenFishCost;

  /// Night card name (longWick)
  ///
  /// In vi, this message translates to:
  /// **'Bấc dài'**
  String get nightCardLongWick;

  /// Night card perk (longWick)
  ///
  /// In vi, this message translates to:
  /// **'Đèn lồng cháy lâu hơn 50%'**
  String get nightCardLongWickPerk;

  /// Night card name (extraLantern)
  ///
  /// In vi, this message translates to:
  /// **'Thêm đèn'**
  String get nightCardExtraLantern;

  /// Night card perk (extraLantern)
  ///
  /// In vi, this message translates to:
  /// **'Thêm 1 cột đèn lồng trên sân'**
  String get nightCardExtraLanternPerk;

  /// Night card name (brightLantern)
  ///
  /// In vi, this message translates to:
  /// **'Đèn sáng'**
  String get nightCardBrightLantern;

  /// Night card perk (brightLantern)
  ///
  /// In vi, this message translates to:
  /// **'Vùng sáng của đèn rộng hơn 25%'**
  String get nightCardBrightLanternPerk;

  /// Night card name (fullMoon)
  ///
  /// In vi, this message translates to:
  /// **'Trăng tròn'**
  String get nightCardFullMoon;

  /// Night card perk (fullMoon)
  ///
  /// In vi, this message translates to:
  /// **'Mây không che trăng nữa'**
  String get nightCardFullMoonPerk;

  /// Night card name (quietSteps)
  ///
  /// In vi, this message translates to:
  /// **'Đệm chân êm'**
  String get nightCardQuietSteps;

  /// Night card perk (quietSteps)
  ///
  /// In vi, this message translates to:
  /// **'Lỗi thao tác gây ít ồn hơn 50%'**
  String get nightCardQuietStepsPerk;

  /// Night card name (softWheels)
  ///
  /// In vi, this message translates to:
  /// **'Bánh xe bọc vải'**
  String get nightCardSoftWheels;

  /// Night card perk (softWheels)
  ///
  /// In vi, this message translates to:
  /// **'Xe đẩy gây ít ồn hơn 30%'**
  String get nightCardSoftWheelsPerk;

  /// Night card name (backupPower)
  ///
  /// In vi, this message translates to:
  /// **'Biển báo sớm'**
  String get nightCardBackupPower;

  /// Night card perk (backupPower)
  ///
  /// In vi, this message translates to:
  /// **'Biển báo xe hiện sớm hơn 1.5s/cấp'**
  String get nightCardBackupPowerPerk;

  /// Night card name (quietCorner)
  ///
  /// In vi, this message translates to:
  /// **'Góc yên tĩnh'**
  String get nightCardQuietCorner;

  /// Night card perk (quietCorner)
  ///
  /// In vi, this message translates to:
  /// **'Độ ồn giảm nhanh hơn 1 điểm mỗi giây'**
  String get nightCardQuietCornerPerk;

  /// Night card name (busyMarket)
  ///
  /// In vi, this message translates to:
  /// **'Chợ đông'**
  String get nightCardBusyMarket;

  /// Night deal card trade-off (busyMarket)
  ///
  /// In vi, this message translates to:
  /// **'Xe đẩy đến nhanh hơn 25%'**
  String get nightCardBusyMarketCost;

  /// Night card name (sturdyPlanks)
  ///
  /// In vi, this message translates to:
  /// **'Ván chắc'**
  String get nightCardSturdyPlanks;

  /// Night card perk (sturdyPlanks)
  ///
  /// In vi, this message translates to:
  /// **'Cầu ván mở lâu thêm 8 giây'**
  String get nightCardSturdyPlanksPerk;

  /// Night card name (quickCarpenter)
  ///
  /// In vi, this message translates to:
  /// **'Thợ mộc nhanh'**
  String get nightCardQuickCarpenter;

  /// Night card perk (quickCarpenter)
  ///
  /// In vi, this message translates to:
  /// **'Cầu ván hồi nhanh hơn 50%'**
  String get nightCardQuickCarpenterPerk;

  /// Night card name (widePlanks)
  ///
  /// In vi, this message translates to:
  /// **'Ván rộng'**
  String get nightCardWidePlanks;

  /// Night card perk (widePlanks)
  ///
  /// In vi, this message translates to:
  /// **'Lối đi trên cầu rộng hơn 50%'**
  String get nightCardWidePlanksPerk;

  /// Night card name (railLights)
  ///
  /// In vi, this message translates to:
  /// **'Đèn lan can'**
  String get nightCardRailLights;

  /// Night card perk (railLights)
  ///
  /// In vi, this message translates to:
  /// **'Ánh sáng quanh cầu rộng hơn'**
  String get nightCardRailLightsPerk;

  /// Night card name (stormyRoof)
  ///
  /// In vi, this message translates to:
  /// **'Gió mái'**
  String get nightCardStormyRoof;

  /// Night deal card trade-off (stormyRoof)
  ///
  /// In vi, this message translates to:
  /// **'Cầu ván chỉ mở nửa thời gian'**
  String get nightCardStormyRoofCost;

  /// Night card name (lanternRelay)
  ///
  /// In vi, this message translates to:
  /// **'Đèn nối tiếp'**
  String get nightCardLanternRelay;

  /// Night card perk (lanternRelay)
  ///
  /// In vi, this message translates to:
  /// **'Bật đèn: kéo dài đèn gần nhất thêm 2s/cấp'**
  String get nightCardLanternRelayPerk;

  /// Night card name (moonEcho)
  ///
  /// In vi, this message translates to:
  /// **'Đốm trăng lưu lại'**
  String get nightCardMoonEcho;

  /// Night card perk (moonEcho)
  ///
  /// In vi, this message translates to:
  /// **'Ánh trăng để lại đốm sáng 3s; thêm 2s/cấp'**
  String get nightCardMoonEchoPerk;

  /// Night card name (restingLight)
  ///
  /// In vi, this message translates to:
  /// **'Góc nghỉ'**
  String get nightCardRestingLight;

  /// Night card perk (restingLight)
  ///
  /// In vi, this message translates to:
  /// **'Trong sáng, thanh chờ/bế chậm thêm 33%/50%'**
  String get nightCardRestingLightPerk;

  /// Night card name (fewerLanterns)
  ///
  /// In vi, this message translates to:
  /// **'Đèn ít'**
  String get nightCardFewerLanterns;

  /// Night deal card trade-off (fewerLanterns)
  ///
  /// In vi, this message translates to:
  /// **'Bớt 1 đèn ở sân sau'**
  String get nightCardFewerLanternsCost;

  /// Night card name (cartFish)
  ///
  /// In vi, this message translates to:
  /// **'Thùng cá trên xe'**
  String get nightCardCartFish;

  /// Night card perk (cartFish)
  ///
  /// In vi, this message translates to:
  /// **'Mỗi chuyến xe xong thả thêm 1 cá miễn phí'**
  String get nightCardCartFishPerk;

  /// Night card name (gentleCart)
  ///
  /// In vi, this message translates to:
  /// **'Chuyến xe êm'**
  String get nightCardGentleCart;

  /// Night card perk (gentleCart)
  ///
  /// In vi, this message translates to:
  /// **'Xe đi chậm hơn, gây ít ồn hơn 50%'**
  String get nightCardGentleCartPerk;

  /// Night card name (afterHours)
  ///
  /// In vi, this message translates to:
  /// **'Sau giờ chợ'**
  String get nightCardAfterHours;

  /// Night card perk (afterHours)
  ///
  /// In vi, this message translates to:
  /// **'Khoảng yên tĩnh sau xe dài thêm 2s/cấp'**
  String get nightCardAfterHoursPerk;

  /// Night card name (closingBell)
  ///
  /// In vi, this message translates to:
  /// **'Chuông tan chợ'**
  String get nightCardClosingBell;

  /// Night card perk (closingBell)
  ///
  /// In vi, this message translates to:
  /// **'Cứu khi yên tĩnh: giảm 8 ồn/cấp'**
  String get nightCardClosingBellPerk;

  /// Night card name (pairedBridges)
  ///
  /// In vi, this message translates to:
  /// **'Cầu đôi'**
  String get nightCardPairedBridges;

  /// Night card perk (pairedBridges)
  ///
  /// In vi, this message translates to:
  /// **'Mở cầu: cầu đối diện cùng hàng mở 6s'**
  String get nightCardPairedBridgesPerk;

  /// Night card name (lastStep)
  ///
  /// In vi, this message translates to:
  /// **'Nhịp cuối'**
  String get nightCardLastStep;

  /// Night card perk (lastStep)
  ///
  /// In vi, this message translates to:
  /// **'Cầu giữ mở khi có mèo đi trên khe'**
  String get nightCardLastStepPerk;

  /// Night card name (sharedFish)
  ///
  /// In vi, this message translates to:
  /// **'Mâm cá chung'**
  String get nightCardSharedFish;

  /// Night card perk (sharedFish)
  ///
  /// In vi, this message translates to:
  /// **'Cá mái giữa có 2 phần ăn lần lượt'**
  String get nightCardSharedFishPerk;

  /// Night card name (autoBridge)
  ///
  /// In vi, this message translates to:
  /// **'Cầu tự động'**
  String get nightCardAutoBridge;

  /// Night card perk (autoBridge)
  ///
  /// In vi, this message translates to:
  /// **'Mỗi cầu tự mở lại 1 lần khi hồi xong'**
  String get nightCardAutoBridgePerk;

  /// Night card name (relayRescue)
  ///
  /// In vi, this message translates to:
  /// **'Tiếp sức'**
  String get nightCardRelayRescue;

  /// Night card perk (relayRescue)
  ///
  /// In vi, this message translates to:
  /// **'Cứu mèo: trợ thủ hồi nhanh 2s/cấp'**
  String get nightCardRelayRescuePerk;

  /// Night card name (fishReserve)
  ///
  /// In vi, this message translates to:
  /// **'Cá dự trữ'**
  String get nightCardFishReserve;

  /// Night card perk (fishReserve)
  ///
  /// In vi, this message translates to:
  /// **'Cá chưa ai nhận sau 12s: hoàn cá đã trả'**
  String get nightCardFishReservePerk;

  /// Night card name (rescueRhythm)
  ///
  /// In vi, this message translates to:
  /// **'Cứu đúng nhịp'**
  String get nightCardRescueRhythm;

  /// Night card perk (rescueRhythm)
  ///
  /// In vi, this message translates to:
  /// **'Cứu nối trong 8s: +1 Nguyệt quang/cấp; tối đa 6/đêm'**
  String get nightCardRescueRhythmPerk;

  /// Night card name (preparedBait)
  ///
  /// In vi, this message translates to:
  /// **'Chuẩn bị kỹ'**
  String get nightCardPreparedBait;

  /// Night card perk (preparedBait)
  ///
  /// In vi, this message translates to:
  /// **'Đầu đêm có sẵn 1 cá miễn phí trên sân'**
  String get nightCardPreparedBaitPerk;

  /// Night card name (nurturingMeal)
  ///
  /// In vi, this message translates to:
  /// **'Chăm sóc lan tỏa'**
  String get nightCardNurturingMeal;

  /// Night card perk (nurturingMeal)
  ///
  /// In vi, this message translates to:
  /// **'Mỗi bữa ăn: mèo gần chờ bế thêm 2s/cấp'**
  String get nightCardNurturingMealPerk;

  /// Night card name (quietDoors)
  ///
  /// In vi, this message translates to:
  /// **'Cửa êm'**
  String get nightCardQuietDoors;

  /// Night card perk (quietDoors)
  ///
  /// In vi, this message translates to:
  /// **'Đóng hụt: vùng hoảng nhỏ hơn 50%/cấp'**
  String get nightCardQuietDoorsPerk;

  /// Night card name (twinCages)
  ///
  /// In vi, this message translates to:
  /// **'Hai ngăn'**
  String get nightCardTwinCages;

  /// Night card perk (twinCages)
  ///
  /// In vi, this message translates to:
  /// **'Mỗi lồng có 2 ngăn, chốt từng ngăn riêng'**
  String get nightCardTwinCagesPerk;

  /// Night card name (deepBait)
  ///
  /// In vi, this message translates to:
  /// **'Mồi sâu'**
  String get nightCardDeepBait;

  /// Night card perk (deepBait)
  ///
  /// In vi, this message translates to:
  /// **'Mèo vào chậm hơn 25%, nán lại thêm 0.6s/cấp'**
  String get nightCardDeepBaitPerk;

  /// Night card name (linkedDoors)
  ///
  /// In vi, this message translates to:
  /// **'Dây giật chung'**
  String get nightCardLinkedDoors;

  /// Night card perk (linkedDoors)
  ///
  /// In vi, this message translates to:
  /// **'Chốt thêm ngăn cùng hàng của lồng kế tiếp nếu có mèo'**
  String get nightCardLinkedDoorsPerk;

  /// Night card name (dewTracks)
  ///
  /// In vi, this message translates to:
  /// **'Dấu chân sương'**
  String get nightCardDewTracks;

  /// Night card perk (dewTracks)
  ///
  /// In vi, this message translates to:
  /// **'Vết mèo đổi bụi hiện lâu thêm 2s/cấp'**
  String get nightCardDewTracksPerk;

  /// Night card name (stillReeds)
  ///
  /// In vi, this message translates to:
  /// **'Lau lặng gió'**
  String get nightCardStillReeds;

  /// Night card perk (stillReeds)
  ///
  /// In vi, this message translates to:
  /// **'Mèo đổi bụi chậm hơn 30%/cấp'**
  String get nightCardStillReedsPerk;

  /// Night card name (softParting)
  ///
  /// In vi, this message translates to:
  /// **'Rẽ lau nhẹ'**
  String get nightCardSoftParting;

  /// Night card perk (softParting)
  ///
  /// In vi, this message translates to:
  /// **'Chạm trúng bụi có mèo: mèo vẫn nép yên'**
  String get nightCardSoftPartingPerk;

  /// Night card name (reedBell)
  ///
  /// In vi, this message translates to:
  /// **'Chuông lau'**
  String get nightCardReedBell;

  /// Night card perk (reedBell)
  ///
  /// In vi, this message translates to:
  /// **'Mỗi 8s, một bụi có mèo rung mạnh'**
  String get nightCardReedBellPerk;

  /// Night card name (sturdyRaft)
  ///
  /// In vi, this message translates to:
  /// **'Bè chắc'**
  String get nightCardSturdyRaft;

  /// Night card perk (sturdyRaft)
  ///
  /// In vi, this message translates to:
  /// **'Đâm đá chỉ dừng 1.5s rồi trôi tiếp'**
  String get nightCardSturdyRaftPerk;

  /// Night card name (slowCurrent)
  ///
  /// In vi, this message translates to:
  /// **'Dòng chậm'**
  String get nightCardSlowCurrent;

  /// Night card perk (slowCurrent)
  ///
  /// In vi, this message translates to:
  /// **'Bè trôi chậm hơn 20%/cấp'**
  String get nightCardSlowCurrentPerk;

  /// Night card name (extraDock)
  ///
  /// In vi, this message translates to:
  /// **'Bến chung'**
  String get nightCardExtraDock;

  /// Night card perk (extraDock)
  ///
  /// In vi, this message translates to:
  /// **'Một bến nhận mọi giống mèo'**
  String get nightCardExtraDockPerk;

  /// Night card name (dockRope)
  ///
  /// In vi, this message translates to:
  /// **'Dây kéo bến'**
  String get nightCardDockRope;

  /// Night card perk (dockRope)
  ///
  /// In vi, this message translates to:
  /// **'Bè cạnh bến đúng màu được kéo vào'**
  String get nightCardDockRopePerk;

  /// Night card name (earlyWhistle)
  ///
  /// In vi, this message translates to:
  /// **'Còi báo sớm'**
  String get nightCardEarlyWhistle;

  /// Night card perk (earlyWhistle)
  ///
  /// In vi, this message translates to:
  /// **'Tàu tới chậm hơn 3s/cấp'**
  String get nightCardEarlyWhistlePerk;

  /// Night card name (longStop)
  ///
  /// In vi, this message translates to:
  /// **'Dừng lâu'**
  String get nightCardLongStop;

  /// Night card perk (longStop)
  ///
  /// In vi, this message translates to:
  /// **'Tàu đứng ga thêm 1.5s/cấp'**
  String get nightCardLongStopPerk;

  /// Night card name (sharedCar)
  ///
  /// In vi, this message translates to:
  /// **'Toa chung'**
  String get nightCardSharedCar;

  /// Night card perk (sharedCar)
  ///
  /// In vi, this message translates to:
  /// **'Toa giữa nhận mọi giống mèo'**
  String get nightCardSharedCarPerk;

  /// Night card name (porter)
  ///
  /// In vi, this message translates to:
  /// **'Nhân viên ga'**
  String get nightCardPorter;

  /// Night card perk (porter)
  ///
  /// In vi, this message translates to:
  /// **'Mèo đi ra vạch nhanh hơn 50%'**
  String get nightCardPorterPerk;

  /// Night card name (strongClaw)
  ///
  /// In vi, this message translates to:
  /// **'Càng chắc'**
  String get nightCardStrongClaw;

  /// Night card perk (strongClaw)
  ///
  /// In vi, this message translates to:
  /// **'Vùng gắp chắc rộng thêm 20%/cấp'**
  String get nightCardStrongClawPerk;

  /// Night card name (wideClaw)
  ///
  /// In vi, this message translates to:
  /// **'Càng rộng'**
  String get nightCardWideClaw;

  /// Night card perk (wideClaw)
  ///
  /// In vi, this message translates to:
  /// **'Tầm gắp rộng hơn 25%/cấp'**
  String get nightCardWideClawPerk;

  /// Night card name (fastClaw)
  ///
  /// In vi, this message translates to:
  /// **'Càng nhanh'**
  String get nightCardFastClaw;

  /// Night card perk (fastClaw)
  ///
  /// In vi, this message translates to:
  /// **'Càng chạy và hạ nhanh hơn 35%'**
  String get nightCardFastClawPerk;

  /// Night card name (doubleGrab)
  ///
  /// In vi, this message translates to:
  /// **'Gắp đôi'**
  String get nightCardDoubleGrab;

  /// Night card perk (doubleGrab)
  ///
  /// In vi, this message translates to:
  /// **'Hai mèo cùng trong tầm gắp được cả hai'**
  String get nightCardDoubleGrabPerk;

  /// Night map variant (yardNormal)
  ///
  /// In vi, this message translates to:
  /// **'Sân quen'**
  String get nightVariantYardNormal;

  /// Night map variant info (yardNormal)
  ///
  /// In vi, this message translates to:
  /// **'Đèn và ánh trăng theo nhịp quen thuộc.'**
  String get nightVariantYardNormalInfo;

  /// Night map variant (yardSpread)
  ///
  /// In vi, this message translates to:
  /// **'Đèn tản'**
  String get nightVariantYardSpread;

  /// Night map variant info (yardSpread)
  ///
  /// In vi, this message translates to:
  /// **'Đèn tách ra hai bên và cuối sân; ánh trăng bắt đầu từ bên trái.'**
  String get nightVariantYardSpreadInfo;

  /// Night map variant (yardSweep)
  ///
  /// In vi, this message translates to:
  /// **'Trăng quét'**
  String get nightVariantYardSweep;

  /// Night map variant info (yardSweep)
  ///
  /// In vi, this message translates to:
  /// **'Đèn xếp chéo; vệt trăng hẹp hơn và quét nhanh gấp rưỡi.'**
  String get nightVariantYardSweepInfo;

  /// Night map variant (marketNormal)
  ///
  /// In vi, this message translates to:
  /// **'Chợ thường'**
  String get nightVariantMarketNormal;

  /// Night map variant info (marketNormal)
  ///
  /// In vi, this message translates to:
  /// **'Xe qua đều, có khoảng yên tĩnh sau mỗi chuyến.'**
  String get nightVariantMarketNormalInfo;

  /// Night map variant (marketRush)
  ///
  /// In vi, this message translates to:
  /// **'Giờ cao điểm'**
  String get nightVariantMarketRush;

  /// Night map variant info (marketRush)
  ///
  /// In vi, this message translates to:
  /// **'Xe qua theo nhịp ngắn dài xen kẽ, có báo trước mỗi chuyến.'**
  String get nightVariantMarketRushInfo;

  /// Night map variant (marketConvoy)
  ///
  /// In vi, this message translates to:
  /// **'Xe từng cụm'**
  String get nightVariantMarketConvoy;

  /// Night map variant info (marketConvoy)
  ///
  /// In vi, this message translates to:
  /// **'Hai chuyến gần nhau rồi nghỉ dài; xe đổi hướng sau mỗi chuyến.'**
  String get nightVariantMarketConvoyInfo;

  /// Night map variant (roofNormal)
  ///
  /// In vi, this message translates to:
  /// **'Cầu thẳng'**
  String get nightVariantRoofNormal;

  /// Night map variant info (roofNormal)
  ///
  /// In vi, this message translates to:
  /// **'Hai hàng cầu nối thẳng giữa ba mái.'**
  String get nightVariantRoofNormalInfo;

  /// Night map variant (roofStaggered)
  ///
  /// In vi, this message translates to:
  /// **'Cầu so le'**
  String get nightVariantRoofStaggered;

  /// Night map variant info (roofStaggered)
  ///
  /// In vi, this message translates to:
  /// **'Cầu hai phía lệch hàng; mèo phải đi chéo qua mái giữa.'**
  String get nightVariantRoofStaggeredInfo;

  /// Night map variant (roofRepair)
  ///
  /// In vi, this message translates to:
  /// **'Cầu đang sửa'**
  String get nightVariantRoofRepair;

  /// Night map variant info (roofRepair)
  ///
  /// In vi, this message translates to:
  /// **'Một cầu cần sửa 10 giây đầu đêm; cầu còn lại cùng phía vẫn dùng được.'**
  String get nightVariantRoofRepairInfo;

  /// Night map variant (warehouseNormal)
  ///
  /// In vi, this message translates to:
  /// **'Ba lồng'**
  String get nightVariantWarehouseNormal;

  /// Night map variant info (warehouseNormal)
  ///
  /// In vi, this message translates to:
  /// **'Ba lồng ngang sân, chốt cửa khi mèo vào trọn lồng.'**
  String get nightVariantWarehouseNormalInfo;

  /// Night map variant (warehouseStaggered)
  ///
  /// In vi, this message translates to:
  /// **'Lồng so le'**
  String get nightVariantWarehouseStaggered;

  /// Night map variant info (warehouseStaggered)
  ///
  /// In vi, this message translates to:
  /// **'Lồng đặt trước sau xen kẽ; chọn mồi để chia mèo ra từng lồng.'**
  String get nightVariantWarehouseStaggeredInfo;

  /// Night map variant (warehouseService)
  ///
  /// In vi, this message translates to:
  /// **'Lồng bảo trì'**
  String get nightVariantWarehouseService;

  /// Night map variant info (warehouseService)
  ///
  /// In vi, this message translates to:
  /// **'Một lồng cần chuẩn bị 8 giây đầu đêm; hai lồng khác dùng ngay.'**
  String get nightVariantWarehouseServiceInfo;

  /// Night map variant (reedNormal)
  ///
  /// In vi, this message translates to:
  /// **'Lau tĩnh'**
  String get nightVariantReedNormal;

  /// Night map variant info (reedNormal)
  ///
  /// In vi, this message translates to:
  /// **'Mười hai bụi lau, mèo đổi chỗ đều và để lại vết rung.'**
  String get nightVariantReedNormalInfo;

  /// Night map variant (reedWindy)
  ///
  /// In vi, this message translates to:
  /// **'Gió lau'**
  String get nightVariantReedWindy;

  /// Night map variant info (reedWindy)
  ///
  /// In vi, this message translates to:
  /// **'Gió làm mèo đổi bụi nhanh hơn; hãy theo vết mới nhất.'**
  String get nightVariantReedWindyInfo;

  /// Night map variant (reedMist)
  ///
  /// In vi, this message translates to:
  /// **'Sương lau'**
  String get nightVariantReedMist;

  /// Night map variant info (reedMist)
  ///
  /// In vi, this message translates to:
  /// **'Vết rung tan nhanh, nhưng cá dụ được mèo cách hai bụi.'**
  String get nightVariantReedMistInfo;

  /// Night map variant (harborNormal)
  ///
  /// In vi, this message translates to:
  /// **'Bến giữa'**
  String get nightVariantHarborNormal;

  /// Night map variant info (harborNormal)
  ///
  /// In vi, this message translates to:
  /// **'Một bến ở luồng giữa; bẻ cửa nước để đưa bè về đó.'**
  String get nightVariantHarborNormalInfo;

  /// Night map variant (harborTwin)
  ///
  /// In vi, this message translates to:
  /// **'Hai bến'**
  String get nightVariantHarborTwin;

  /// Night map variant info (harborTwin)
  ///
  /// In vi, this message translates to:
  /// **'Hai bến ở luồng trên và dưới, luồng giữa trôi ra mép.'**
  String get nightVariantHarborTwinInfo;

  /// Night map variant (harborRocks)
  ///
  /// In vi, this message translates to:
  /// **'Đá ngầm'**
  String get nightVariantHarborRocks;

  /// Night map variant info (harborRocks)
  ///
  /// In vi, this message translates to:
  /// **'Đá chắn giữa sông; phải vòng qua luồng bên rồi quay lại.'**
  String get nightVariantHarborRocksInfo;

  /// Night map variant (stationNormal)
  ///
  /// In vi, this message translates to:
  /// **'Ga nhỏ'**
  String get nightVariantStationNormal;

  /// Night map variant info (stationNormal)
  ///
  /// In vi, this message translates to:
  /// **'Tàu ba toa, bảng điện báo trước biển toa chuyến sau.'**
  String get nightVariantStationNormalInfo;

  /// Night map variant (stationLong)
  ///
  /// In vi, this message translates to:
  /// **'Tàu dài'**
  String get nightVariantStationLong;

  /// Night map variant info (stationLong)
  ///
  /// In vi, this message translates to:
  /// **'Tàu bốn toa, có thêm vạch để xếp mèo.'**
  String get nightVariantStationLongInfo;

  /// Night map variant (stationLate)
  ///
  /// In vi, this message translates to:
  /// **'Đổi biển'**
  String get nightVariantStationLate;

  /// Night map variant info (stationLate)
  ///
  /// In vi, this message translates to:
  /// **'Biển toa chỉ hiện khi tàu đang vào ga.'**
  String get nightVariantStationLateInfo;

  /// Night map variant (clawNormal)
  ///
  /// In vi, this message translates to:
  /// **'Máy chuẩn'**
  String get nightVariantClawNormal;

  /// Night map variant info (clawNormal)
  ///
  /// In vi, this message translates to:
  /// **'Một miệng thả bên trái, càng hạ thẳng.'**
  String get nightVariantClawNormalInfo;

  /// Night map variant (clawTwin)
  ///
  /// In vi, this message translates to:
  /// **'Hai miệng'**
  String get nightVariantClawTwin;

  /// Night map variant info (clawTwin)
  ///
  /// In vi, this message translates to:
  /// **'Miệng thả ở cả hai bên; càng về miệng gần nhất.'**
  String get nightVariantClawTwinInfo;

  /// Night map variant (clawSwing)
  ///
  /// In vi, this message translates to:
  /// **'Càng lắc'**
  String get nightVariantClawSwing;

  /// Night map variant info (clawSwing)
  ///
  /// In vi, this message translates to:
  /// **'Càng đung đưa khi hạ; canh lúc càng lắc về giữa.'**
  String get nightVariantClawSwingInfo;

  /// Night arrival pace (steady)
  ///
  /// In vi, this message translates to:
  /// **'Rải đều'**
  String get nightArrivalSteady;

  /// Night arrival pace info (steady)
  ///
  /// In vi, this message translates to:
  /// **'Mèo tới từng con, cách 3 giây; cứu sạch sân sẽ gọi đợt tới sớm.'**
  String get nightArrivalSteadyInfo;

  /// Night arrival pace (waves)
  ///
  /// In vi, this message translates to:
  /// **'Từng đợt'**
  String get nightArrivalWaves;

  /// Night arrival pace info (waves)
  ///
  /// In vi, this message translates to:
  /// **'Mỗi đợt tới tối đa 3 mèo, cách 9 giây; sân có thể đông hơn 1 mèo.'**
  String get nightArrivalWavesInfo;

  /// Night arrival pace (surge)
  ///
  /// In vi, this message translates to:
  /// **'Dồn nhịp'**
  String get nightArrivalSurge;

  /// Night arrival pace info (surge)
  ///
  /// In vi, this message translates to:
  /// **'Một mèo tới trước, rồi đợt đông; các đợt nhỏ và đông xen kẽ.'**
  String get nightArrivalSurgeInfo;

  /// Night helper skill name (orange)
  ///
  /// In vi, this message translates to:
  /// **'Giữ giờ'**
  String get nightHelperOrange;

  /// Night helper skill summary (orange)
  ///
  /// In vi, this message translates to:
  /// **'Mèo, bè và đồng hồ chờ đứng yên; tàu giữ cửa 6 giây'**
  String get nightHelperOrangeSummary;

  /// Night helper skill effect on carry maps (orange)
  ///
  /// In vi, this message translates to:
  /// **'Đồng hồ chờ bế và bế mèo đứng yên 6 giây'**
  String get nightHelperOrangeEffect;

  /// Night helper skill name (black)
  ///
  /// In vi, this message translates to:
  /// **'Trấn an'**
  String get nightHelperBlack;

  /// Night helper skill summary (black)
  ///
  /// In vi, this message translates to:
  /// **'Mèo không hoảng, làm hụt không bị phạt 8 giây'**
  String get nightHelperBlackSummary;

  /// Night helper skill effect on carry maps (black)
  ///
  /// In vi, this message translates to:
  /// **'Mèo không giật mình, không giở chiêu 8 giây'**
  String get nightHelperBlackEffect;

  /// Night helper skill name (scottish)
  ///
  /// In vi, this message translates to:
  /// **'Làm chậm'**
  String get nightHelperScottish;

  /// Night helper skill summary (scottish)
  ///
  /// In vi, this message translates to:
  /// **'Chậm một nửa 10 giây; máy gắp: càng gắp rộng hơn'**
  String get nightHelperScottishSummary;

  /// Night helper skill effect on carry maps (scottish)
  ///
  /// In vi, this message translates to:
  /// **'Sân đóng băng: mèo chậm một nửa 10 giây'**
  String get nightHelperScottishEffect;

  /// Night helper skill name (calico)
  ///
  /// In vi, this message translates to:
  /// **'Chắc ăn'**
  String get nightHelperCalico;

  /// Night helper skill summary (calico)
  ///
  /// In vi, this message translates to:
  /// **'Cứu dễ hơn 10 giây: ổ, bến, toa nào cũng nhận'**
  String get nightHelperCalicoSummary;

  /// Night helper skill effect on carry maps (calico)
  ///
  /// In vi, this message translates to:
  /// **'Thả vào ổ nào cũng bật về đúng ổ 10 giây'**
  String get nightHelperCalicoEffect;

  /// Night helper skill name (himalaya)
  ///
  /// In vi, this message translates to:
  /// **'Gọi mèo'**
  String get nightHelperHimalaya;

  /// Night helper skill summary (himalaya)
  ///
  /// In vi, this message translates to:
  /// **'Ngay lập tức giúp 2 mèo dễ cứu hơn'**
  String get nightHelperHimalayaSummary;

  /// Night helper skill effect on carry maps (himalaya)
  ///
  /// In vi, this message translates to:
  /// **'2 mèo trên sân no ngay, sẵn sàng để bế'**
  String get nightHelperHimalayaEffect;

  /// Night relic name (embers)
  ///
  /// In vi, this message translates to:
  /// **'Than hồng'**
  String get nightRelicEmbers;

  /// Night relic effect (embers)
  ///
  /// In vi, this message translates to:
  /// **'Kéo dài lợi thế của map: đèn, cầu, lồng, vết, bè, tàu.'**
  String get nightRelicEmbersInfo;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+2s dư sáng mỗi cấp'**
  String get nightCombo2sAfterglowPerLevel;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+1s yên tĩnh sau xe mỗi cấp'**
  String get nightCombo1sQuietAfterCarts;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Kéo dài đèn trước khi chuyển sang dư sáng'**
  String get nightComboExtendsLanternsBeforeSwitching;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Giữ cầu đến khi qua hết, rồi mới dư sáng'**
  String get nightComboKeepsBridgesOpenUntil;

  /// Night relic effect (bell)
  ///
  /// In vi, this message translates to:
  /// **'Lần đầu dùng mỗi điểm điều khiển: giúp 1 mèo gần đó.'**
  String get nightRelicBellInfo;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+1 mèo nhận chuông'**
  String get nightCombo1CatHearsBell;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+1 mèo nhận chuông/cấp (tối đa 3)'**
  String get nightCombo1CatHearsBellMax3;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+25% tầm chuông mỗi cấp'**
  String get nightCombo25BellRangePer;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+50% tầm chuông'**
  String get nightCombo50BellRange;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Hai cầu mở lần đầu đều phát nhịp chuông'**
  String get nightComboBothBridgesOpenedFor;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Lần tự mở lại phát thêm nhịp chuông'**
  String get nightComboAutoReopenRingsBell;

  /// Night relic name (moonPouch)
  ///
  /// In vi, this message translates to:
  /// **'Túi trăng'**
  String get nightRelicMoonPouch;

  /// Night relic effect (moonPouch)
  ///
  /// In vi, this message translates to:
  /// **'Mở đèn/cầu hoặc mồi ngăn lồng lần đầu: hồi trợ thủ 2s. Mây tới: hồi 3s (cách 10s).'**
  String get nightRelicMoonPouchInfo;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Nhịp mở đèn/cầu hồi thêm 2s'**
  String get nightComboLanternBridgeBeatsRecharge;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Mỗi nhịp hồi thêm 1s mỗi cấp'**
  String get nightComboEachBeatRecharges1s;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Thêm hồi trợ thủ mỗi lần cứu mèo'**
  String get nightComboExtraHelperRechargeOn;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Lần cầu tự mở lại cũng phát nhịp hồi'**
  String get nightComboBridgeAutoReopenAlso;

  /// Night relic name (feastCharm)
  ///
  /// In vi, this message translates to:
  /// **'Bùa liên hoàn'**
  String get nightRelicFeastCharm;

  /// Night relic effect (feastCharm)
  ///
  /// In vi, this message translates to:
  /// **'Cứu trong sáng: mèo gần tiến 1 bước. Nối trong 8s: tác động 2 mèo.'**
  String get nightRelicFeastCharmInfo;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+2s nối chuỗi mỗi cấp'**
  String get nightCombo2sChainWindowPer;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+35% tầm lan mỗi cấp'**
  String get nightCombo35SpreadRangePer;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi từ 3: tác động thêm 1 mèo'**
  String get nightComboChainsOf3Affects;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Cùng nối chuỗi cứu để kiếm Nguyệt quang'**
  String get nightComboChainRescuesTogetherTo;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Nhịp ăn do Bùa cũng kéo dài chờ bế cho mèo gần'**
  String get nightComboCharmDrivenMealsAlso;

  /// Night relic name (prism)
  ///
  /// In vi, this message translates to:
  /// **'Lăng kính'**
  String get nightRelicPrism;

  /// Night relic effect (prism)
  ///
  /// In vi, this message translates to:
  /// **'Giao trăng và đèn/lồng: giữ thanh chờ/bế hoặc chốt lồng. Cứu tại đó: +3 Nguyệt quang.'**
  String get nightRelicPrismInfo;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+2 Nguyệt quang mỗi lần cứu ở giao sáng'**
  String get nightCombo2MoonlightPerRescue;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'+1 Nguyệt quang mỗi cấp ở giao sáng'**
  String get nightCombo1MoonlightPerLevel;

  /// Relic + card combo bonus
  ///
  /// In vi, this message translates to:
  /// **'Đốm trăng giao đèn cũng kích hoạt Lăng kính'**
  String get nightComboMoonSpotsCrossingLanterns;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'chưa lưu'**
  String get commonNotYet;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã tải tiến độ từ tài khoản.'**
  String get commonProgressLoadedFromYourAccount;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu tiến độ lên tài khoản.'**
  String get commonProgressSavedToYourAccount;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Tiến độ đã được đồng bộ.'**
  String get commonProgressIsInSync;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Sắp có trên iPhone'**
  String get commonComingSoonOnIphone;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản sẽ có trong bản cập nhật sau.'**
  String get commonAccountComingLater;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang đăng nhập…'**
  String get commonSigningIn;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập bằng Google'**
  String get commonSignInWithGoogle;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang đồng bộ…'**
  String get commonSyncing;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Tự động lưu · lần cuối {time}'**
  String commonAutoSaved(Object time);

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Máy này và tài khoản có tiến độ khác nhau. Giữ bản nào?'**
  String get commonSaveConflict;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Máy này'**
  String get commonThisDevice;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản ({time})'**
  String commonAccountWithTime(Object time);

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get commonSignOut;

  /// account_panel.dart
  ///
  /// In vi, this message translates to:
  /// **'Đổi avatar'**
  String get commonChangeAvatar;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'TIẾN ĐỘ'**
  String get commonProgress;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'CA TRỰC ĐÊM ĐANG KHÓA'**
  String get commonNightShiftIsLocked;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành chương 5 · Góc tối để mở.'**
  String get commonNightShiftUnlockHint;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Để sau'**
  String get commonLater;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'Đi đến chọn màn'**
  String get commonGoToLevels;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'CÂU CÁ'**
  String get commonFishing;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'MÈO PHIÊU LƯU'**
  String get commonCatAdventure;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'DẪN ĐÀN'**
  String get commonLeadHerd;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'TRẠI MÈO'**
  String get commonCatCamp;

  /// home_screen.dart
  ///
  /// In vi, this message translates to:
  /// **'CHƯƠNG 5'**
  String get commonChapter5;

  /// avatar_picker.dart
  ///
  /// In vi, this message translates to:
  /// **'CHỌN AVATAR'**
  String get commonChooseAvatar;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt'**
  String get commonSettings;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Âm thanh'**
  String get commonSound;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản'**
  String get commonAccount;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get commonLanguage;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'CÀI ĐẶT'**
  String get commonSettingsTitle;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Đóng cài đặt'**
  String get commonCloseSettings;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhạc nền'**
  String get commonMusic;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Hiệu ứng'**
  String get commonEffects;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Phát nhạc'**
  String get commonPlayMusic;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Rung'**
  String get commonVibration;

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'{title} {percent} phần trăm'**
  String commonPercentLabel(Object title, Object percent);

  /// audio_settings_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngôn ngữ hiển thị trong game.'**
  String get commonChooseGameLanguage;

  /// paw_loader.dart
  ///
  /// In vi, this message translates to:
  /// **'Đang tải'**
  String get commonLoading;

  /// player_name_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'TÊN CỦA BẠN'**
  String get commonYourName;

  /// player_name_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Nhập tên'**
  String get commonEnterName;

  /// player_name_dialog.dart
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get commonSave;

  /// round_button.dart
  ///
  /// In vi, this message translates to:
  /// **'Quay lại'**
  String get commonBack;

  /// Music attribution and licence links in sound settings
  ///
  /// In vi, this message translates to:
  /// **'Nhạc: Purr Box — Purrple Cat · CC BY 4.0\nhttps://purrplecat.itch.io/cat-nap\nhttps://creativecommons.org/licenses/by/4.0/'**
  String get commonMusicCredits;

  /// Peer location suffix on the fishing map
  ///
  /// In vi, this message translates to:
  /// **' · Trong hang'**
  String get fishInCave;

  /// Time limit in the night mission popup
  ///
  /// In vi, this message translates to:
  /// **'trong {seconds}s'**
  String nightWithinSeconds(Object seconds);

  /// Label beside the boarding mark in the night station
  ///
  /// In vi, this message translates to:
  /// **'TOA '**
  String get nightTrainCar;

  /// Accessibility label for the coin icon
  ///
  /// In vi, this message translates to:
  /// **'Xu'**
  String get commonCoins;

  /// Accessibility label for the night currency icon; not the moonfish species
  ///
  /// In vi, this message translates to:
  /// **'Nguyệt quang'**
  String get commonMoonlight;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
