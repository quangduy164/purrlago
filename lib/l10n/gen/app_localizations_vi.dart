// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get commonBackToHome => 'Về Trang chủ';

  @override
  String get advGoToClone => 'Đến phân thân';

  @override
  String get advVictory => 'CHIẾN THẮNG!';

  @override
  String get advCatMadeItHomeSafely => 'Mèo đã về nhà an toàn';

  @override
  String get commonTime => 'Thời gian';

  @override
  String get advFishCollected => 'Cá thu thập';

  @override
  String get advCoinsEarned => 'Xu nhận được';

  @override
  String commonPlusCoins(Object amount) {
    return '+$amount xu';
  }

  @override
  String get commonPlayAgain => 'Chơi lại';

  @override
  String get commonHome => 'Trang chủ';

  @override
  String get advComboGuide => 'Hướng dẫn combo';

  @override
  String get advComboCards => 'THẺ COMBO';

  @override
  String get advCloseGuide => 'Đóng hướng dẫn';

  @override
  String get advComboHelpSubtitle =>
      'Chọn mèo để xem combo · Trò chơi đang tạm dừng';

  @override
  String get advPlaying => 'ĐANG CHƠI';

  @override
  String advStep(Object step) {
    return 'BƯỚC $step';
  }

  @override
  String get advComboEffect => 'HIỆU ỨNG COMBO';

  @override
  String get advChooseCat => 'CHỌN MÈO';

  @override
  String get advRoleShadow => 'BÓNG TỐI';

  @override
  String get advRoleShadowInfo =>
      'Dịch chuyển linh hoạt, đánh lạc hướng đối thủ.';

  @override
  String get advRoleFrost => 'BĂNG GIÁ';

  @override
  String get advRoleFrostInfo => 'Đóng băng vật cản, mở lối qua suối.';

  @override
  String get advRoleDefense => 'PHÒNG THỦ';

  @override
  String get advRoleDefenseInfo => 'Đỡ đòn, đẩy lùi và phản công.';

  @override
  String get advRoleSupport => 'HỖ TRỢ';

  @override
  String get advRoleSupportInfo => 'Hồi phục, hút vật phẩm và gọi sấm sét.';

  @override
  String get advRoleFirepower => 'HỎA LỰC';

  @override
  String get advRoleFirepowerInfo => 'Bứt tốc và dùng lửa phá chướng ngại.';

  @override
  String get advLoadCatsFailed => 'Không tải được mèo. Hãy thử lại.';

  @override
  String get advSkillSet => 'BỘ KỸ NĂNG';

  @override
  String get advLoading => 'ĐANG TẢI';

  @override
  String get commonStart => 'BẮT ĐẦU';

  @override
  String advSkillCooldown(Object skill, Object seconds) {
    return '$skill · Hồi chiêu $seconds giây';
  }

  @override
  String get advMainSkillPrefix => 'Chiêu chính · ';

  @override
  String get advFireDragonAppears => 'RỒNG LỬA XUẤT HIỆN!';

  @override
  String get advDefeatDragonToGetHome => 'Đánh bại rồng để về nhà';

  @override
  String get advCheckpointSaved => 'Đã lưu checkpoint';

  @override
  String get advCloneBlast => 'ẢNH NỔ!';

  @override
  String get advBlessing => 'PHÚC LÀNH!';

  @override
  String get advReflectRoar => 'GẦM PHẢN CHẤN!';

  @override
  String get advInferno => 'BÙNG CHÁY!';

  @override
  String get advIceBreak => 'PHÁ BĂNG!';

  @override
  String get advEliteLightning => 'SÉT TINH ANH!';

  @override
  String get advEnragedDragon => 'RỒNG CUỒNG NỘ';

  @override
  String get advFireDragon => 'RỒNG LỬA';

  @override
  String get advTiredScratchIt => 'MỆT! CÀO ĐI!';

  @override
  String advPhase(Object phase) {
    return 'GIAI ĐOẠN $phase';
  }

  @override
  String get advSkillFireball => 'Cầu lửa';

  @override
  String get advSkillFlameBreath => 'Phun lửa';

  @override
  String get advSkillFireBomb => 'Bom lửa';

  @override
  String get advSkillShadowStep => 'Dịch chuyển bóng';

  @override
  String get advSkillDecoy => 'Phân thân';

  @override
  String get advSkillTimeStop => 'Ngưng thời gian';

  @override
  String get advSkillIceShard => 'Mũi băng';

  @override
  String get advSkillFrostNova => 'Vùng băng giá';

  @override
  String get advSkillIceBridge => 'Cầu băng';

  @override
  String get advSkillRoar => 'Tiếng gầm';

  @override
  String get advSkillStoneWall => 'Tường đá';

  @override
  String get advSkillReflect => 'Phản đòn';

  @override
  String get advSkillMagnet => 'Móng nam châm';

  @override
  String get advSkillCatEye => 'Mắt mèo';

  @override
  String get advSkillBolt => 'Sấm sét';

  @override
  String get advRoadFence => 'Đường đất';

  @override
  String get advRoadGarden => 'Vườn sau';

  @override
  String get advRoadStream => 'Bờ suối';

  @override
  String get advRoadBamboo => 'Rừng tre';

  @override
  String get advRoadField => 'Cánh đồng';

  @override
  String get advRoadBridge => 'Cầu gỗ';

  @override
  String get advRoadVillage => 'Làng nhỏ';

  @override
  String get advRoadLane => 'Ngõ về nhà';

  @override
  String get herdHeavy => 'NẶNG';

  @override
  String get herdDragJoystickToMoveCat =>
      'Kéo joystick để di chuyển mèo có dấu vàng.';

  @override
  String get herdGetCloseToCatsTo =>
      'Đến gần mèo để rủ vào đàn. Đi vòng qua đá nhé!';

  @override
  String get herdLeadWholeHerdIntoGlowing =>
      'Dẫn cả đàn vào vòng sáng trước nhà.';

  @override
  String get herdEnoughFriendsHeadHomeOr =>
      'Đủ bạn rồi! Về nhà hoặc ghé cụm thưởng';

  @override
  String herdHouseProgress(Object count, Object needed) {
    return 'Đàn có $count/$needed bạn để mở nhà';
  }

  @override
  String herdHouseLocked(Object missing) {
    return 'Nhà chưa mở! Đón thêm $missing bạn nữa';
  }

  @override
  String herdBroughtHomeGolden(Object count, Object bonus) {
    return 'Đã dẫn $count bạn về nhà! Bé Vàng +$bonus điểm';
  }

  @override
  String herdBroughtFriendsHome(Object count) {
    return 'Đã dẫn $count bạn về nhà!';
  }

  @override
  String get herdSulkyIsUpsetChaseIt =>
      'Bé Hay Dỗi giận rồi! Đuổi theo đứng cạnh để dỗ';

  @override
  String get herdChubbyJoinedWalksSlowlyAnd =>
      'Bé Mập vào đàn! Đi chậm, lên băng mỏng nặng bằng hai bé';

  @override
  String get herdChubbyJoinedWalksSlowlyAnd2 =>
      'Bé Mập vào đàn! Đi chậm và mau nóng hơn';

  @override
  String get herdChubbyJoinedWholeHerdSlows =>
      'Bé Mập vào đàn! Cả đàn đi chậm lại một chút';

  @override
  String get herdCuriousJoinedWhenYouSee =>
      'Bé Tò Mò vào đàn! Thấy dấu ! là bé sắp chạy theo bướm';

  @override
  String get herdSleepyWokeUp => 'Bé Ngủ Say dậy rồi! Đi thôi';

  @override
  String herdGoldenJoinedBringItHome(Object bonus) {
    return 'Bé Vàng vào đàn! Đưa bé về nhà để được thêm $bonus điểm';
  }

  @override
  String get herdShyJoinedWatchOutFor =>
      'Bé Nhát Gan vào đàn! Coi chừng tiếng còi tàu';

  @override
  String get herdSulkyJoined =>
      'Bé Hay Dỗi vào đàn! Đừng bỏ rơi bé, bé giận lâu lắm';

  @override
  String get herdShyCalmed => 'Bé Nhát Gan hết sợ rồi, đi tiếp thôi!';

  @override
  String herdTrainLeftCatsWereLeft(Object count) {
    return 'Tàu chạy rồi! $count bé bị bỏ lại sân ga';
  }

  @override
  String get herdLastStopEveryoneOffTrain => 'Ga cuối! Mời cả đàn xuống tàu';

  @override
  String get herdTootShyGotScaredAnd => 'Tuuu! Bé Nhát Gan sợ quá chạy đi trốn';

  @override
  String get herdChubbyIsStuckInCat =>
      'Bé Mập kẹt ở cửa mèo! Đi cửa lớn với bé nhé';

  @override
  String herdGateClosedCatsGotLocked(Object count) {
    return 'Cổng đóng mất rồi! $count bé bị nhốt lại';
  }

  @override
  String get herdChubbyIsSittingOnPlate =>
      'Bé Mập ngồi đè bàn đạp, cổng chuồng gà mở rồi!';

  @override
  String get herdCatIsHoldingPlateGate =>
      'Một bé ngồi giữ bàn đạp, cổng mở rồi! Nhớ quay lại đón bé';

  @override
  String get herdSulkyCalmed => 'Bé Hay Dỗi hết giận rồi!';

  @override
  String get herdHonkHonkGeeseScatteredWhole =>
      'Quác quác! Ngỗng đuổi cả đàn chạy tán loạn';

  @override
  String get herdRobotVacuumBumpedYouHerd =>
      'Robot hút bụi húc trúng! Đàn chạy tán loạn';

  @override
  String get herdCuckooSleepyWokeUpWith =>
      'Cúc cu! Bé Ngủ Say giật mình tỉnh dậy';

  @override
  String get herdSleepyIsSnoringStandNext =>
      'Bé Ngủ Say đang ngáy... đứng cạnh để gọi bé dậy';

  @override
  String get herdCuriousGotLuredAwayBy =>
      'Bé Tò Mò bị cuộn len, đĩa cá dụ mất rồi!';

  @override
  String get herdCuriousRanAfterButterflyGo =>
      'Bé Tò Mò chạy theo bướm rồi! Quay lại đón bé nhé';

  @override
  String get herdSandstormFromLeftHideBehind =>
      'Bão cát từ bên trái! Nấp sau đá hoặc lều';

  @override
  String get herdSandstormFromRightHideBehind =>
      'Bão cát từ bên phải! Nấp sau đá hoặc lều';

  @override
  String get herdCatGotTooHotAnd =>
      'Có bé nóng quá phải ngồi nghỉ! Quay lại đón khi bé hết mệt';

  @override
  String herdIceBrokeCatsFellIn(Object count) {
    return 'Băng vỡ! $count bé rơi xuống nước, đang run cầm cập';
  }

  @override
  String get herdVendorShooedYouWaitUntil =>
      'Bị bác bán hàng xua! Chờ bác quay đi hoặc đèn tắt nhé';

  @override
  String get herdLeaderIsTired => 'Mèo đầu đàn mệt rồi!';

  @override
  String get herdCrashGoBackAndFind => 'Va chạm! Quay lại tìm các bạn';

  @override
  String get herdTailOfHerdScatteredGo =>
      'Đuôi đàn bị tản ra! Quay lại đón các bạn';

  @override
  String get herdWestStation => 'GA TÂY';

  @override
  String get herdEastStation => 'GA ĐÔNG';

  @override
  String get herdCatStation => 'GA MÈO';

  @override
  String get herdStuck => 'Kẹt!';

  @override
  String get herdHmph => 'Hứ!';

  @override
  String get herdCuckoo => 'Cúc cu!';

  @override
  String get herdChubby => 'Bé Mập';

  @override
  String get herdCurious => 'Bé Tò Mò';

  @override
  String get herdSleepy => 'Bé Ngủ Say';

  @override
  String get herdGolden => 'Bé Vàng';

  @override
  String get herdShy => 'Bé Nhát Gan';

  @override
  String get herdSulky => 'Bé Hay Dỗi';

  @override
  String get herdChooseRegion => 'CHỌN VÙNG KHÁM PHÁ';

  @override
  String get herdPractice => 'TẬP CHƠI';

  @override
  String herdRegionLocked(Object name, Object region) {
    return '$name, đang khóa. Hãy qua vùng $region trước';
  }

  @override
  String herdPlayRegion(Object name) {
    return 'Chơi $name';
  }

  @override
  String herdRegion(Object number) {
    return 'VÙNG $number';
  }

  @override
  String herdClearRegion(Object region) {
    return 'QUA VÙNG $region';
  }

  @override
  String get commonPlay => 'CHƠI';

  @override
  String get herdPracticeComplete => 'TẬP CHƠI HOÀN TẤT!';

  @override
  String get herdWholeHerdIsHome => 'CẢ ĐÀN VỀ NHÀ!';

  @override
  String get herdHomeSafe => 'ĐÃ VỀ NHÀ AN TOÀN!';

  @override
  String get herdTryAgain => 'THỬ LẠI NÀO!';

  @override
  String get herdTutorialDoneInfo =>
      'Bạn đã sẵn sàng dẫn đàn khám phá các vùng đất.';

  @override
  String herdYouBroughtFriendsHome(Object count) {
    return 'Bạn đã đưa $count người bạn về nhà.';
  }

  @override
  String get herdLostInfo => 'Mèo mệt rồi. Cùng thử một hành trình mới nhé!';

  @override
  String herdOnMainMapsPickUp(Object count) {
    return 'Ở bản đồ chính, đón ít nhất $count mèo để mở nhà.';
  }

  @override
  String herdPickUpAtLeastCats(Object count) {
    return 'Đón ít nhất $count mèo, tránh nguy hiểm rồi về nhà.';
  }

  @override
  String get herdNoOneLeftBehindWhole =>
      'Không bỏ lại bạn nào — cả đàn đã về an toàn!';

  @override
  String herdNextTimeTryToGather(Object count) {
    return 'Lượt sau, thử đón đủ $count mèo để tăng điểm nhé!';
  }

  @override
  String get herdComplete => 'HOÀN THÀNH';

  @override
  String get herdNotComplete => 'CHƯA HOÀN THÀNH';

  @override
  String get herdBroughtHome => 'Đã về nhà';

  @override
  String get herdScore => 'Điểm số';

  @override
  String herdRegionClearBonusCoins(Object amount) {
    return 'Thưởng hoàn thành vùng: +$amount xu';
  }

  @override
  String get herdMap => 'Bản đồ';

  @override
  String get herdChooseMap => 'CHỌN BẢN ĐỒ';

  @override
  String get commonPlayAgainCaps => 'CHƠI LẠI';

  @override
  String get herdRideTrain => 'Đi nhờ tàu';

  @override
  String get herdTrainsStopWithDoorsOpen =>
      'Tàu dừng mở cửa 4 giây. Đi xuyên qua toa sang sân bên kia, hoặc ở lại toa để sang ga Đông.';

  @override
  String get herdRunsToHideUnderBench =>
      'Nghe còi tàu là chạy trốn dưới ghế. Đứng cạnh một lúc để dỗ bé ra.';

  @override
  String get herdGatePlate => 'Bàn đạp giữ cổng';

  @override
  String get herdFirstCatToStepOn =>
      'Bé đầu tiên bước lên bàn đạp sẽ ngồi giữ cổng chuồng. Ra rồi nhớ quay lại đón bé.';

  @override
  String get herdChubbyHelps => 'Bé Mập có ích!';

  @override
  String get herdOnlyChubbyCanPressDown =>
      'Bàn đạp nặng ở chuồng gà chỉ Bé Mập đè xuống nổi.';

  @override
  String get herdSulksAndWalksOffIf =>
      'Bị bỏ lại là giận, quay lưng bỏ đi. Đuổi theo đứng cạnh để dỗ. Bé không chịu giữ cổng.';

  @override
  String get herdGeese => 'Đàn ngỗng';

  @override
  String get herdPatrolFieldsBumpIntoThem =>
      'Đi tuần ngoài đồng. Đụng phải là cả đàn chạy tán loạn.';

  @override
  String get herdWalksSlowlyAndSlowsWhole =>
      'Đi chậm, kéo cả đàn chậm theo. Không chui lọt cửa mèo nhỏ.';

  @override
  String get herdStandNextToItFor =>
      'Đứng cạnh một lúc để gọi dậy, hoặc chờ đồng hồ cúc cu reo.';

  @override
  String get herdRunsOffToPlayWhen =>
      'Thấy cuộn len, đĩa cá hay bướm là bỏ đàn chạy đi chơi.';

  @override
  String get herdRareBringItHomeFor =>
      'Hiếm có! Đưa bé về nhà được thêm 30 điểm.';

  @override
  String get herdWelcomeToStation => 'CHÀO MỪNG ĐẾN NHÀ GA';

  @override
  String get herdWelcomeToFarm => 'CHÀO MỪNG ĐẾN NÔNG TRẠI';

  @override
  String get herdMeetQuirkyCats => 'GẶP CÁC BÉ CÓ TÍNH CÁCH';

  @override
  String get herdAnyCatThatMissesTrain =>
      'Lên tàu thiếu bé nào là bé đó bị bỏ lại sân ga!';

  @override
  String get herdPennedCatsCanOnlyGet =>
      'Mèo trong chuồng chỉ ra được khi có bé giữ cổng mở.';

  @override
  String get herdGrandmaIntro =>
      'Nhà bà ngoại có vài bé hơi \"khó chiều\". Nhìn dấu trên đầu để nhận ra nhé!';

  @override
  String get herdEnterStation => 'VÀO GA';

  @override
  String get herdEnterFarm => 'VÀO TRẠI';

  @override
  String get herdEnterHouse => 'VÀO NHÀ';

  @override
  String get herdStuckCaps => 'KẸT!';

  @override
  String get herdMapTutorial => 'SÂN TẬP DẪN ĐÀN';

  @override
  String get herdMapTutorialHint =>
      'Tập joystick, né các tảng đá và đón đủ 12 bé về nhà.';

  @override
  String get herdMapPlayground => 'SÂN ĐỒ CHƠI';

  @override
  String get herdMapPlaygroundHint =>
      'Len qua khối gỗ, canh xe chạy vòng và né bóng nảy. Bóng chỉ đẩy lệch đàn, không mất mạng.';

  @override
  String get herdMapNightMarket => 'PHỐ CHỢ ĐÊM';

  @override
  String get herdMapNightMarketHint =>
      'Bác bán hàng thấy mèo trong vùng sáng sẽ xua cả đàn. Chờ bác quay đi hoặc đèn lồng tắt rồi lẻn qua.';

  @override
  String get herdMapDunes => 'ĐỒI CÁT';

  @override
  String get herdMapDunesHint =>
      'Nắng làm mèo trong đàn nóng dần; đi qua bóng râm để mát lại. Bão cát có báo trước: nấp sau đá hoặc lều.';

  @override
  String get herdMapSnow => 'XỨ TUYẾT';

  @override
  String get herdMapSnowHint =>
      'Băng mỏng trên hồ chỉ chịu được ít mèo: đàn đông đi qua sẽ làm băng nứt vỡ. Làn trượt một chiều đưa đàn đi rất nhanh.';

  @override
  String get herdMapGrandma => 'NHÀ BÀ NGOẠI';

  @override
  String get herdMapGrandmaHint =>
      'Bé Mập không chui lọt cửa mèo. Đồng hồ cúc cu reo sẽ gọi Bé Ngủ Say dậy. Né robot hút bụi!';

  @override
  String get herdMapStation => 'NHÀ GA TÀU NHỎ';

  @override
  String get herdMapStationHint =>
      'Tàu dừng mở cửa vài giây: dẫn cả đàn lên toa để qua đường ray hoặc đi nhờ sang ga bên kia. Còi tàu làm Bé Nhát Gan chạy trốn!';

  @override
  String get herdMapFarm => 'NÔNG TRẠI BÁC BA';

  @override
  String get herdMapFarmHint =>
      'Bé đầu tiên bước lên bàn đạp sẽ ngồi giữ cổng. Bàn đạp chuồng gà chỉ Bé Mập đè nổi. Né đàn ngỗng!';

  @override
  String get campTimeUpBanner => 'HẾT GIỜ RỒI!';

  @override
  String get campVanNotHere => 'Xe cứu hộ chưa tới, chờ xe đỗ rồi thả lên';

  @override
  String campBossAppears(Object name) {
    return 'Trùm $name xuất hiện!';
  }

  @override
  String get commonBossAppears => 'Trùm xuất hiện!';

  @override
  String get campCatEscaped => 'MÈO ĐÃ CHẠY MẤT!';

  @override
  String get commonOutOfFish => 'HẾT CÁ RỒI!';

  @override
  String get campFishFloatedAwayDropIt => 'Cá trôi mất! Thả trên chỗ khô nhé';

  @override
  String get campOnlyPlaceFishInMarked =>
      'Chỉ đặt cá trong vùng đánh dấu trên mái giữa';

  @override
  String get campCatsCantReach => 'Mèo không tới được chỗ này';

  @override
  String get campBedIsAboutToMove => 'Ổ sắp dời chỗ!';

  @override
  String campCatBonded(Object name) {
    return '$name đã thân thiết với bạn!';
  }

  @override
  String campAte(Object name, Object fish, Object affection) {
    return '$name ăn $fish · +$affection';
  }

  @override
  String get campSaveNameFailed => 'Chưa lưu được tên. Hãy thử lại.';

  @override
  String get campShop => 'CỬA HÀNG';

  @override
  String get campFishBasket => 'GIỎ CÁ';

  @override
  String get campBond => 'THÂN THIẾT';

  @override
  String get campNameYourCat => 'ĐẶT TÊN CHO MÈO';

  @override
  String get campRenameCat => 'ĐỔI TÊN MÈO';

  @override
  String get campCatNameLabel => 'Tên của bé';

  @override
  String get campLeaveEmptyToUseBreed => 'Để trống để dùng tên giống mèo.';

  @override
  String campAdoptCoins(Object price) {
    return 'ĐÓN VỀ · $price XU';
  }

  @override
  String get campSaveName => 'LƯU TÊN';

  @override
  String get commonCat => 'Mèo';

  @override
  String get campInCamp => '✓ Đang ở trại';

  @override
  String get campBuyCatFailed =>
      'Chưa mua được mèo. Hãy kiểm tra số xu và thử lại.';

  @override
  String get campOwned => '✓ Đã có';

  @override
  String campBasketFishInfo(Object label, Object affection, Object left) {
    return '$label · +$affection thân thiết · Còn $left';
  }

  @override
  String campBasketFishHint(Object label, Object left) {
    return '$label, còn $left, kéo vào mèo để cho ăn';
  }

  @override
  String campDropOntoCatToFeed(Object fish) {
    return 'Thả lên bé mèo để cho ăn $fish';
  }

  @override
  String campFeed(Object target, Object affection) {
    return 'Thả cho $target ăn · +$affection';
  }

  @override
  String get campBondTitle => 'ĐỘ THÂN THIẾT';

  @override
  String get campPetCatOrFeedIt =>
      'Vuốt ve hoặc cho ăn cá trong giỏ để tăng độ thân thiết';

  @override
  String campRename(Object name) {
    return 'Đổi tên $name';
  }

  @override
  String get campBuyInShop => 'Mua ở cửa hàng';

  @override
  String get campBonded => 'Thân thiết ♥';

  @override
  String get commonContinue => 'TIẾP TỤC';

  @override
  String get campNextLevel => 'MÀN TIẾP';

  @override
  String get campBackToLevels => 'Về chọn màn';

  @override
  String get campNightGoalsTips => 'Nhiệm vụ và hướng dẫn đêm này';

  @override
  String get campHowToCatchCats => 'CÁCH BẮT MÈO';

  @override
  String get campGotIt => 'ĐÃ HIỂU';

  @override
  String get campPractice => 'TẬP';

  @override
  String get commonNightShift => 'CA TRỰC ĐÊM';

  @override
  String get campPracticeLevel => 'MÀN TẬP';

  @override
  String get campWellDone => 'GIỎI LẮM!';

  @override
  String get campHomeSafe => 'VỀ NHÀ RỒI!';

  @override
  String get commonNewRecord => 'KỶ LỤC MỚI!';

  @override
  String commonBestNightCats(Object bestNight, Object bestNightCats) {
    return 'Kỷ lục: đêm $bestNight · $bestNightCats mèo';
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
    return 'Trụ tới đêm $night · cứu $totalRescued mèo\nKiếm $earnedMoonlight Nguyệt quang · $length cổ vật\nVí còn $silver (kết thúc lượt) · Thưởng phụ: $coins xu\n$record';
  }

  @override
  String get campYouAlreadyKnowHowTo => 'Bạn đã biết cách bắt mèo này rồi';

  @override
  String campRescueCatsCoins(Object count, Object coins) {
    return 'Cứu đủ $count mèo · +$coins xu';
  }

  @override
  String campRescuedCatsTryAgain(Object rescued, Object total) {
    return 'Đã cứu $rescued/$total mèo · thử lại nhé!';
  }

  @override
  String get campDaybreak => 'TRỜI SÁNG';

  @override
  String get campDawnHasCome => 'Bình minh đã tới';

  @override
  String get campTimeUp => 'HẾT GIỜ';

  @override
  String get campOutOfTime => 'Hết thời gian';

  @override
  String get campOutOfFish => 'HẾT CÁ';

  @override
  String get campOutOfBaitFish => 'Đã hết cá mồi';

  @override
  String get campEscaped => 'CHẠY';

  @override
  String get campHid => 'TRỐN';

  @override
  String get campCatRanAway => 'Mèo đã chạy mất';

  @override
  String get campNightsReached => 'ĐÊM ĐẠT TỚI';

  @override
  String get campCatsRescued => 'MÈO ĐÃ CỨU';

  @override
  String get campMoonlight => 'NGUYỆT QUANG';

  @override
  String get campCoinsEarned => 'XU NHẬN';

  @override
  String campBonusCoins(Object coins) {
    return 'Thưởng phụ: +$coins xu';
  }

  @override
  String get campNewRecord => 'KỶ LỤC MỚI';

  @override
  String get campBackToHome => 'Về trang chủ';

  @override
  String get campHome => 'TRANG CHỦ';

  @override
  String get commonLevels => 'CHỌN MÀN';

  @override
  String campChapter(Object number) {
    return 'CHƯƠNG $number';
  }

  @override
  String get campLocked => 'Chưa mở khóa';

  @override
  String get campAll5CatBreeds => 'Đủ 5 giống mèo';

  @override
  String campGoalTimeLeft(Object seconds) {
    return 'Còn ít nhất ${seconds}s';
  }

  @override
  String get campGoalNoStartle => 'Không mèo nào giật mình';

  @override
  String campGoalFishMax(Object count) {
    return 'Dùng tối đa $count cá';
  }

  @override
  String get campGoalNoWrongBed => 'Không thả nhầm ổ';

  @override
  String get campGoalNoWrongDish => 'Không đưa sai món';

  @override
  String get campGoalNoScaredHimalayan => 'Không làm Himalaya sợ chạy về bụi';

  @override
  String get campGoalNoYarnKnock => 'Không để mèo khác hất len';

  @override
  String get campGoalBossRhythm => 'Chạm trùm đúng nhịp';

  @override
  String get campSurviveAsManyNightsAs => 'Trụ qua càng nhiều đêm';

  @override
  String campGetCatsIntoRescueVan(Object count) {
    return 'Đưa $count mèo lên xe cứu hộ';
  }

  @override
  String campRescueCatsIntoBeds(Object count, Object beds) {
    return 'Cứu $count mèo vào $beds ổ';
  }

  @override
  String campBoss(Object name) {
    return 'Trùm: $name';
  }

  @override
  String get campDragDishScottishIsThinking =>
      'Kéo đúng món Scottish đang nghĩ trong bong bóng';

  @override
  String get campDropYarnBallForCalico =>
      'Thả cuộn len cho Tam thể chơi; mèo khác ở gần cũng chạy theo';

  @override
  String get campNoBedsWaitForRescue =>
      'Không có ổ! Chờ xe cứu hộ đỗ rồi thả mèo lên xe';

  @override
  String get campWholeBossFamilyArrivesOne =>
      'Cả nhà trùm kéo đến, từng con một';

  @override
  String campOnlyBaitFish(Object count) {
    return 'Chỉ có $count cá mồi';
  }

  @override
  String get campCatsArriveInWaves => 'Mèo đến từng đợt';

  @override
  String get campBedsWillMoveAround => 'Các ổ sẽ dời chỗ';

  @override
  String get campLightsOutDropFishTo => 'Tắt đèn! Thả cá để soi đường';

  @override
  String get campBooOverHere => 'Hù! Ở đây nè!';

  @override
  String get campChubbyOrangeCatMustEat =>
      'Mèo cam béo phải ăn 3 cá, no rồi sẽ về ổ rơm ngủ, ngủ rồi mới bế được';

  @override
  String get campGhostBlackCatHopsBetween =>
      'Mèo đen bóng ma nhảy giữa các góc tối; dấu chân tím chỉ chỗ sắp hiện';

  @override
  String get campWildCalicoTapOnYellow =>
      'Tam thể quậy: chạm đúng nhịp vòng vàng 6 lần, sai nhịp mất 1 lần và bé hất len';

  @override
  String get campVeryShyHimalayanSneaksFrom =>
      'Himalaya siêu nhát lẻn từ bụi này sang bụi khác: thả cá thật xa để chặn đường';

  @override
  String get campGourmetScottishOrders3Dishes =>
      'Scottish sành ăn gọi 3 món theo thứ tự, ăn xong món đầu sẽ đổi ý';

  @override
  String get campChubbyOrangeCatMustEat2 => 'Mèo cam béo phải ăn 3 cá';

  @override
  String get campVeryShyHimalayan2Fish =>
      'Himalaya siêu nhát: 2 cá, đặt thật xa';

  @override
  String get campGourmetScottishMustEat4 => 'Scottish sành ăn phải ăn 4 cá';

  @override
  String get campWildCalicoTap6Times => 'Tam thể quậy: chạm 6 lần liền';

  @override
  String get campGhostBlackCat2Fish => 'Mèo đen bóng ma: 2 cá ở chỗ thật vắng';

  @override
  String get campBossCat => 'Mèo trùm';

  @override
  String get advComboCloneBlast => 'Ảnh nổ';

  @override
  String get advComboPlaceCloneThenTeleportFrom =>
      'Đặt phân thân rồi dịch chuyển từ hoặc vào vùng phân thân';

  @override
  String get advComboPlaceCloneWithin4Seconds =>
      'Đặt phân thân. Trong 4 giây, bấm lại chiêu 2 để đến phân thân một lần.';

  @override
  String get advComboUseSkill1FromInside =>
      'Dùng chiêu 1 từ trong vùng hoặc đáp vào vùng phân thân để kích nổ.';

  @override
  String get advComboTeleportingFromOrIntoClone =>
      'Dịch chuyển từ hoặc vào vùng phân thân đều kích nổ. Chiêu 2 chỉ dịch chuyển, không kích nổ. Combo gây 6 sát thương lên rồng.';

  @override
  String get advComboIceBreak => 'Phá băng';

  @override
  String get advComboFreezeTargetThenFireIce =>
      'Đóng băng mục tiêu rồi bắn Mũi băng';

  @override
  String get advComboUseFrostZoneOrIce =>
      'Dùng Vùng băng giá hoặc Lăn băng đến gần mục tiêu để đóng băng.';

  @override
  String get advComboHitTargetWithIceSpike =>
      'Bắn Mũi băng trúng mục tiêu trước khi băng tan.';

  @override
  String get advComboRollLeavesSmallIceZone =>
      'Lăn tạo vùng băng nhỏ tại điểm đáp. Mũi băng phá địch đóng băng, gây 3 sát thương lên rồng rồi làm tan băng.';

  @override
  String get advComboReflectRoar => 'Gầm phản chấn';

  @override
  String get advComboActivateCounterThenRoarTo =>
      'Bật Phản đòn rồi Gầm đẩy đá vào địch';

  @override
  String get advComboActivateCounterYouCanAlso =>
      'Bật Phản đòn; có thể bật thêm Khiên phản chấn để đỡ đòn.';

  @override
  String get advComboUseRoarOrLetShield =>
      'Dùng Tiếng gầm hoặc để khiên vỡ, đẩy đá vào địch.';

  @override
  String get advComboShieldBlocksOneHitAnd =>
      'Khiên đỡ một đòn rồi đẩy đá. Có Phản đòn, đá gây 4 sát thương lên rồng trong 2,5 giây và không hại mèo.';

  @override
  String get advComboEliteLightning => 'Sét tinh anh';

  @override
  String get advComboActivateCatEyeThenHit =>
      'Bật Mắt mèo rồi Sét trúng địch ở gần';

  @override
  String get advComboActivateCatEyeUseBlessing =>
      'Bật Mắt mèo. Dùng Phúc lành để kéo dài thêm 2 giây một lần.';

  @override
  String get advComboStrikeTargetWithThunderboltWhile =>
      'Thả Sấm sét trúng mục tiêu khi Mắt mèo còn hiệu lực.';

  @override
  String get advComboLightningDeals6DamageTo =>
      'Sét gây 6 sát thương lên rồng, giảm 2 giây hồi chiêu. Phúc lành hồi 1 tim; đầy máu nhận khiên 3 giây.';

  @override
  String get advComboInferno => 'Bùng cháy';

  @override
  String get advComboDropBombThenShootFireball =>
      'Bom rơi rồi bắn Cầu lửa vào vùng cháy';

  @override
  String get advComboDropFireBombOnTarget =>
      'Thả Bom lửa vào mục tiêu, chờ bom nổ tạo vùng cháy.';

  @override
  String get advComboShootFireballOrActivateFire =>
      'Bắn Cầu lửa, hoặc bật Bứt tốc lửa rồi Phun lửa vào vùng cháy.';

  @override
  String get advComboBombExplodesOnceMoreDealing =>
      'Bom nổ thêm một lần, gây 6 sát thương lên rồng. Khi đang bứt tốc, Phun lửa cũng kích nổ được bom.';

  @override
  String get campSayCatchMe => 'Đố anh bắt được em!';

  @override
  String get campQuickHurryUp => 'Nhanh tay lên nào!';

  @override
  String get campMissedMe => 'Bắt hụt rồi nha!';

  @override
  String get campPeekabooWhereAmI => 'Ú òa! Em đâu rồi?';

  @override
  String get campSayNowYouSee => 'Thoắt ẩn, thoắt hiện!';

  @override
  String get campSayNotInsured => 'Nhẹ tay, em chưa mua bảo hiểm!';

  @override
  String get campMindIfIHitchRide => 'Đi nhờ một đoạn nha!';

  @override
  String get campWrongHouseHuman => 'Nhầm nhà rồi sen ơi!';

  @override
  String get campSayFengShui => 'Ổ này chưa hợp phong thủy!';

  @override
  String get campSayTakeBed => 'Chốt ổ này nha!';

  @override
  String get campAreMealsIncludedHere => 'Ở đây có bao ăn không?';

  @override
  String get campQuietPeek => 'Yên tĩnh rồi… ló ra chút thôi';

  @override
  String get campTooNoisyBackToBush => 'Ồn quá! Về bụi thôi!';

  @override
  String get campFoundMe => 'Bị tìm thấy rồi!';

  @override
  String get campTooNoisy => 'Ồn quá!';

  @override
  String get campOrangeCatIsFullAnd =>
      'Mèo cam no bụng ngủ khò rồi! Giữ và kéo mèo vào ổ';

  @override
  String get campCalicoIsTiredFromPlaying =>
      'Tam thể chơi mệt rồi! Giữ và kéo mèo vào ổ';

  @override
  String campGreenBarIsUpHold(Object name) {
    return 'Thanh xanh hiện rồi! Giữ và kéo $name vào ổ';
  }

  @override
  String campIsComingToEatFish(Object name) {
    return '$name đang đến ăn cá…';
  }

  @override
  String get campShyHimalayanDropFishOutside =>
      'Himalaya nhút nhát: thả cá NGOÀI vòng tròn, xa mèo ra';

  @override
  String get campPickyScottishFeedCat2 =>
      'Scottish kén ăn: cho mèo ăn 2 con cá';

  @override
  String campOnly2Drop1More(Object meals) {
    return 'Mới $meals/2 thôi! Thả thêm 1 con cá nữa';
  }

  @override
  String campCalicoWantsPlay(Object playTaps, Object calicoTaps) {
    return 'Tam thể không thèm cá! Chạm vào mèo 3 lần ($playTaps/$calicoTaps)';
  }

  @override
  String get campLonelyBlackCatOnlyEats =>
      'Mèo đen cô độc: chỉ ăn cá ở chỗ không có mèo khác';

  @override
  String get campHungryOrangeCatDragFish =>
      'Mèo cam ham ăn: kéo cá ở dưới đến cạnh mèo để cho ăn';

  @override
  String commonNight(Object night) {
    return 'ĐÊM $night';
  }

  @override
  String get commonBossNight => 'Có trùm';

  @override
  String campRefuseDish(Object dish, Object wanted) {
    return 'Không ăn $dish đâu! Muốn $wanted cơ';
  }

  @override
  String get campEekYouStartledMe => 'Á! Giật cả mình!';

  @override
  String get campSoFullTimeToNap => 'No căng bụng! Về ổ rơm ngủ thôi…';

  @override
  String campChangedMyMindNowI(Object label) {
    return 'Đổi ý rồi! Giờ muốn $label cơ';
  }

  @override
  String campYumNextDish(Object label) {
    return 'Ngon! Món tiếp: $label';
  }

  @override
  String get campBigBellyMoreFish => 'Bụng to lắm, thêm cá!';

  @override
  String get campNotFullYetMoreFish => 'Chưa no! Thêm cá nữa đi!';

  @override
  String get campSoFullZzz => 'No quá… khò khò';

  @override
  String get campBlessedAndWellBehaved => 'Được ban phước, ngoan rồi!';

  @override
  String get campZzzPickMeUp => 'Khò khò… bế em đi';

  @override
  String get campRolling => 'Lăn nè!';

  @override
  String get campYarnTapToBeatWith => 'Len! Chạm theo nhịp với em nào!';

  @override
  String get campPlayingWithYarnIsFun => 'Chơi len vui quá… mệt rồi';

  @override
  String get campOffBeatHmph => 'Sai nhịp rồi! Hứ!';

  @override
  String get campOffBeat => 'Sai nhịp rồi!';

  @override
  String get campPlayMore => 'Chơi nữa đi!';

  @override
  String get campTiredPickMe => 'Mệt rồi, bế em đi…';

  @override
  String get campBreedOrange => 'Mèo cam';

  @override
  String get campBreedOrangeTrait => 'Ham ăn';

  @override
  String get campBreedOrangeHow =>
      'Cho ăn 1 con cá. Ăn xong mèo ngủ khò rất lâu, cứ thong thả bế vào ổ.';

  @override
  String get advMainSkillSprint => 'Bứt tốc lửa';

  @override
  String get campBreedBlack => 'Mèo đen';

  @override
  String get campBreedBlackTrait => 'Cô độc';

  @override
  String get campBreedBlackHow =>
      'Chỉ ăn cá ở chỗ vắng: quanh con cá không được có mèo khác.';

  @override
  String get advMainSkillVanish => 'Hóa bóng';

  @override
  String get campBreedHimalaya => 'Himalaya';

  @override
  String get campBreedHimalayaTrait => 'Nhút nhát';

  @override
  String get campBreedHimalayaHow =>
      'Đặt cá cách xa mèo. Đặt sát quá mèo giật mình bỏ chạy.';

  @override
  String get advMainSkillRoll => 'Lăn băng';

  @override
  String get campBreedScottish => 'Scottish';

  @override
  String get campBreedScottishTrait => 'Kén ăn';

  @override
  String get campBreedScottishHow =>
      'Phải ăn đủ 2 con cá thì mèo mới chịu cho bế.';

  @override
  String get advMainSkillShield => 'Khiên phản chấn';

  @override
  String get campBreedCalico => 'Tam thể';

  @override
  String get campBreedCalicoTrait => 'Ham chơi';

  @override
  String get campBreedCalicoHow =>
      'Không thèm cá! Chạm vào mèo 3 lần liền để chơi cùng, mèo mệt là bế được.';

  @override
  String get advMainSkillHeal => 'Phúc lành';

  @override
  String get campChapterFrontYard => 'Sân trước';

  @override
  String get campChapterFlowerGarden => 'Vườn hoa';

  @override
  String get campChapterKitchen => 'Bếp ăn';

  @override
  String get campChapterRooms => 'Phòng chơi';

  @override
  String get campChapterDarkCorner => 'Góc tối';

  @override
  String get campChapterBigRescue => 'Đại cứu hộ';

  @override
  String get campMapKitchen => 'Bếp ăn';

  @override
  String get campMapKitchenRule => 'Bàn bếp và xe đẩy món chắn lối đi';

  @override
  String get campMapHedge => 'Vườn hoa';

  @override
  String get campMapHedgeRule =>
      'Himalaya trốn trong bụi hoa, đủ yên tĩnh mới ló ra';

  @override
  String get campMapPlayroom => 'Phòng chơi';

  @override
  String get campMapPlayroomRule =>
      'Cuộn len lăn khắp phòng, nảy khỏi rương đồ chơi và lều';

  @override
  String get campMapAttic => 'Gác xép';

  @override
  String get campMapAtticRule =>
      'Mèo đen chỉ ra ăn cá đặt trong vệt trăng; mây trôi qua sẽ che trăng';

  @override
  String get campMapYard => 'Sân trước';

  @override
  String get campMapYardRule =>
      'Giàn phơi rung là sắp rơi cá khô miễn phí; mèo cam lao tới ngay';

  @override
  String get campMapStorm => 'Trạm cứu hộ';

  @override
  String get campMapStormRule =>
      'Đêm mưa bão: nước ngập làm mèo đi chậm, không thả cá xuống nước';

  @override
  String get campShopToys => 'Đồ chơi';

  @override
  String get campShopBeds => 'Chỗ ngủ';

  @override
  String get campShopFurniture => 'Nội thất';

  @override
  String get campShopWall => 'Treo tường';

  @override
  String get campShopPlants => 'Cây & đèn';

  @override
  String get campDecorYarn => 'Cuộn len';

  @override
  String get campDecorFlowers => 'Chậu hoa';

  @override
  String get campDecorFrames => 'Tranh treo tường';

  @override
  String get campDecorBed => 'Ổ đệm êm';

  @override
  String get campDecorShelf => 'Kệ sách';

  @override
  String get campDecorPost => 'Trụ cào móng';

  @override
  String get campDecorRug => 'Thảm tròn';

  @override
  String get campDecorLantern => 'Đèn lồng';

  @override
  String get campDecorLamp => 'Đèn cây';

  @override
  String get campDecorBowl => 'Bể cá nhỏ';

  @override
  String get campDecorSofa => 'Ghế sofa';

  @override
  String get campDecorHouse => 'Nhà gỗ mèo';

  @override
  String get campCatSkillSprint => 'Chạy vọt';

  @override
  String get campCatSkillFeint => 'Đổi hướng';

  @override
  String get campCatSkillZigzag => 'Zíc-zắc';

  @override
  String get campCatSkillSlippery => 'Tuột tay';

  @override
  String get campCatSkillVanish => 'Biến mất';

  @override
  String get campDishFish => 'Cá';

  @override
  String get campDishShrimp => 'Tôm';

  @override
  String get campDishSalmon => 'Cá hồi';

  @override
  String get campDishYarn => 'Cuộn len';

  @override
  String get campLevelGettingStarted => 'Làm quen';

  @override
  String get campLevelFishDryingRack => 'Giàn phơi cá';

  @override
  String get campLevelChubbyOrangeCat => 'Mèo cam béo';

  @override
  String get campLevelTimidCat => 'Mèo rụt rè';

  @override
  String get campLevelTiptoe => 'Rón rén';

  @override
  String get campLevelVeryShyHimalayan => 'Himalaya siêu nhát';

  @override
  String get campLevelWhatsOnMenu => 'Món gì đây?';

  @override
  String get campLevelFreeloadingOrangeCat => 'Mèo cam ăn chực';

  @override
  String get campLevelGourmetScottish => 'Scottish sành ăn';

  @override
  String get campLevelPlayfulCat => 'Mèo ham chơi';

  @override
  String get campLevelTangledYarn => 'Len rối';

  @override
  String get campLevelWildCalico => 'Tam thể quậy';

  @override
  String get campLevelMoonlight => 'Ánh trăng';

  @override
  String get campLevelCloudedMoon => 'Mây che trăng';

  @override
  String get campLevelGhostBlackCat => 'Mèo đen bóng ma';

  @override
  String get campLevelRainstorm => 'Mưa bão';

  @override
  String get campLevelRisingWater => 'Nước dâng';

  @override
  String get campLevelBossFamily => 'Cả nhà trùm';

  @override
  String get campLevelNightShift => 'Ca trực đêm';

  @override
  String get campLevelPractice => 'Tập bắt mèo';

  @override
  String campLevelTitle(Object number, Object name) {
    return 'MÀN $number · $name';
  }

  @override
  String get campLevelComplete => 'Hoàn thành màn';

  @override
  String get commonCouldNotSyncProgressCheck =>
      'Chưa đồng bộ được tiến độ. Kiểm tra mạng rồi thử lại.';

  @override
  String get commonCouldNotSaveOnlineWill =>
      'Chưa lưu được lên mạng. Sẽ thử lại sau.';

  @override
  String get fishComeFishWithMe => 'Ra đây câu cùng!';

  @override
  String get fishWhatBigFish => 'Cá to quá!';

  @override
  String get fishWaitForMe => 'Đợi tui!';

  @override
  String get fishBedtime => 'Đi ngủ thôi!';

  @override
  String get fishChatIsNotAllowedIn =>
      'Phòng chưa cho phép chat. Cần cập nhật quyền Firebase.';

  @override
  String get fishCouldNotConnectToRoom => 'Chưa kết nối được chat trong phòng.';

  @override
  String get fishConnectToInternetToChat =>
      'Kết nối mạng để trò chuyện trong phòng.';

  @override
  String get fishEnter1To120Characters => 'Nhập từ 1 đến 120 ký tự.';

  @override
  String get fishWaitMomentBeforeSendingAgain =>
      'Đợi một chút rồi gửi tiếp nhé.';

  @override
  String get fishChatIsNotReadyWait =>
      'Chat chưa sẵn sàng. Đợi một chút rồi thử lại.';

  @override
  String get fishCouldNotSendCheckYour =>
      'Chưa gửi được tin. Kiểm tra kết nối rồi thử lại.';

  @override
  String get fishCaveMouth => 'Cửa hang';

  @override
  String get fishDeepCave => 'Hang sâu';

  @override
  String get fishMountainHeart => 'Lòng núi';

  @override
  String get fishBoatSeatsAreNotConnected =>
      'Chưa kết nối ghế thuyền. Cần áp dụng Rules mới của game.';

  @override
  String get fishSlowConnectionCouldNotBoard =>
      'Kết nối chậm, chưa lên thuyền được.';

  @override
  String get fishBackSeatIsTaken => 'Ghế sau đã có người ngồi.';

  @override
  String get fishCouldNotBoardSeatMay =>
      'Chưa lên được thuyền. Ghế có thể đã đầy hoặc Rules chưa cập nhật.';

  @override
  String get fishLighthouseTop => 'Đỉnh hải đăng';

  @override
  String get fishRiversideWalk => 'Dạo bờ sông';

  @override
  String get fishCoconutIsland => 'Đảo dừa';

  @override
  String get fishLeftRoom => 'Đã rời phòng';

  @override
  String get commonClose => 'Đóng';

  @override
  String fishMapExplored(Object percent) {
    return 'BẢN ĐỒ · ĐÃ KHÁM PHÁ $percent%';
  }

  @override
  String get fishCloseMap => 'Đóng bản đồ';

  @override
  String get fishYou => 'Bạn';

  @override
  String get fishSameRoom => 'Cùng phòng';

  @override
  String get fishCopyRoomCode => 'Sao chép mã phòng';

  @override
  String get fishNoRoomCodeYet => 'Chưa có mã phòng';

  @override
  String fishRoomCode(Object code) {
    return 'Mã phòng $code';
  }

  @override
  String get fishRoomCodesNeed7Digits => 'Mã phòng cần đủ 7 chữ số.';

  @override
  String get fishCouldNotConnectClearRoom =>
      'Chưa kết nối được. Xóa mã phòng để chơi offline.';

  @override
  String get fishCouldNotJoinThisRoom => 'Chưa vào được phòng này.';

  @override
  String get fishOpenMap => 'Mở bản đồ';

  @override
  String get fishFishCollection => 'Bộ sưu tập cá';

  @override
  String get fishBackToBoat => 'Về thuyền';

  @override
  String get fishStowRodToKeepRowing => 'Cất cần để chèo tiếp';

  @override
  String get fishBackToOwnBoat => 'Về thuyền riêng';

  @override
  String get commonSkip => 'Bỏ qua';

  @override
  String get fishNoRoomHasThisCode => 'Không tìm thấy phòng có mã này.';

  @override
  String get fishThisIsYourOwnRoom => 'Đây là mã phòng của bạn.';

  @override
  String get fishBothDevicesNeedSameGame => 'Hai máy cần cùng phiên bản game.';

  @override
  String get fishHostHasNotStartedFishing => 'Chủ phòng chưa vào chơi câu cá.';

  @override
  String get fishYouCanStillPlayOffline =>
      'Bạn vẫn có thể chơi offline. Kết nối mạng để lấy mã phòng.';

  @override
  String get fishPlayingOfflineTapReconnectWhen =>
      'Đang chơi offline. Có mạng thì bấm Kết nối lại.';

  @override
  String get fishEnter7DigitCode => 'Nhập mã gồm 7 chữ số.';

  @override
  String get fishConnectToInternetToJoin =>
      'Cần kết nối mạng để vào phòng khác.';

  @override
  String get fishHostNeedsToUpdateGame =>
      'Chủ phòng cần cập nhật game rồi vào lại câu cá.';

  @override
  String get fishThisWorldAlreadyHas8 => 'Thế giới đã đủ 8 người.';

  @override
  String get fishHostHasLeft => 'Chủ phòng đã rời đi.';

  @override
  String get fishNetworkError => 'Lỗi kết nối mạng.';

  @override
  String fishJoinedRoom(Object name) {
    return '$name đã vào phòng';
  }

  @override
  String commonDefaultCatName(Object number) {
    return 'Mèo $number';
  }

  @override
  String get commonConnectToInternetToSign => 'Cần kết nối mạng để đăng nhập.';

  @override
  String get commonCouldNotSignInWith =>
      'Chưa đăng nhập được Google. Thử lại sau.';

  @override
  String get fishGot1LegendaryBait => 'Đã nhận 1 mồi huyền thoại!';

  @override
  String get fishCouldNotTradeForBait => 'Chưa đổi được mồi, hãy thử lại.';

  @override
  String get fishCouldNotSaveTryAgain => 'Chưa lưu được, hãy thử lại.';

  @override
  String get fishBaitHouse => 'Nhà pha mồi';

  @override
  String get fishTradeFish => 'Đổi cá';

  @override
  String fishCommonFish(Object cost) {
    return '$cost cá phổ biến';
  }

  @override
  String fishYouHaveFish(Object fishHave) {
    return 'Đang có $fishHave cá';
  }

  @override
  String get fishTrade5FishFor1 => 'ĐỔI 5 CÁ LẤY 1 MỒI';

  @override
  String get fishBuyWithCoins => 'Mua bằng xu';

  @override
  String fishCoins(Object price) {
    return '$price xu';
  }

  @override
  String fishYouHaveCoins(Object coins) {
    return 'Đang có $coins xu';
  }

  @override
  String fishBuy1BaitCoins(Object price) {
    return 'MUA 1 MỒI · $price XU';
  }

  @override
  String get fishLegendaryBait => 'Mồi huyền thoại';

  @override
  String get fishLegendaryFish6 => 'Cá huyền thoại ×6';

  @override
  String get fish1BaitFor1Cast => '1 mồi cho 1 lần câu';

  @override
  String get fishTrading => 'Đang đổi…';

  @override
  String get fishNoCommonFishInBasket =>
      'Giỏ chưa có cá phổ biến · Câu ở Làng là dễ nhất';

  @override
  String get fishStep55TapFish =>
      'Bước 5/5 · Bấm giỏ cá ở góc trái dưới để xem cá vừa câu';

  @override
  String get fishStep15TapWater =>
      'Bước 1/5 · Bấm vào mặt nước để chèo thuyền tới đó';

  @override
  String get fishStep25TapRod =>
      'Bước 2/5 · Bấm nút cần câu ở góc phải để thả câu';

  @override
  String get fishStep35WaitFor =>
      'Bước 3/5 · Chờ phao chìm xuống, đừng bấm vội…';

  @override
  String get fishStep35BiteTap => 'Bước 3/5 · Cá cắn rồi! Bấm nút giật cần!';

  @override
  String get fishStep45LetGo => 'Bước 4/5 · Thả tay ra! Cá đang giật mạnh';

  @override
  String get fishStep45LineToo =>
      'Bước 4/5 · Dây căng quá, thả tay cho dây chùng';

  @override
  String get fishStep45HoldButton => 'Bước 4/5 · Giữ nút để kéo cá vào';

  @override
  String get fishCaughtItWellDone => 'Câu được rồi! Giỏi lắm';

  @override
  String get fishRowingToWoodenShip => 'Đang chèo tới thuyền gỗ…';

  @override
  String get fishTapBigShipToEnter => 'Bấm thuyền lớn để vào khoang nghỉ';

  @override
  String get fishViewingWholeSeaTapTo =>
      'Ngắm toàn vùng biển · Bấm để leo xuống';

  @override
  String get fishHeadingToRodShop => 'Đang tới nhà đổi cần câu…';

  @override
  String get fishHeadingToBoathouse => 'Mèo đang tới nhà thuyền…';

  @override
  String get fishRowingBackToBoathousePier => 'Đang chèo về bến nhà thuyền…';

  @override
  String get fishRowingToFloatingMarket => 'Đang chèo tới chợ cá nổi…';

  @override
  String get fishRowingToShrine => 'Đang chèo tới đền hiến tế…';

  @override
  String get fishRowingToBaitHouse => 'Đang chèo tới nhà pha mồi…';

  @override
  String get fishSeaCaveShrineHasAwakened => 'Đền Hang biển đã thức tỉnh';

  @override
  String get fishTapStoneShrineToOffer =>
      'Bấm đền đá để dâng 3 loài huyền thoại';

  @override
  String get fishTapFloatingMarketToSell => 'Bấm chợ cá nổi để bán cá lấy xu';

  @override
  String get fishBaitHouseTrade5Common =>
      'Nhà pha mồi · Đổi 5 cá phổ biến lấy mồi huyền thoại';

  @override
  String get fishHeadingToLighthouse => 'Mèo đang tới hải đăng…';

  @override
  String get fishHeadingToCaveInMountain => 'Mèo đang tới cửa hang trong núi…';

  @override
  String get fishWalkingToShore => 'Mèo đang ra mép nước để câu…';

  @override
  String get fishHeadingBackToBoat => 'Mèo đang quay lại thuyền…';

  @override
  String get fishTapShoreToWalkBack =>
      'Bấm trên bờ để đi · Về thuyền để chèo tiếp';

  @override
  String fishShells6TapBackTo(Object count) {
    return 'Sò $count/6 · Bấm Về thuyền để quay lại bến';
  }

  @override
  String get fishDocking => 'Đang cập bến…';

  @override
  String get fishTapWoodenPierOnIsland =>
      'Bấm cầu gỗ trên đảo để cập bến khám phá';

  @override
  String get fishRowingTapRodOnRight =>
      'Đang chèo · Bấm cần câu góc phải để câu tại đây';

  @override
  String get fishActiveFishNearbyTapRod =>
      'Có cá động gần đây! Bấm cần câu để thử vận may';

  @override
  String get fishTapWaterToRowTap => 'Bấm nước để chèo · Bấm bờ để xuống đi bộ';

  @override
  String get fishCastIntoActiveSpotBetter =>
      'Thả vào chỗ cá động · Cơ hội cá hiếm tăng!';

  @override
  String get fishCasting => 'Mèo đang thả cần…';

  @override
  String get fishWaitForFloatToMove => 'Chờ phao động rồi bấm giật cần';

  @override
  String get fishBiteTapToStrike => 'Cá cắn! Bấm nút giật cần!';

  @override
  String get fishPuttingFishInBasket => 'Đang cất cá vào giỏ…';

  @override
  String fishTapRodToTryAgain(Object result) {
    return '$result · Bấm cần câu để thử lại';
  }

  @override
  String get fishRiverFishing => 'SÔNG CÂU';

  @override
  String get fishCastingTitle => 'Đang thả câu';

  @override
  String get fishWaitingForBite => 'Chờ cá cắn…';

  @override
  String get fishBite => 'CÁ CẮN!';

  @override
  String get fishFishIsThrashing => 'Cá đang vùng mạnh!';

  @override
  String get fishReelingIn => 'Đang kéo cá';

  @override
  String get fishSavingFish => 'Đang lưu cá…';

  @override
  String fishOopsCaught(Object item) {
    return 'Ối! Câu được $item';
  }

  @override
  String fish1AddedToBasket(Object label) {
    return '+1 $label · Đã vào giỏ cá';
  }

  @override
  String get fishFishGotAway => 'Cá đã thoát';

  @override
  String get fishFishLetGoOfBait => 'Cá đã nhả mồi';

  @override
  String get fishStep45LineAbout => 'Bước 4/5 · Dây sắp đứt! Thả tay ra';

  @override
  String get fishLineSnapped => 'Dây câu bị đứt';

  @override
  String get fishFishSlippedOffHook => 'Cá đã tuột khỏi lưỡi câu';

  @override
  String get fishCouldNotPrepareBaitTry =>
      'Chưa chuẩn bị được mồi câu, hãy thử lại';

  @override
  String get fishCouldNotSaveBaitTry => 'Chưa lưu được mồi câu, hãy thử lại';

  @override
  String get fishStep35NotYet =>
      'Bước 3/5 · Chưa đâu! Chờ phao chìm hẳn rồi mới bấm';

  @override
  String get fishStruckTooEarly => 'Giật cần quá sớm';

  @override
  String get fishCouldNotSaveFish => 'Chưa lưu được cá';

  @override
  String get fishCatfishSwimmingReelSteadily => 'Cá trê đang bơi · Kéo đều';

  @override
  String get fishAboutToDiveGetReady => 'Sắp lặn! Chuẩn bị nới dây';

  @override
  String get fishDivingLetGoOfReel => 'Cá lặn! Thả nút kéo';

  @override
  String get fishBackUpReelWhileYou => 'Cá nổi lại · Tranh thủ kéo!';

  @override
  String get fishFishIsDeflatedReelIn => 'Cá đang xẹp · Kéo vào!';

  @override
  String get fishAboutToPuffGetReady => 'Sắp phồng! Chuẩn bị thả';

  @override
  String get fishPuffedUpGiveSlackWait => 'Cá phồng! Nới dây, đợi xẹp';

  @override
  String get fishDeflatedReelIn => 'Xẹp rồi! Kéo vào!';

  @override
  String get fishFishIsRestingReelIn => 'Cá đang nghỉ · Kéo vào!';

  @override
  String get fishAboutToDashGetReady => 'Sắp lao! Chuẩn bị nới dây';

  @override
  String get fishFastDashLetGoOf => 'Cá lao nhanh! Thả nút kéo';

  @override
  String get fishFishIsTiredReelIn => 'Cá mệt rồi · Kéo vào!';

  @override
  String get fishCirclingDownSwipeUpTo => 'Cá vòng xuống · Vuốt lên để ghìm';

  @override
  String get fishCirclingUpSwipeDownTo => 'Cá vòng lên · Vuốt xuống để ghìm';

  @override
  String get fishChangingCircleKeepBoatMid => 'Đổi vòng · Giữ thuyền giữa sông';

  @override
  String get fishStubbornCarpKeepSteadyPull =>
      'Cá chép lì · Giữ lực kéo ổn định';

  @override
  String get fishPerchTuggingReelGently => 'Cá rô giật ngắn · Kéo vừa tay';

  @override
  String get fishFastSwimmerSteerAndReel =>
      'Cá lượn nhanh · Vuốt lái và kéo đều';

  @override
  String get fishCalmWaterReelWhileYou => 'Nước lặng · Tranh thủ kéo';

  @override
  String get fishTailKickingBackGetReady =>
      'Đuôi quẫy ngược · Chuẩn bị nới dây';

  @override
  String get fishPullingBackGiveSlackAnd => 'Kéo ngược! Nới dây và ghìm thuyền';

  @override
  String get fishStoppedKickingReelIn => 'Ngừng quẫy · Kéo vào!';

  @override
  String get fishWavesBuildingGetReadyTo => 'Sóng dồn lại · Chuẩn bị nới dây';

  @override
  String get fishFirstDashLetGoOf => 'Lao đợt đầu · Thả nút kéo';

  @override
  String get fishFasterDashLetGoAnd => 'Lao nhanh hơn · Thả nút và ghìm thuyền';

  @override
  String get fishBigWavesGiveSlack => 'Sóng cuộn mạnh · Nới dây!';

  @override
  String get fishWavesCalmingReelWhileYou => 'Sóng dịu xuống · Tranh thủ kéo!';

  @override
  String get fishSilverGlowReelWhileYou => 'Ánh bạc hiện lên · Tranh thủ kéo';

  @override
  String get fishShadowSinkingGetReadyTo =>
      'Bóng cá chìm dần · Chuẩn bị nới dây';

  @override
  String get fishGoneDeepGiveSlackWait => 'Cá lặn mất bóng · Nới dây, chờ nổi';

  @override
  String get fishCirclingHoldBoatThenReel =>
      'Cá lượn vòng · Ghìm thuyền rồi kéo đều';

  @override
  String get fishReelSteadilyKeepNeedleIn =>
      'Kéo đều · Canh kim trong khung vàng';

  @override
  String get fishCaughtIt => 'CÂU ĐƯỢC RỒI!';

  @override
  String get fishLostItem => 'Đồ vật thất lạc';

  @override
  String get fishFishAgain => 'CÂU TIẾP';

  @override
  String get fishChatIsNotReady => 'Chat chưa sẵn sàng.';

  @override
  String get fishDragToChoose => 'Kéo để chọn';

  @override
  String get fishRoomChat => 'Trò chuyện trong phòng';

  @override
  String fishLegendaryBaitCount(Object bait) {
    return '$bait mồi huyền thoại';
  }

  @override
  String fishBlock(Object name) {
    return 'Chặn $name';
  }

  @override
  String get fishReport => 'Báo cáo';

  @override
  String get fishQuickPhrases => 'Câu nói nhanh';

  @override
  String get fishEmotes => 'Biểu cảm';

  @override
  String get fishHistory => 'Lịch sử';

  @override
  String fishBlocked(Object name) {
    return 'Đã chặn $name.';
  }

  @override
  String fishReportedAndBlocked(Object name) {
    return 'Đã gửi báo cáo và chặn $name.';
  }

  @override
  String fishBlockedCouldNotSendReport(Object name) {
    return 'Đã chặn $name. Chưa gửi được báo cáo, thử lại sau.';
  }

  @override
  String get fishYourCatStickers => 'Của mèo bạn';

  @override
  String get fishInteractionsGetCloseToFriend => 'Tương tác (lại gần một bạn)';

  @override
  String get fishInteractWithNearestFriend => 'Tương tác với bạn gần nhất';

  @override
  String get fishTapMessageToModerate =>
      'Chạm tin của người khác để chặn/báo cáo';

  @override
  String get fishUnblockedEveryone => 'Đã bỏ chặn tất cả.';

  @override
  String fishUnblock(Object blockedCount) {
    return 'Bỏ chặn ($blockedCount)';
  }

  @override
  String get fishNoMessagesYet => 'Chưa có tin nhắn';

  @override
  String get fishConnectingChat => 'Đang kết nối chat…';

  @override
  String get fishTryReconnecting => 'Thử kết nối lại';

  @override
  String get fishTypeMessage => 'Nhập tin nhắn…';

  @override
  String get fishChatNotReady => 'Chat chưa sẵn sàng';

  @override
  String get fishSendMessage => 'Gửi tin nhắn';

  @override
  String get fishChooseCatToFish => 'CHỌN MÈO ĐI CÂU';

  @override
  String get commonRooms => 'Phòng chơi';

  @override
  String get fishPickCatToEnterRoom => 'Chọn một bé mèo để vào phòng';

  @override
  String get fishPickCatToStartYour =>
      'Chọn một bé mèo để bắt đầu chuyến đi câu';

  @override
  String get fishLastTrip => 'Chuyến trước';

  @override
  String get fishLegendaryBaitOnTapTo => 'Mồi huyền thoại: BẬT · Chạm để tắt';

  @override
  String get fishLegendaryBaitOffTapTo => 'Mồi huyền thoại: TẮT · Chạm để bật';

  @override
  String get fishHoldToReelReleaseTo => 'Giữ để kéo cá, thả để nới dây';

  @override
  String get fishStrike => 'Giật cần';

  @override
  String get fishSavingFishShort => 'Đang lưu cá';

  @override
  String get fishSaved => 'Lưu lại';

  @override
  String get fishFishHere => 'Thả câu tại đây';

  @override
  String get fishTreasureChest => 'RƯƠNG KHO BÁU';

  @override
  String fishChestRefillsIn(Object time) {
    return 'Rương đầy lại sau $time';
  }

  @override
  String get fishFishAddedToBasket => 'Đã cho cá vào giỏ!';

  @override
  String get fishClose => 'ĐÓNG';

  @override
  String get fishClaim => 'NHẬN';

  @override
  String get fishGoOutside => 'Ra ngoài thuyền';

  @override
  String get fishShipCabin => 'KHOANG THUYỀN';

  @override
  String get fishBedroom => 'PHÒNG NGỦ';

  @override
  String fishMinutes(Object m) {
    return '$m phút';
  }

  @override
  String fishHours(Object h) {
    return '$h giờ';
  }

  @override
  String fishHoursMinutes(Object h, Object m) {
    return '$h giờ $m phút';
  }

  @override
  String get fishDistanceFromFishToBoat => 'Khoảng cách từ cá đến thuyền';

  @override
  String fishPercentLabel(Object percent) {
    return '$percent phần trăm';
  }

  @override
  String get fishBoat => 'THUYỀN';

  @override
  String get fishLeft => 'CÒN LẠI';

  @override
  String get fishCaveCleared => 'VƯỢT QUA HANG!';

  @override
  String get fishNewRecord => 'Kỷ lục mới!';

  @override
  String fishFalls(Object falls) {
    return 'Ngã $falls';
  }

  @override
  String fishChestGivesFishIncludingLanternfish(Object count) {
    return 'Rương tặng $count cá, có cá đèn lồng!';
  }

  @override
  String fishChestGivesFish3Stars(Object count) {
    return 'Rương tặng $count cá · 3 sao có cá đèn lồng';
  }

  @override
  String fishGiftClaimedTodayNextGift(Object time) {
    return 'Đã nhận quà hôm nay · Có quà lại sau $time';
  }

  @override
  String get fish3StarsCollect22Gold =>
      '3 sao: gom 22 cá vàng, ngã tối đa 1 lần';

  @override
  String fishCaveBest(Object stars, Object seconds) {
    return 'Kỷ lục: $stars sao · $seconds giây';
  }

  @override
  String get fishExit => 'RA NGOÀI';

  @override
  String get fishLeaveCave => 'Ra khỏi hang';

  @override
  String fishCaveProgress(Object section, Object number, Object total,
      Object gold, Object goldTotal) {
    return '$section $number/$total  ·  Cá vàng $gold/$goldTotal';
  }

  @override
  String get fishCaveStartHint =>
      'CHẠM ĐỂ CHẠY\nChạm để nhảy · chạm lần nữa trên không để nhảy đôi\nNé thạch nhũ, dơi, gờ đá sập · gom cá vàng để được 3 sao';

  @override
  String get fishBoathouse => 'Nhà thuyền';

  @override
  String get fishInUse => 'Đang dùng';

  @override
  String get fishChoose => 'Chọn';

  @override
  String fishSoldCoins(Object count, Object coins) {
    return 'Đã bán $count con · +$coins xu';
  }

  @override
  String get fishCouldNotSellTryAgain => 'Chưa bán được, thử lại nhé';

  @override
  String get fishFloatingMarket => 'Chợ cá nổi';

  @override
  String get commonFishBasket => 'Giỏ cá';

  @override
  String get fishTapFishToSell1 => 'Chạm cá để bán 1 con';

  @override
  String get fishBasketIsEmptyGoCatch =>
      'Giỏ trống rồi, đi câu thêm cá rồi quay lại nhé!';

  @override
  String get fishNoFishToSell => 'Chưa có cá để bán';

  @override
  String fishSellAllForCoins(Object sellAllCoins) {
    return 'Bán hết được $sellAllCoins xu';
  }

  @override
  String get fishLegendaryFishAreKeptFor =>
      'Cá huyền thoại được giữ lại để hiến tế';

  @override
  String fishSellAllCoins(Object sellAllCoins) {
    return 'BÁN HẾT · $sellAllCoins XU';
  }

  @override
  String fishSell1CoinsLeft(Object label, Object price, Object left) {
    return 'Bán 1 $label, $price xu, còn $left';
  }

  @override
  String fishCoinsEach(Object label, Object price) {
    return '$label · $price xu/con';
  }

  @override
  String get fishTodayOrder => 'ĐƠN HÀNG HÔM NAY';

  @override
  String fishOrderCoinsEach(Object price) {
    return '$price xu/con';
  }

  @override
  String fishYouHave(Object have) {
    return 'Bạn có $have con';
  }

  @override
  String get fishNotInBasket => 'Chưa có trong giỏ';

  @override
  String fishNewOrderIn(Object time) {
    return 'Đổi đơn sau\n$time';
  }

  @override
  String get fishInBoat => ' · Trong thuyền';

  @override
  String fishQuest(Object text, Object value) {
    return 'Nhiệm vụ: $text$value';
  }

  @override
  String get fishVillageFish => 'Cá Làng';

  @override
  String get fishMarket => 'Chợ nổi';

  @override
  String get fishRareFish => 'Cá hiếm';

  @override
  String get fishActiveWater => 'Nước động';

  @override
  String get fishFindShrine => 'Tìm đền';

  @override
  String get fishExplore => 'Khám phá';

  @override
  String get commonMoonfish => 'Nguyệt quang';

  @override
  String get fishSeaDragon => 'Rồng biển';

  @override
  String get fishOffering => 'Hiến tế';

  @override
  String get fishVillage => 'Làng';

  @override
  String get fishRiverMouth => 'Cửa biển';

  @override
  String get fishBambooRiver => 'Sông tre';

  @override
  String get fishAnyWater => 'Mọi vùng nước';

  @override
  String get fishRockyBaySeaCave => 'Vịnh đá → Hang biển';

  @override
  String get fishAll7Areas => 'Tất cả 7 vùng';

  @override
  String get fishSeaCaveNight => 'Hang biển · ban đêm';

  @override
  String get fishOpenSea => 'Biển rộng';

  @override
  String get fishSeaCaveShrine => 'Đền Hang biển';

  @override
  String get fishFishingJourney => 'Hành trình câu cá';

  @override
  String get fishLightUpShrineInSea => 'Thắp sáng đền trong Hang biển';

  @override
  String fishStageIsStillSecretFinish(Object stage) {
    return 'Chặng $stage còn bí mật. Hoàn thành chặng trước để mở.';
  }

  @override
  String fishStage(Object stage) {
    return 'CHẶNG $stage';
  }

  @override
  String get fishDone => 'ĐÃ XONG';

  @override
  String fishLegendaryBaitReward(Object bait) {
    return '+$bait mồi huyền thoại';
  }

  @override
  String fishClaimed(Object text) {
    return 'Đã nhận $text';
  }

  @override
  String fishClaimReward(Object reward) {
    return 'Nhận $reward';
  }

  @override
  String get fishCouldNotSaveRodTry => 'Chưa lưu được cần câu, hãy thử lại.';

  @override
  String get fishCouldNotBuyRodTry => 'Chưa mua được cần, hãy thử lại.';

  @override
  String get fishRodShop => 'Nhà đổi cần câu';

  @override
  String get fishUnlocksWhenYouFindSea => 'Mở khi tìm thấy đền Hang biển';

  @override
  String fishBuyCoins(Object price) {
    return 'Mua · $price xu';
  }

  @override
  String get fishCouldNotOfferFishTry => 'Chưa dâng được cá, hãy thử lại.';

  @override
  String get fishShrineTitle => 'Đền hiến tế Hang biển';

  @override
  String get fishRitualComplete => 'NGHI LỄ HOÀN THÀNH';

  @override
  String get fishOfferOneOfEachSpecies =>
      'Dâng mỗi loài 1 con để thắp sáng tượng của nó';

  @override
  String get fishThreeStatuesHaveAwakenedSea =>
      'Ba tượng thần đã thức tỉnh. Đền Hang biển tỏa sáng!';

  @override
  String fishHabitatNight(Object habitat) {
    return '$habitat · ban đêm';
  }

  @override
  String get fishOffered => 'Đã dâng';

  @override
  String get fishNoFishYet => 'Chưa có cá';

  @override
  String fishOffer1Left(Object stock) {
    return 'Dâng 1 · Còn $stock';
  }

  @override
  String get fishRooms => 'PHÒNG CHƠI';

  @override
  String get fishJoinRoom => 'Vào phòng';

  @override
  String get fishEnterRoomCode => 'Nhập mã phòng';

  @override
  String get fishJoinRoomButton => 'VÀO PHÒNG';

  @override
  String get fishMyRoom => 'PHÒNG CỦA TÔI';

  @override
  String get fishRejoinLastRoom => 'Vào lại phòng gần nhất';

  @override
  String fishRejoin(Object room) {
    return 'Vào lại $room';
  }

  @override
  String get fishLighthouseIslandAndPirateShip =>
      'Đảo hải đăng và thuyền cướp biển trong game';

  @override
  String get fishYourRoomCode => 'MÃ PHÒNG CỦA BẠN';

  @override
  String get fishNoCodeYet => 'Chưa có mã';

  @override
  String get fishGetRoomCode => 'Lấy mã phòng';

  @override
  String get fishCopyCode => 'Sao chép mã';

  @override
  String get fishCopyInviteLink => 'Sao chép link mời';

  @override
  String get fishMoreAtNight => 'Ban đêm nhiều hơn';

  @override
  String get fishDayAndNight => 'Cả ngày lẫn đêm';

  @override
  String get fishCollection => 'BỘ SƯU TẬP';

  @override
  String get fishCloseCollection => 'Đóng bộ sưu tập';

  @override
  String get commonFish => 'Cá';

  @override
  String get fishLostItemShort => 'Đồ thất lạc';

  @override
  String get fishSmallTugsInShortBursts =>
      'Nhỏ nhắn, giật dây từng nhịp ngắn trong rễ đước.';

  @override
  String get fishGoggleEyedAndCuteDarts =>
      'Mắt lồi ngộ nghĩnh, quẫy nhanh ở bãi bùn.';

  @override
  String get fishSpottedBodySlowButStubborn =>
      'Thân đốm, kéo chậm nhưng rất lì trong vịnh đá.';

  @override
  String get fishFinsYellowAsButterflyWings =>
      'Vây vàng như cánh bướm, bơi lượn sát đá.';

  @override
  String get fishPaleWithTinyEyesDives =>
      'Màu nhạt, mắt tiêu giảm. Thỉnh thoảng lặn sâu.';

  @override
  String get fishGlowingBlueDotsInCave =>
      'Chấm sáng xanh trong hang, bơi theo vòng.';

  @override
  String get fishQuickTugsLineAgainAnd => 'Nhanh nhẹn, hay giật dây liên tục.';

  @override
  String get fishGentleGoodForNewAnglers => 'Hiền lành, hợp với người mới câu.';

  @override
  String get fishStrongAndStubbornSlowBut => 'Khoẻ và lì, kéo chậm nhưng mạnh.';

  @override
  String get fishRisingBubblesMeanDiveGive =>
      'Bọt nổi báo sắp lặn. Nới dây, chờ cá nổi mới kéo.';

  @override
  String get fishSwimsInCirclesSwipeAgainst =>
      'Lượn vòng. Vuốt ngược mũi tên để ghìm thuyền.';

  @override
  String get fishTinyButVeryFast => 'Nhỏ xíu mà lượn rất nhanh.';

  @override
  String get fishOnlyBitesOnBambooRiver =>
      'Chỉ cắn câu ở Sông tre. Lùi ngược bất ngờ, nhớ nới dây.';

  @override
  String get fishOnlyBitesInOpenSea =>
      'Chỉ cắn câu ở Biển rộng. Lao mạnh từng đợt, nhớ nới dây.';

  @override
  String get fishOnlyBitesAtNightIn =>
      'Chỉ cắn câu ban đêm trong Hang biển. Kéo mạnh lúc cá sáng bạc.';

  @override
  String get fishSmallSeaFishInSchools =>
      'Cá biển nhỏ, đi theo đàn và khá dễ câu.';

  @override
  String get fishGiveSlackWhenItDashes =>
      'Nới dây lúc lao nhanh. Kéo khi cá dừng nghỉ.';

  @override
  String get fishOrangeAndWhiteStripesZigzags =>
      'Áo sọc cam trắng, lượn zíc zắc ở biển.';

  @override
  String get fishStopReelingWhenItPuffs =>
      'Phồng lên thì ngừng kéo. Xẹp xuống hãy thu dây.';

  @override
  String get fishSomeoneDroppedItWadingStream => 'Ai đó làm rơi khi lội suối.';

  @override
  String get fishOldButSoleIsStill => 'Đã cũ nhưng vẫn còn nguyên đế.';

  @override
  String get fishRememberToPickUpLitter => 'Nhớ nhặt rác giúp hồ sạch nhé.';

  @override
  String get fishPickedUpOnIslandBeach =>
      'Nhặt trên bãi cát của đảo, mỗi ngày 6 chiếc.';

  @override
  String fishCaught(Object count) {
    return 'Đã câu ×$count';
  }

  @override
  String get fishRecord => 'KỶ LỤC';

  @override
  String get fishNotWeighed => 'Chưa cân';

  @override
  String get fishArea => 'Khu vực';

  @override
  String get fishOftenIn => 'Hay gặp';

  @override
  String get fishBites => 'Hay cắn';

  @override
  String get fishPull => 'Sức kéo';

  @override
  String get fishSpeed => 'Tốc độ';

  @override
  String get fishNotCaughtYetVisitThis =>
      'Chưa câu được. Ghé khu vực này để tìm nhé!';

  @override
  String get fishNotCaughtYet => 'Chưa câu được';

  @override
  String get fishShowOffFish => 'Giơ cá lên';

  @override
  String get fishBoatBasket => 'Thúng chai';

  @override
  String get fishBoatBasketEffect => 'Cá kéo trôi ít hơn 30%';

  @override
  String get fishBoatPaper => 'Thuyền giấy';

  @override
  String get fishBoatPaperEffect => 'Chèo nhanh hơn 25%';

  @override
  String get fishBoatSwan => 'Thiên nga';

  @override
  String get fishBoatSwanEffect => 'Thấy cá động xa hơn 50%';

  @override
  String get fishRodClassic => 'Cần máy';

  @override
  String get fishRodClassicEffect => 'Kéo cá nhanh hơn 10%';

  @override
  String get fishRodBamboo => 'Cần tre';

  @override
  String get fishRodBambooEffect => 'Cá cắn câu sớm hơn 25%';

  @override
  String get fishRodLantern => 'Cần đèn lồng';

  @override
  String get fishRodLanternEffect => 'Cá đêm ×1,5 khi trời tối';

  @override
  String get fishRegionVillage => 'Làng';

  @override
  String get fishRegionBamboo => 'Sông tre';

  @override
  String get fishRegionMangrove => 'Rừng ngập mặn';

  @override
  String get fishRegionCoast => 'Cửa biển';

  @override
  String get fishRegionRockyBay => 'Vịnh đá';

  @override
  String get fishRegionOpenSea => 'Biển rộng';

  @override
  String get fishRegionCave => 'Hang biển';

  @override
  String get fishQuestVillageFish => 'Câu 3 con cá ở Làng';

  @override
  String get fishQuestVillageFishHint =>
      'Bấm nước để chèo, bấm cần câu để thả câu.';

  @override
  String get fishQuestBambooRare => 'Câu 1 cá hiếm ở Sông tre';

  @override
  String get fishQuestBambooRareHint =>
      'Chèo tới Sông tre, thử câu cá trê, koi hoặc cá vàng rồi tiếp tục khám phá.';

  @override
  String get fishQuestActiveWater => 'Câu ở chỗ nước có cá động';

  @override
  String get fishQuestActiveWaterHint =>
      'Đi tiếp đến Rừng ngập mặn, tìm nước sủi bọt hoặc cá quẫy. Điểm cá động ở vùng khác cũng được tính.';

  @override
  String get fishQuestSell => 'Bán cá ở chợ cá nổi';

  @override
  String get fishQuestSellHint =>
      'Đi tiếp ra Cửa biển. Bấm chợ nổi để bán cá lấy xu.';

  @override
  String get fishQuestFindShrine => 'Tìm đền trong Hang biển';

  @override
  String get fishQuestFindShrineHint =>
      'Hang nằm ở bờ trên Vịnh đá. Chèo vào cửa hang.';

  @override
  String get fishQuestExploreWorld => 'Khám phá đủ 7 vùng';

  @override
  String get fishQuestExploreWorldHint =>
      'Ghé đủ các vùng trên bản đồ, gồm cả Hang biển và Biển rộng. Sau đó bắt đầu tìm 3 cá huyền thoại để hiến tế.';

  @override
  String get fishQuestNessie => 'Câu được Mèo Nessie';

  @override
  String get fishQuestNessieHint =>
      'Nessie chỉ cắn câu ở Sông tre. Mồi huyền thoại giúp dễ gặp hơn; câu hụt nhiều lần ở đó chắc chắn sẽ gặp.';

  @override
  String get fishQuestMoonfish => 'Câu cá nguyệt quang';

  @override
  String get fishQuestMoonfishHint =>
      'Chỉ cắn câu ban đêm trong Hang biển. Khi kéo, nới dây lúc cá lặn và kéo mạnh lúc cá sáng bạc.';

  @override
  String get fishQuestSeaDragon => 'Câu Rồng biển';

  @override
  String get fishQuestSeaDragonHint =>
      'Chỉ cắn câu ở Biển rộng. Mồi huyền thoại giúp dễ gặp hơn; khi kéo, nới dây lúc rồng lao.';

  @override
  String get fishQuestShrine => 'Hiến đủ 3 loài huyền thoại';

  @override
  String get fishQuestShrineHint =>
      'Mang 3 cá huyền thoại tới đền trong Hang biển.';

  @override
  String get fishDayPartNight => 'Đêm khuya';

  @override
  String get fishDayPartDawn => 'Bình minh';

  @override
  String get fishDayPartMorning => 'Buổi sáng';

  @override
  String get fishDayPartNoon => 'Buổi trưa';

  @override
  String get fishDayPartAfternoon => 'Buổi chiều';

  @override
  String get fishDayPartSunset => 'Hoàng hôn';

  @override
  String get fishDayPartEvening => 'Buổi tối';

  @override
  String get fishInteract1 => 'Đập tay';

  @override
  String get fishInteract2 => 'Ôm';

  @override
  String get fishInteract3 => 'Chia cá';

  @override
  String get fishInteract4 => 'Cọ má';

  @override
  String get fishInteract5 => 'Tựa vai';

  @override
  String get fishEmoteOrange1 => 'Liếm mép';

  @override
  String get fishEmoteOrange2 => 'Thèm cá';

  @override
  String get fishEmoteOrange3 => 'No căng bụng';

  @override
  String get fishEmoteOrange4 => 'Ngủ khò';

  @override
  String get fishEmoteOrange5 => 'Nháy mắt';

  @override
  String get fishEmoteOrange6 => 'Gặm cá';

  @override
  String get fishEmoteOrange7 => 'Đói quá';

  @override
  String get fishEmoteOrange8 => 'Chào nha';

  @override
  String get fishEmoteBlack1 => 'Ẩn mình';

  @override
  String get fishEmoteBlack2 => 'Hứ';

  @override
  String get fishEmoteBlack3 => 'Bí ẩn';

  @override
  String get fishEmoteBlack4 => 'Lén nhìn';

  @override
  String get fishEmoteBlack5 => 'Ngại đỏ mặt';

  @override
  String get fishEmoteBlack6 => 'Giật mình';

  @override
  String get fishEmoteBlack7 => 'Che mặt';

  @override
  String get fishEmoteBlack8 => 'Ngáp';

  @override
  String get fishEmoteHimalaya1 => 'Xấu hổ';

  @override
  String get fishEmoteHimalaya2 => 'Hết hồn';

  @override
  String get fishEmoteHimalaya3 => 'Rưng rưng';

  @override
  String get fishEmoteHimalaya4 => 'Rụt rè chào';

  @override
  String get fishEmoteHimalaya5 => 'Ôm gối';

  @override
  String get fishEmoteHimalaya6 => 'Trốn tuyết';

  @override
  String get fishEmoteHimalaya7 => 'Phù';

  @override
  String get fishEmoteHimalaya8 => 'Bẽn lẽn';

  @override
  String get fishEmoteScottish1 => 'Chê';

  @override
  String get fishEmoteScottish2 => 'Ta đây';

  @override
  String get fishEmoteScottish3 => 'Uống trà';

  @override
  String get fishEmoteScottish4 => 'Được đấy';

  @override
  String get fishEmoteScottish5 => 'Ngầu';

  @override
  String get fishEmoteScottish6 => 'Cạn lời';

  @override
  String get fishEmoteScottish7 => 'Cục bột';

  @override
  String get fishEmoteScottish8 => 'Dỗi';

  @override
  String get fishEmoteCalico1 => 'Lè lưỡi';

  @override
  String get fishEmoteCalico2 => 'Cười lăn';

  @override
  String get fishEmoteCalico3 => 'Vồ len';

  @override
  String get fishEmoteCalico4 => 'Nhảy cẫng';

  @override
  String get fishEmoteCalico5 => 'Chữ V';

  @override
  String get fishEmoteCalico6 => 'Mắt sao';

  @override
  String get fishEmoteCalico7 => 'Bleh';

  @override
  String get fishEmoteCalico8 => 'Tung tim';

  @override
  String get fishSpeciesPerch => 'Cá rô';

  @override
  String get fishSpeciesTilapia => 'Cá rô phi';

  @override
  String get fishSpeciesCarp => 'Cá chép';

  @override
  String get fishSpeciesCatfish => 'Cá trê';

  @override
  String get fishSpeciesKoi => 'Cá koi';

  @override
  String get fishSpeciesGoldfish => 'Cá vàng';

  @override
  String get fishSpeciesCatMew => 'Mèo Nessie';

  @override
  String get fishSpeciesSardine => 'Cá mòi';

  @override
  String get fishSpeciesMackerel => 'Cá thu';

  @override
  String get fishSpeciesClownfish => 'Cá hề';

  @override
  String get fishSpeciesPufferfish => 'Cá nóc';

  @override
  String get fishSpeciesFlipFlop => 'Dép tông';

  @override
  String get fishSpeciesOldBoot => 'Ủng cũ';

  @override
  String get fishSpeciesTinCan => 'Lon rỗng';

  @override
  String get fishSpeciesGoby => 'Cá bống';

  @override
  String get fishSpeciesMudskipper => 'Cá thòi lòi';

  @override
  String get fishSpeciesGrouper => 'Cá mú';

  @override
  String get fishSpeciesButterflyfish => 'Cá bướm';

  @override
  String get fishSpeciesCavefish => 'Cá hang mù';

  @override
  String get fishSpeciesLanternfish => 'Cá đèn lồng';

  @override
  String get fishSpeciesSeaDragon => 'Cá rồng biển';

  @override
  String get fishSpeciesMoonfish => 'Cá nguyệt quang';

  @override
  String get fishSpeciesSeashell => 'Vỏ sò';

  @override
  String get fishRarityCommon => 'Phổ biến';

  @override
  String get fishRarityRare => 'Hiếm';

  @override
  String get fishRarityPrecious => 'Quý';

  @override
  String get fishRarityVeryRare => 'Cực hiếm';

  @override
  String get fishRarityLegendary => 'Huyền thoại';

  @override
  String get fishRarityJunk => 'Đồ thất lạc';

  @override
  String get fishHabitatVillageSea => 'Làng / Biển';

  @override
  String get fishHabitatAnyWater => 'Mọi vùng nước';

  @override
  String get fishHabitatIslandBeach => 'Bãi cát trên đảo';

  @override
  String get nightCatsInCagesLingerFor => 'Mèo trong lồng nán lại 6 giây';

  @override
  String get nightCatsStopSwitchingBushesFor => 'Mèo ngừng đổi bụi 6 giây';

  @override
  String get nightAllRaftsStopFor6 => 'Mọi bè đứng yên 6 giây';

  @override
  String get nightStoppedTrainKeepsItsDoors =>
      'Tàu đang dừng giữ cửa mở 6 giây';

  @override
  String get nightCatsInMachineLieStill => 'Mèo trong thùng nằm yên 6 giây';

  @override
  String get nightHelperCalmCages => 'Đóng hụt không làm mèo hoảng 8 giây';

  @override
  String get nightHittingCatOrMissingHerd =>
      'Chạm trúng hay lùa hụt không bị phạt 8 giây';

  @override
  String get nightRaftsHittingRocksOrEach =>
      'Bè đâm đá hay va nhau chỉ dừng lại 8 giây';

  @override
  String get nightHelperCalmClaw => 'Mèo không né càng, không quẫy rơi 8 giây';

  @override
  String get nightCatsWalkToLinesTwice =>
      'Mèo ra vạch nhanh gấp đôi, sai toa đứng chờ 8 giây';

  @override
  String get nightCageLockWindowDrainsAt =>
      'Cửa sổ chốt lồng hao chậm một nửa 10 giây';

  @override
  String get nightCatsSwitchBushesAtHalf => 'Mèo đổi bụi chậm một nửa 10 giây';

  @override
  String get nightWaterFlowsAtHalfSpeed =>
      'Dòng nước chảy chậm một nửa 10 giây';

  @override
  String get nightStoppedTrainClosesItsDoors =>
      'Tàu đang dừng đóng cửa chậm một nửa 10 giây';

  @override
  String get nightGrabRange50WiderFor => 'Tầm gắp rộng thêm 50% trong 10 giây';

  @override
  String get nightLockWhenCatIs70 =>
      'Chốt được khi mèo đã vào 70% trong 10 giây';

  @override
  String get nightBushesWithCatsShakeFor => 'Bụi có mèo rung lên trong 10 giây';

  @override
  String get nightEveryDockAcceptsEveryColour =>
      'Bến nào cũng nhận mọi màu 10 giây';

  @override
  String get nightEveryGrabHoldsCatsDon =>
      'Gắp đâu chắc đó, mèo không rơi 10 giây';

  @override
  String get nightEveryCarAcceptsEveryBreed =>
      'Toa nào cũng nhận mọi giống 10 giây';

  @override
  String get night2CatsTrustBaitAnd =>
      '2 mèo tin mồi, vào lồng nán thêm 2 giây';

  @override
  String get night2CatsMove1Bush => '2 mèo nhích 1 bụi về phía giỏ';

  @override
  String get night2RaftsSwitchToLane =>
      '2 bè tự chuyển sang luồng bến đúng màu';

  @override
  String get night2CatsWalkRightUp => '2 mèo tự đi về sát miệng thả';

  @override
  String get night2WaitingCatsWalkTo => '2 mèo đang chờ tự ra đúng vạch toa';

  @override
  String nightRescueRhythmMoonlight(Object reward) {
    return 'Cứu đúng nhịp · +$reward Nguyệt quang';
  }

  @override
  String get nightPairWithLongWickTo =>
      'Ghép Bấc dài để giữ nhiều đèn sáng cùng lúc.';

  @override
  String get nightPairWithPrismMoonSpots =>
      'Ghép Lăng kính: đốm trăng vẫn tạo giao sáng.';

  @override
  String get nightPairWithBrightLanternTo =>
      'Ghép Đèn sáng để mở rộng góc nghỉ.';

  @override
  String get nightPairWithLanternRelayTo =>
      'Ghép Đèn nối tiếp để bù số đèn ít.';

  @override
  String get nightPairWithFragrantFishSo =>
      'Ghép Cá thơm để mèo tới cá xe thả nhanh hơn.';

  @override
  String get nightPairWithClothWheelsTo =>
      'Ghép Bánh xe bọc vải để giảm thêm ồn.';

  @override
  String get nightPairWithClosingBellTo =>
      'Ghép Chuông tan chợ để cứu và giảm ồn lâu hơn.';

  @override
  String get nightPairWithRescueRhythmTo =>
      'Ghép Cứu đúng nhịp để vừa giảm ồn vừa kiếm thêm.';

  @override
  String get nightPairWithSharedFishPlatter =>
      'Ghép Mâm cá chung để đón mèo từ hai phía.';

  @override
  String get nightPairWithWidePlanksSo =>
      'Ghép Ván rộng để mèo qua cầu dễ hơn.';

  @override
  String get nightPairWithFishReserveUnclaimed =>
      'Ghép Cá dự trữ: hoàn cá chưa ai nhận, không hoàn phần đã ăn.';

  @override
  String get nightPairWithLanternBellAuto =>
      'Ghép Chuông đèn: lần tự mở lại có nhịp chuông.';

  @override
  String get nightPairWithEagerHelpersTo =>
      'Ghép Trợ thủ hăng hái để dùng kỹ năng thường xuyên.';

  @override
  String get nightFreeFishAndFishAlready =>
      'Cá miễn phí và cá đã có mèo nhận không được hoàn.';

  @override
  String get nightWarmHugExtendsChainWindow =>
      'Vòng tay ấm kéo dài cửa sổ nối chuỗi thêm 2s/cấp.';

  @override
  String get nightPairWithFragrantFishTo =>
      'Ghép Cá thơm để bắt đầu đêm nhanh hơn.';

  @override
  String get nightPairFragrantSpread =>
      'Ghép Cá thơm để tăng tầm lan tỏa 35%/cấp.';

  @override
  String get nightPairWithBlackCatHelper =>
      'Ghép trợ thủ mèo đen để hạn chế mèo gần giật mình.';

  @override
  String get nightPairWithSharedTriggerTo =>
      'Ghép Dây giật chung để canh nhiều ngăn cùng lúc.';

  @override
  String get nightPairFragrantCages =>
      'Ghép Cá thơm để bù thời gian dẫn mèo vào lồng.';

  @override
  String get nightPairWithDeepBaitSo =>
      'Ghép Mồi sâu để hai mèo cùng ở trong cửa sổ chốt.';

  @override
  String get nightPairWithStillReedsTo =>
      'Ghép Lau lặng gió để lần theo từng bước dễ hơn.';

  @override
  String get nightPairFragrantBushes =>
      'Ghép Cá thơm để dụ mèo vào bụi đã chọn.';

  @override
  String get nightPairBlackCatHerding =>
      'Ghép trợ thủ mèo đen để lùa mèo an toàn hơn.';

  @override
  String get nightPairWithLanternBellFirst =>
      'Ghép Chuông đèn: lần tìm thấy đầu tiên kích hoạt chuông.';

  @override
  String get nightPairWithHiddenRocksTo =>
      'Ghép Đá ngầm để đi đường ngắn mạo hiểm.';

  @override
  String get nightPairWithFragrantFishAnd =>
      'Ghép Cá thơm và cá neo bè để có thêm thời gian bẻ cửa.';

  @override
  String get nightPairWithDockRopeRafts =>
      'Ghép Dây kéo bến: bè cạnh bến chung cũng được kéo vào.';

  @override
  String get nightPairWithSharedDockSo =>
      'Ghép Bến chung để luồng giữa và hai bên dễ cập bến.';

  @override
  String get nightPairWithStationPorterTo =>
      'Ghép Nhân viên ga để kịp xếp nhiều mèo mỗi chuyến.';

  @override
  String get nightPairWithSharedCarSo =>
      'Ghép Toa chung để mèo tới muộn vẫn kịp lên tàu.';

  @override
  String get nightHardToSortCatsCan => 'Mèo khó xếp có thể đưa vào toa giữa.';

  @override
  String get nightPairWithEarlyWhistleTo =>
      'Ghép Còi báo sớm để đổi vạch nhiều lần trước khi tàu tới.';

  @override
  String get nightPairWithWideClawEasy =>
      'Ghép Càng rộng: ngắm dễ mà gắp vẫn chắc.';

  @override
  String get nightPairWithDoubleGrabSo =>
      'Ghép Gắp đôi để tầm rộng bắt được hai mèo.';

  @override
  String get nightPairWithFishToGather =>
      'Ghép Cá để gom mèo rồi gắp liên tục.';

  @override
  String get nightDropFishSoCatsBunch =>
      'Thả cá cho mèo tụ lại rồi gắp một lần hai con.';

  @override
  String get nightLanternBell => 'Chuông đèn';

  @override
  String nightChainX(Object chain) {
    return 'Liên hoàn x$chain';
  }

  @override
  String nightPrismMoonlight(Object reward) {
    return 'Lăng kính · +$reward Nguyệt quang';
  }

  @override
  String nightMoonPouchBanner(Object seconds) {
    return 'Túi trăng · trợ thủ hồi nhanh ${seconds}s';
  }

  @override
  String nightHelpedCats(Object relicName, Object helped) {
    return '$relicName · giúp $helped mèo';
  }

  @override
  String nightRelicCatsStep(Object relicName, Object count) {
    return '$relicName · $count mèo tiến 1 bước';
  }

  @override
  String get night2sAfterglow => '+2s dư sáng';

  @override
  String get night1CatHearsBell20 => '+1 mèo nhận chuông, +20% tầm';

  @override
  String get night1sHelperRechargePerBeat => '+1s hồi trợ thủ mỗi nhịp';

  @override
  String get night2sChainWindow => '+2s cửa sổ nối chuỗi';

  @override
  String get night1MoonlightPerRescueAt =>
      '+1 Nguyệt quang mỗi lần cứu ở giao sáng';

  @override
  String get nightLanternsGlowWhileAfterGoing => 'Đèn tắt còn sáng thêm';

  @override
  String get nightQuietAfterCartsLastsLonger => 'Yên tĩnh sau xe lâu hơn';

  @override
  String get nightRetractedBridgesGlowWhileLonger =>
      'Cầu thu lại còn sáng thêm';

  @override
  String get nightCatsLingerInCagesLonger => 'Mèo nán trong lồng lâu hơn';

  @override
  String get nightPawPrintsStayVisibleLonger => 'Vết chân hiện lâu hơn';

  @override
  String get nightRaftAnchorFishLastsLonger => 'Cá neo bè lâu hơn';

  @override
  String get nightTrainsStayAtPlatformLonger => 'Tàu dừng ga lâu hơn';

  @override
  String get nightFishKeepsCatsGatheredLonger => 'Cá giữ mèo tụ lâu hơn';

  @override
  String nightCatsEdgeTowardsBasket(Object control) {
    return '$control: mèo nhích về giỏ';
  }

  @override
  String nightHoldNearbyRafts2s(Object control) {
    return '$control: giữ bè gần 2s';
  }

  @override
  String nightCatsWalkToTheirLine(Object control) {
    return '$control: mèo tự ra vạch';
  }

  @override
  String nightNearbyCatsLieStill(Object control) {
    return '$control: mèo gần nằm yên';
  }

  @override
  String nightNearbyCatsTrustBait(Object control) {
    return '$control: mèo gần tin mồi';
  }

  @override
  String nightNearbyCatsMoveStep(Object control) {
    return '$control: mèo gần tiến bước';
  }

  @override
  String nightHelpersRecharge2s(Object control) {
    return '$control: trợ thủ hồi 2s';
  }

  @override
  String get nightChainRescuesHelpNearbyCats => 'Cứu liên tiếp: giúp mèo gần';

  @override
  String nightRescueWhereMoonMeets3(Object light) {
    return 'Cứu ở giao trăng và $light: +3';
  }

  @override
  String get nightAfterglowStillChainsCharmAnd =>
      'Dư sáng vẫn nối chuỗi Bùa và giao sáng Lăng kính.';

  @override
  String get nightMoonPouchTriggersTogetherOn =>
      'Túi trăng: cùng kích hoạt ở lần dùng đầu tiên.';

  @override
  String get nightLanternBellMovesCatsStep =>
      'Chuông đèn: vừa tiến bước vừa hồi trợ thủ.';

  @override
  String get nightPrismChainsOf3Give =>
      'Lăng kính: chuỗi từ 3 thưởng thêm 2 Nguyệt quang.';

  @override
  String get nightChainCharmChainsOf3 =>
      'Bùa liên hoàn: chuỗi từ 3 thưởng thêm 2 Nguyệt quang.';

  @override
  String nightArrivalRule(Object pace, Object description) {
    return 'Nhịp $pace: $description';
  }

  @override
  String get nightCatsInLightBehaveBetter =>
      'Mèo trong vùng sáng ngoan hơn, chờ bế lâu gấp đôi';

  @override
  String get nightThickCloudsMoonStaysCovered =>
      'Mây dày: trăng bị che lâu hơn';

  @override
  String nightBedsMoveEvery(Object seconds) {
    return 'Các ổ dời chỗ sau mỗi $seconds giây';
  }

  @override
  String nightOnlyBaitFishAllNight(Object fishCount) {
    return 'Chỉ có $fishCount cá mồi cả đêm';
  }

  @override
  String get nightLastCatIsBossCat => 'Con mèo cuối cùng là mèo trùm';

  @override
  String get nightThickClouds => 'Mây dày';

  @override
  String get nightMovingBeds => 'Ổ dời chỗ';

  @override
  String nightFish(Object fishCount) {
    return '$fishCount cá';
  }

  @override
  String get nightAllCatsHaveArrived => 'Đã tới đủ mèo';

  @override
  String get nightNextWaveWaitsForSpace => 'Đợt tới chờ chỗ';

  @override
  String nightNextWaveIn(Object seconds) {
    return 'Đợt tới: ${seconds}s';
  }

  @override
  String get nightDaybreakAlready => 'TRỜI SÁNG MẤT RỒI!';

  @override
  String get nightDrop => 'THẢ';

  @override
  String get nightGrabMiddleIfClawLands =>
      'Gắp giữa người: càng hạ lệch thì mèo dễ tuột giữa chừng';

  @override
  String get nightTemperBlackCatsDodgeClaw =>
      'Tính nết: mèo đen né càng, tam thể quẫy dễ rơi';

  @override
  String get nightSwingingClawClawSwaysAs => 'Càng lắc: càng đung đưa khi hạ';

  @override
  String get nightFastCatsCatsInMachine =>
      'Mèo nhanh: mèo trong thùng đi nhanh hơn';

  @override
  String get nightDropFishInsideMachine => 'Thả cá vào trong thùng máy';

  @override
  String get nightMissedGrab => 'Gắp trượt!';

  @override
  String get nightCatSlippedOutOfClaw =>
      'Mèo tuột khỏi càng! Ngắm vào giữa người mèo';

  @override
  String get nightGrabbedToy1Moonlight => 'Gắp được đồ chơi! +1 Nguyệt quang';

  @override
  String get nightSignalCartTapCartTo =>
      'Ra hiệu xe: chạm xe đẩy để nó đi nhẹ; chạm khi biển báo còn sáng thì xe đi êm hẳn';

  @override
  String get nightQuietAfterCartCatsBehave =>
      'Yên tĩnh sau xe: mèo ngoan, độ ồn giảm nhanh';

  @override
  String get nightFishCartUnclaimedFishBy =>
      'Xe chở cá: cá chưa ai nhận ven đường được chở đi';

  @override
  String get nightCartWillGoFullySilent => 'Xe sẽ đi êm hẳn';

  @override
  String get nightCartGoesBitQuieter => 'Xe đi nhẹ lại';

  @override
  String get nightMatchingDocksRaftsOnlyDock =>
      'Bến cùng màu: bè chỉ cập bến có màu giống cờ mèo';

  @override
  String nightRaftAnchorFishDropFish(Object seconds) {
    return 'Cá neo bè: thả cá lên bè để giữ bè ${seconds}s';
  }

  @override
  String get nightLinkedGatesOneGateTurns =>
      'Cửa nối cột: một cửa đổi hướng cả cột';

  @override
  String get nightRaftCollisionsTwoRaftsThat =>
      'Va bè: hai bè đi sát nhau cùng quay lại';

  @override
  String get nightDropFishOntoRaft => 'Thả cá lên một chiếc bè';

  @override
  String nightDockSwitchedTo(Object dock, Object breed) {
    return 'Bến $dock đổi sang $breed';
  }

  @override
  String get nightWrongDockRaftsMustReach =>
      'Nhầm bến! Bè phải về bến cùng màu';

  @override
  String get nightTwoRaftsCollidedBackTo =>
      'Hai bè va nhau! Quay lại bến xuất phát';

  @override
  String get nightRaftDriftedOffCourseBack =>
      'Bè lạc luồng! Quay lại bến xuất phát';

  @override
  String get nightLitZoneCatsBehaveAnd =>
      'Vùng sáng: mèo ngoan, không giở chiêu';

  @override
  String get nightMoonSpotsBlueSpotStays =>
      'Đốm trăng: đốm xanh còn sáng sau khi vệt trăng qua';

  @override
  String get nightLanternRelayLightingLanternAdds =>
      'Đèn nối tiếp: bật đèn nối giờ cho đèn gần nhất';

  @override
  String get nightLanternIsCoolingDownWait => 'Đèn đang nguội, chờ một chút';

  @override
  String get nightCarSignsCatsOnlyBoard =>
      'Biển toa: mèo chỉ lên toa có biển cùng màu vòng chân';

  @override
  String get nightLineUpTapCatThen => 'Xếp vạch: chạm mèo rồi chạm vạch toa';

  @override
  String get nightLateSignsSignsOnlyAppear =>
      'Biển muộn: biển chỉ hiện khi tàu vào ga';

  @override
  String get nightShortStopsTrainStaysAt => 'Dừng ngắn: tàu đứng ga ít hơn';

  @override
  String get nightBusyLineNextTrainComes => 'Tàu dày: chuyến sau tới sớm hơn';

  @override
  String get nightDropFishOnEmptyLine =>
      'Thả cá vào vạch trống để gọi mèo đang chờ';

  @override
  String nightWrongCarGoesBackTo(Object breed) {
    return 'Sai toa! $breed quay lại ghế chờ';
  }

  @override
  String get nightThreeRoofsCatsAppearOn => 'Ba mái: mèo xuất hiện ở cả ba mái';

  @override
  String get nightMiddleRoofOnlyPutFish =>
      'Mái giữa: chỉ đặt cá ở mái giữa, hạ cầu cho mèo sang';

  @override
  String nightBridgeRepairing(Object seconds) {
    return 'Cầu đang sửa · ${seconds}s';
  }

  @override
  String get nightPlankBridgeIsBeingPulled => 'Cầu ván đang được kéo lại';

  @override
  String get nightCageTrapsEveryBreedWalks =>
      'Lồng bắt: mọi giống mèo đều vào lồng, không cần bế';

  @override
  String get nightGreenLockTapWhenCage =>
      'Chốt xanh: chạm khi lồng sáng xanh; trùm nán ngắn hơn';

  @override
  String get nightDropFishInEmptyCage => 'Thả cá vào trong lồng trống';

  @override
  String get nightThisSlotIsBusyPick => 'Ngăn này đang bận, hãy chọn ngăn khác';

  @override
  String get nightWaitForCatToGet => 'Chờ mèo vào rồi mới chốt cửa';

  @override
  String get nightMissedWaitForGreenSignal =>
      'Đóng hụt! Chờ tín hiệu xanh khi mèo vào trọn lồng';

  @override
  String get nightReedTracksCatThatMoves =>
      'Vết lau: mèo đổi bụi để lại vết chân vàng';

  @override
  String get nightHerdingTapBushNextTo =>
      'Lùa mèo: chạm bụi sát mèo, mèo chạy thẳng 1 bụi ra xa chỗ chạm';

  @override
  String get nightMissedHerdIfNoCat =>
      'Lùa hụt: chạm mà không mèo nào chạy, mèo gần đó đổi chỗ';

  @override
  String get nightTappingCatItPanicsAnd =>
      'Chạm trúng mèo: mèo chạy loạn, tính lỗi';

  @override
  String get nightPutFishInReedBush => 'Đặt cá vào một bụi lau';

  @override
  String get nightThisBushIsRustlingTap =>
      'Bụi này có tiếng động, hãy chạm để tìm';

  @override
  String get nightBushNotReady => 'Bụi này chưa dùng được';

  @override
  String get nightYouHitHidingSpotCat => 'Chạm trúng chỗ nấp! Mèo chạy loạn';

  @override
  String get nightMissedNearbyCatsSwitchSpots =>
      'Lùa hụt! Mèo quanh đó đổi chỗ';

  @override
  String nightHerdedCatsReachedExit(Object saved) {
    return 'Lùa thành công · $saved mèo ra lối';
  }

  @override
  String get nightCatWasHerdedToFarther => 'Mèo bị lùa sang bụi xa hơn';

  @override
  String get nightCatIsHidingQuietlyIn => 'Mèo nép yên trong bụi';

  @override
  String get nightNoCatNextToThis => 'Không có mèo cạnh bụi này';

  @override
  String get nightReedBellBushJustShook => 'Chuông lau: có bụi vừa rung mạnh';

  @override
  String get nightCatJustCreptIntoBush => 'Có mèo vừa chui vào bụi có cá';

  @override
  String get nightPutFishOnMiddleRoof => 'ĐẶT CÁ Ở MÁI GIỮA';

  @override
  String nightBridgeFixing(Object seconds) {
    return 'SỬA ${seconds}s';
  }

  @override
  String nightNoise(Object noise) {
    return 'ĐỘ ỒN $noise/100';
  }

  @override
  String nightQuietRescueNow(Object seconds) {
    return 'YÊN TĨNH ${seconds}s · CỨU MÈO LÚC NÀY';
  }

  @override
  String get nightShhCatsAreSpooked => 'SUỴT! MÈO ĐANG HOẢNG';

  @override
  String get nightSignalledCartWillGoQuietly => 'ĐÃ RA HIỆU · XE SẼ ĐI ÊM';

  @override
  String get nightCartComingTapSignTo =>
      'XE ĐẨY SẮP QUA · CHẠM BIỂN ĐỂ RA HIỆU';

  @override
  String nightCageLabel(Object cage, Object lane) {
    return 'LỒNG $cage$lane';
  }

  @override
  String get nightLockNow => 'CHỐT NGAY';

  @override
  String get nightWaiting => 'CHỜ MÈO';

  @override
  String get nightAddBait => 'THẢ MỒI';

  @override
  String get nightCatComing => 'MÈO ĐANG TỚI';

  @override
  String get nightCatSniffing => 'MÈO DÒ ĐƯỜNG';

  @override
  String get nightEntering => 'ĐANG VÀO';

  @override
  String get nightEating => 'ĐANG ĂN';

  @override
  String get nightLocked => 'ĐÃ CHỐT';

  @override
  String get nightCatLeaving => 'MÈO ĐANG RA';

  @override
  String nightCageWait(Object seconds) {
    return 'CHỜ ${seconds}s';
  }

  @override
  String nightPickCardNightCleared(Object night) {
    return 'CHỌN THẺ · QUA ĐÊM $night';
  }

  @override
  String nightWallet(Object lastSilverReward, Object silver) {
    return '+$lastSilverReward · Ví $silver';
  }

  @override
  String nightNextNight(Object map) {
    return 'Đêm tới: $map';
  }

  @override
  String get nightVisitShopAfterPicking => 'Chọn xong ghé cửa hàng';

  @override
  String get nightEveryCardIsFullyUpgraded => 'Đã nâng tối đa mọi thẻ.';

  @override
  String get nightPick1CardHoldCard => 'Chọn 1 thẻ · Giữ thẻ để xem chi tiết';

  @override
  String get nightPreviewCardsPickingOpensIn =>
      'Xem thẻ trước · Mở chọn sau 2 giây';

  @override
  String nightDeckHoldToView(Object count) {
    return 'Bộ thẻ: $count · Giữ để xem';
  }

  @override
  String nightTradeOff(Object cost) {
    return 'Đổi lại: $cost';
  }

  @override
  String nightPickNowMoonlight(Object mapCardBonus) {
    return 'Chọn ngay: +$mapCardBonus Nguyệt quang';
  }

  @override
  String get nightDeal => 'GIAO KÈO';

  @override
  String get nightMapCard => 'THẺ BẢN ĐỒ';

  @override
  String get nightGeneral => 'DÙNG CHUNG';

  @override
  String nightPairingWith(Object title) {
    return 'Đang ghép $title';
  }

  @override
  String nightPairsWith(Object title) {
    return 'Ghép $title';
  }

  @override
  String get nightHasComboHoldToView => 'Có combo · Giữ để xem';

  @override
  String nightPicked(Object count, Object limit) {
    return 'Đã chọn $count/$limit';
  }

  @override
  String get nightBossNight => 'CÓ TRÙM';

  @override
  String get nightMission => 'NHIỆM VỤ';

  @override
  String nightRescueCats(Object quota) {
    return 'Cứu $quota mèo';
  }

  @override
  String get nightConditions => 'ĐIỀU KIỆN';

  @override
  String get nightNormalNight => 'Đêm thường';

  @override
  String get nightHowToPlay => 'CÁCH CHƠI';

  @override
  String get nightLightUp => 'Bật đèn';

  @override
  String get nightTapLanternToMakeLit => 'Chạm đèn để tạo vùng sáng';

  @override
  String get nightLureCats => 'Dụ mèo';

  @override
  String get nightFeedOrPlayWithCats => 'Cho ăn hoặc chơi với mèo';

  @override
  String get nightCarryToBed => 'Bế vào ổ';

  @override
  String get nightDragCatsToRightBed => 'Kéo mèo vào đúng ổ';

  @override
  String get nightSignalCarts => 'Ra hiệu xe';

  @override
  String get nightTapSignWhenCartIs => 'Chạm biển báo khi xe sắp qua';

  @override
  String get nightStayQuiet => 'Giữ yên';

  @override
  String get nightGuideQuietInfo => 'Tránh để độ ồn đầy';

  @override
  String get nightPlaceFish => 'Đặt cá';

  @override
  String get nightOnlyOnMiddleRoof => 'Chỉ đặt ở mái giữa';

  @override
  String get nightLowerBridges => 'Hạ cầu';

  @override
  String get nightOpenWayForCatsTo => 'Mở đường cho mèo sang';

  @override
  String get nightBait => 'Thả mồi';

  @override
  String get nightDragFishIntoCage => 'Kéo cá vào lồng';

  @override
  String get nightWaitForGreen => 'Chờ xanh';

  @override
  String get nightCatIsFullyInside => 'Mèo vào trọn lồng';

  @override
  String get nightLock => 'Chốt lồng';

  @override
  String get nightTapWhenCageIsGreen => 'Chạm khi lồng xanh';

  @override
  String get nightAim => 'Ngắm';

  @override
  String get nightHoldToMoveClaw => 'Giữ nút ◀ ▶ để dời càng';

  @override
  String get nightDropClaw => 'Thả càng';

  @override
  String get nightDropOnMiddleOfCat => 'Hạ giữa người mèo thì chắc';

  @override
  String get nightToChute => 'Về miệng';

  @override
  String get nightCatDroppedInChuteIs => 'Mèo rơi vào miệng là cứu';

  @override
  String get nightReadSigns => 'Xem biển';

  @override
  String get nightSignColourIsCatS => 'Màu biển là toa cho mèo';

  @override
  String get nightLineUp => 'Ra vạch';

  @override
  String get nightTapCatThenTapLine => 'Chạm mèo rồi chạm vạch';

  @override
  String get nightBoard => 'Lên tàu';

  @override
  String get nightCatsBoardWhenTrainStops => 'Tàu dừng là mèo lên';

  @override
  String get nightSwitchGates => 'Bẻ cửa';

  @override
  String get nightTapToChangeWaterS => 'Chạm để đổi hướng nước';

  @override
  String get nightMatchColours => 'Nhìn màu';

  @override
  String get nightRaftFlagMatchesDockColour => 'Cờ bè hợp màu bến';

  @override
  String get nightRightDock => 'Đúng bến';

  @override
  String get nightWrongColourTurnsBack => 'Sai màu thì quay lại';

  @override
  String get nightFollowTracks => 'Theo vết';

  @override
  String get nightLookAtNewestReedTracks => 'Nhìn vết lau mới nhất';

  @override
  String get nightTapBehindCats => 'Chạm sau mèo';

  @override
  String get nightNoisePushesCatsAlong => 'Tiếng động đẩy mèo đi';

  @override
  String get nightToBasket => 'Về giỏ';

  @override
  String get nightCatReachingExitIsRescued => 'Mèo tới lối ra là cứu';

  @override
  String get nightRelics => 'CỔ VẬT';

  @override
  String get nightBuyAtShopAfterEven => 'Mua ở tiệm sau đêm chẵn';

  @override
  String get nightTapSlotToSeeIts => 'Chạm ô để xem tác dụng ở map này';

  @override
  String get nightMoonlightRelics => 'CỔ VẬT DƯỚI TRĂNG';

  @override
  String nightContinueNight(Object night) {
    return 'ĐI TIẾP · ĐÊM $night';
  }

  @override
  String get nightBuyRelicYouOwnTo =>
      'Mua lại cổ vật đã có để lên bậc · Chạm ô trong túi để xem hoặc bán';

  @override
  String nightRefreshCounterMoonlight(Object price) {
    return 'Đổi hàng trên quầy · $price Nguyệt quang';
  }

  @override
  String get nightBag => 'TÚI';

  @override
  String nightRelicTier(Object title, Object tier) {
    return '$title · Bậc $tier/3';
  }

  @override
  String nightUnlock1MoreBagSlot(Object slotPrice) {
    return 'Mở thêm 1 ô túi · $slotPrice Nguyệt quang';
  }

  @override
  String nightEachLevelAdds(Object levelPerk) {
    return 'Mỗi bậc thêm: $levelPerk';
  }

  @override
  String nightRelicSell(Object price) {
    return 'BÁN +$price';
  }

  @override
  String nightRelicNextTier(Object tier, Object levelPerk) {
    return 'Lên bậc $tier: $levelPerk';
  }

  @override
  String get nightBought => 'ĐÃ MUA';

  @override
  String get nightBagFull => 'TÚI ĐẦY';

  @override
  String nightRelicBuyTier(Object tier, Object price) {
    return 'BẬC $tier · $price';
  }

  @override
  String get nightSurviveAsManyNightsAs => 'Trụ qua càng nhiều đêm càng tốt';

  @override
  String get nightRescueEnoughCatsBeforeDawn =>
      'Cứu đủ mèo trước trời sáng, rồi chọn 1 thẻ. Cứu mèo +1 Nguyệt quang, qua đêm thưởng thêm. Chọn tối đa 2 trợ thủ. Qua mỗi 2 đêm ghé tiệm cổ vật.';

  @override
  String get nightPickAtLeast1Cat => 'CHỌN ÍT NHẤT 1 MÈO';

  @override
  String nightStartWithHelpers(Object helpers) {
    return 'BẮT ĐẦU · $helpers';
  }

  @override
  String get nightBuyAtCampShop => 'Mua ở cửa hàng trại mèo';

  @override
  String nightHelperCooldown(Object seconds) {
    return 'Hồi ${seconds}s';
  }

  @override
  String get nightMapBackyard => 'Sân sau dưới trăng';

  @override
  String get nightMapBackyardRule =>
      'Chạm đèn lồng để thắp; mèo trong vùng sáng không giở chiêu';

  @override
  String get nightMapBackyardMission => 'Bế mỗi mèo vào đúng ổ';

  @override
  String get nightMapBackyardControl => 'Thắp đèn lần đầu';

  @override
  String get nightMapBackyardLight => 'đèn lồng';

  @override
  String get nightMapMarketAlley => 'Hẻm chợ đêm';

  @override
  String get nightMapMarketAlleyRule =>
      'Giữ độ ồn dưới 100; chạm biển báo để ra hiệu xe đẩy đi êm';

  @override
  String get nightMapMarketAlleyControl => 'Ra hiệu xe lần đầu';

  @override
  String get nightMapMarketAlleyLight => 'biển báo';

  @override
  String get nightMapRooftops => 'Mái nhà';

  @override
  String get nightMapRooftopsRule =>
      'Đặt cá ở mái giữa; hạ cầu để mèo hai mái bên sang ăn';

  @override
  String get nightMapRooftopsControl => 'Hạ cầu lần đầu';

  @override
  String get nightMapRooftopsLight => 'cầu ván';

  @override
  String get nightMapWarehouse => 'Kho hàng';

  @override
  String get nightMapWarehouseRule =>
      'Đặt mồi trong lồng; chờ tín hiệu xanh rồi chốt cửa';

  @override
  String get nightMapWarehouseMission => 'Chốt lồng khi mèo vào trọn';

  @override
  String get nightMapWarehouseControl => 'Mồi mỗi ngăn lần đầu';

  @override
  String get nightMapWarehouseLight => 'lồng';

  @override
  String get nightMapReedGarden => 'Vườn lau';

  @override
  String get nightMapReedGardenRule =>
      'Chạm bụi cạnh mèo để lùa nó tới giỏ lối ra';

  @override
  String get nightMapReedGardenMission => 'Lùa mèo chạy vào giỏ';

  @override
  String get nightMapReedGardenControl => 'Chạm bụi lần đầu';

  @override
  String get nightMapReedGardenLight => 'giỏ';

  @override
  String get nightMapHarbor => 'Bến thuyền';

  @override
  String get nightMapHarborRule => 'Đổi cửa nước để bè chở mèo trôi về bến';

  @override
  String get nightMapHarborMission => 'Đưa bè về bến cùng màu';

  @override
  String get nightMapHarborControl => 'Bẻ cửa nước lần đầu';

  @override
  String get nightMapHarborLight => 'bến';

  @override
  String get nightMapStation => 'Nhà ga đêm';

  @override
  String get nightMapStationRule =>
      'Đưa mèo ra đúng vạch toa trước khi tàu dừng';

  @override
  String get nightMapStationMission => 'Đưa mèo lên đúng toa tàu';

  @override
  String get nightMapStationControl => 'Xếp vạch lần đầu';

  @override
  String get nightMapStationLight => 'cửa toa';

  @override
  String get nightMapClawMachine => 'Máy gắp mèo';

  @override
  String get nightMapClawMachineRule =>
      'Giữ nút trái phải để ngắm, bấm THẢ để gắp mèo vào miệng máy';

  @override
  String get nightMapClawMachineMission => 'Gắp mèo thả vào miệng máy';

  @override
  String get nightMapClawMachineControl => 'Thả càng lần đầu';

  @override
  String get nightMapClawMachineLight => 'miệng thả';

  @override
  String get nightCardScentedFish => 'Cá thơm';

  @override
  String get nightCardScentedFishPerk => 'Mèo chạy tới cá nhanh hơn 35%';

  @override
  String get nightCardWarmHug => 'Vòng tay ấm';

  @override
  String get nightCardWarmHugPerk => 'Bế mèo được lâu hơn 35%';

  @override
  String get nightCardPatience => 'Mèo kiên nhẫn';

  @override
  String get nightCardPatiencePerk => 'Mèo no chờ bế lâu hơn 35%';

  @override
  String get nightCardLazyLunch => 'Bữa trưa no nê';

  @override
  String get nightCardLazyLunchPerk => 'Mèo đi chậm hơn 12%';

  @override
  String get nightCardWideBeds => 'Ổ rộng';

  @override
  String get nightCardWideBedsPerk => 'Ổ to hơn 25%, dễ thả trúng';

  @override
  String get nightCardFishBasketPerk => 'Đêm giới hạn cá có thêm 4 cá';

  @override
  String get nightCardNailedBeds => 'Ổ đóng đinh';

  @override
  String get nightCardNailedBedsPerk => 'Ổ không bao giờ dời chỗ';

  @override
  String get nightCardLongNight => 'Đêm dài';

  @override
  String get nightCardLongNightPerk => 'Mỗi đêm thêm 10 giây';

  @override
  String get nightCardEagerHelpers => 'Trợ thủ hăng hái';

  @override
  String get nightCardEagerHelpersPerk => 'Kỹ năng trợ thủ hồi nhanh hơn 25%';

  @override
  String get nightCardHotCoins => 'Khế ước trăng';

  @override
  String get nightCardHotCoinsPerk => '+40% Nguyệt quang qua đêm';

  @override
  String get nightCardHotCoinsCost =>
      'Mèo nhanh hơn 15%; map không bế mèo: đêm ngắn hơn 10%';

  @override
  String get nightCardNightWind => 'Gió đêm';

  @override
  String get nightCardNightWindPerk => '+25% Nguyệt quang qua đêm';

  @override
  String get nightCardNightWindCost => 'Đèn lồng cháy nhanh gấp đôi';

  @override
  String get nightCardCrowd => 'Nhà đông vui';

  @override
  String get nightCardCrowdCost => 'Thêm 1 mèo trên sân';

  @override
  String get nightCardHiddenFish => 'Giấu cá';

  @override
  String get nightCardHiddenFishCost => '8 cá/đêm; Kho hàng: chỉ tiêu + 2 cá';

  @override
  String get nightCardLongWick => 'Bấc dài';

  @override
  String get nightCardLongWickPerk => 'Đèn lồng cháy lâu hơn 50%';

  @override
  String get nightCardExtraLantern => 'Thêm đèn';

  @override
  String get nightCardExtraLanternPerk => 'Thêm 1 cột đèn lồng trên sân';

  @override
  String get nightCardBrightLantern => 'Đèn sáng';

  @override
  String get nightCardBrightLanternPerk => 'Vùng sáng của đèn rộng hơn 25%';

  @override
  String get nightCardFullMoon => 'Trăng tròn';

  @override
  String get nightCardFullMoonPerk => 'Mây không che trăng nữa';

  @override
  String get nightCardQuietSteps => 'Đệm chân êm';

  @override
  String get nightCardQuietStepsPerk => 'Lỗi thao tác gây ít ồn hơn 50%';

  @override
  String get nightCardSoftWheels => 'Bánh xe bọc vải';

  @override
  String get nightCardSoftWheelsPerk => 'Xe đẩy gây ít ồn hơn 30%';

  @override
  String get nightCardBackupPower => 'Biển báo sớm';

  @override
  String get nightCardBackupPowerPerk => 'Biển báo xe hiện sớm hơn 1.5s/cấp';

  @override
  String get nightCardQuietCorner => 'Góc yên tĩnh';

  @override
  String get nightCardQuietCornerPerk => 'Độ ồn giảm nhanh hơn 1 điểm mỗi giây';

  @override
  String get nightCardBusyMarket => 'Chợ đông';

  @override
  String get nightCardBusyMarketCost => 'Xe đẩy đến nhanh hơn 25%';

  @override
  String get nightCardSturdyPlanks => 'Ván chắc';

  @override
  String get nightCardSturdyPlanksPerk => 'Cầu ván mở lâu thêm 8 giây';

  @override
  String get nightCardQuickCarpenter => 'Thợ mộc nhanh';

  @override
  String get nightCardQuickCarpenterPerk => 'Cầu ván hồi nhanh hơn 50%';

  @override
  String get nightCardWidePlanks => 'Ván rộng';

  @override
  String get nightCardWidePlanksPerk => 'Lối đi trên cầu rộng hơn 50%';

  @override
  String get nightCardRailLights => 'Đèn lan can';

  @override
  String get nightCardRailLightsPerk => 'Ánh sáng quanh cầu rộng hơn';

  @override
  String get nightCardStormyRoof => 'Gió mái';

  @override
  String get nightCardStormyRoofCost => 'Cầu ván chỉ mở nửa thời gian';

  @override
  String get nightCardLanternRelay => 'Đèn nối tiếp';

  @override
  String get nightCardLanternRelayPerk =>
      'Bật đèn: kéo dài đèn gần nhất thêm 2s/cấp';

  @override
  String get nightCardMoonEcho => 'Đốm trăng lưu lại';

  @override
  String get nightCardMoonEchoPerk =>
      'Ánh trăng để lại đốm sáng 3s; thêm 2s/cấp';

  @override
  String get nightCardRestingLight => 'Góc nghỉ';

  @override
  String get nightCardRestingLightPerk =>
      'Trong sáng, thanh chờ/bế chậm thêm 33%/50%';

  @override
  String get nightCardFewerLanterns => 'Đèn ít';

  @override
  String get nightCardFewerLanternsCost => 'Bớt 1 đèn ở sân sau';

  @override
  String get nightCardCartFish => 'Thùng cá trên xe';

  @override
  String get nightCardCartFishPerk =>
      'Mỗi chuyến xe xong thả thêm 1 cá miễn phí';

  @override
  String get nightCardGentleCart => 'Chuyến xe êm';

  @override
  String get nightCardGentleCartPerk => 'Xe đi chậm hơn, gây ít ồn hơn 50%';

  @override
  String get nightCardAfterHours => 'Sau giờ chợ';

  @override
  String get nightCardAfterHoursPerk =>
      'Khoảng yên tĩnh sau xe dài thêm 2s/cấp';

  @override
  String get nightCardClosingBell => 'Chuông tan chợ';

  @override
  String get nightCardClosingBellPerk => 'Cứu khi yên tĩnh: giảm 8 ồn/cấp';

  @override
  String get nightCardPairedBridges => 'Cầu đôi';

  @override
  String get nightCardPairedBridgesPerk =>
      'Mở cầu: cầu đối diện cùng hàng mở 6s';

  @override
  String get nightCardLastStep => 'Nhịp cuối';

  @override
  String get nightCardLastStepPerk => 'Cầu giữ mở khi có mèo đi trên khe';

  @override
  String get nightCardSharedFish => 'Mâm cá chung';

  @override
  String get nightCardSharedFishPerk => 'Cá mái giữa có 2 phần ăn lần lượt';

  @override
  String get nightCardAutoBridge => 'Cầu tự động';

  @override
  String get nightCardAutoBridgePerk => 'Mỗi cầu tự mở lại 1 lần khi hồi xong';

  @override
  String get nightCardRelayRescue => 'Tiếp sức';

  @override
  String get nightCardRelayRescuePerk => 'Cứu mèo: trợ thủ hồi nhanh 2s/cấp';

  @override
  String get nightCardFishReserve => 'Cá dự trữ';

  @override
  String get nightCardFishReservePerk =>
      'Cá chưa ai nhận sau 12s: hoàn cá đã trả';

  @override
  String get nightCardRescueRhythm => 'Cứu đúng nhịp';

  @override
  String get nightCardRescueRhythmPerk =>
      'Cứu nối trong 8s: +1 Nguyệt quang/cấp; tối đa 6/đêm';

  @override
  String get nightCardPreparedBait => 'Chuẩn bị kỹ';

  @override
  String get nightCardPreparedBaitPerk =>
      'Đầu đêm có sẵn 1 cá miễn phí trên sân';

  @override
  String get nightCardNurturingMeal => 'Chăm sóc lan tỏa';

  @override
  String get nightCardNurturingMealPerk =>
      'Mỗi bữa ăn: mèo gần chờ bế thêm 2s/cấp';

  @override
  String get nightCardQuietDoors => 'Cửa êm';

  @override
  String get nightCardQuietDoorsPerk => 'Đóng hụt: vùng hoảng nhỏ hơn 50%/cấp';

  @override
  String get nightCardTwinCages => 'Hai ngăn';

  @override
  String get nightCardTwinCagesPerk =>
      'Mỗi lồng có 2 ngăn, chốt từng ngăn riêng';

  @override
  String get nightCardDeepBait => 'Mồi sâu';

  @override
  String get nightCardDeepBaitPerk =>
      'Mèo vào chậm hơn 25%, nán lại thêm 0.6s/cấp';

  @override
  String get nightCardLinkedDoors => 'Dây giật chung';

  @override
  String get nightCardLinkedDoorsPerk =>
      'Chốt thêm ngăn cùng hàng của lồng kế tiếp nếu có mèo';

  @override
  String get nightCardDewTracks => 'Dấu chân sương';

  @override
  String get nightCardDewTracksPerk => 'Vết mèo đổi bụi hiện lâu thêm 2s/cấp';

  @override
  String get nightCardStillReeds => 'Lau lặng gió';

  @override
  String get nightCardStillReedsPerk => 'Mèo đổi bụi chậm hơn 30%/cấp';

  @override
  String get nightCardSoftParting => 'Rẽ lau nhẹ';

  @override
  String get nightCardSoftPartingPerk =>
      'Chạm trúng bụi có mèo: mèo vẫn nép yên';

  @override
  String get nightCardReedBell => 'Chuông lau';

  @override
  String get nightCardReedBellPerk => 'Mỗi 8s, một bụi có mèo rung mạnh';

  @override
  String get nightCardSturdyRaft => 'Bè chắc';

  @override
  String get nightCardSturdyRaftPerk => 'Đâm đá chỉ dừng 1.5s rồi trôi tiếp';

  @override
  String get nightCardSlowCurrent => 'Dòng chậm';

  @override
  String get nightCardSlowCurrentPerk => 'Bè trôi chậm hơn 20%/cấp';

  @override
  String get nightCardExtraDock => 'Bến chung';

  @override
  String get nightCardExtraDockPerk => 'Một bến nhận mọi giống mèo';

  @override
  String get nightCardDockRope => 'Dây kéo bến';

  @override
  String get nightCardDockRopePerk => 'Bè cạnh bến đúng màu được kéo vào';

  @override
  String get nightCardEarlyWhistle => 'Còi báo sớm';

  @override
  String get nightCardEarlyWhistlePerk => 'Tàu tới chậm hơn 3s/cấp';

  @override
  String get nightCardLongStop => 'Dừng lâu';

  @override
  String get nightCardLongStopPerk => 'Tàu đứng ga thêm 1.5s/cấp';

  @override
  String get nightCardSharedCar => 'Toa chung';

  @override
  String get nightCardSharedCarPerk => 'Toa giữa nhận mọi giống mèo';

  @override
  String get nightCardPorter => 'Nhân viên ga';

  @override
  String get nightCardPorterPerk => 'Mèo đi ra vạch nhanh hơn 50%';

  @override
  String get nightCardStrongClaw => 'Càng chắc';

  @override
  String get nightCardStrongClawPerk => 'Vùng gắp chắc rộng thêm 20%/cấp';

  @override
  String get nightCardWideClaw => 'Càng rộng';

  @override
  String get nightCardWideClawPerk => 'Tầm gắp rộng hơn 25%/cấp';

  @override
  String get nightCardFastClaw => 'Càng nhanh';

  @override
  String get nightCardFastClawPerk => 'Càng chạy và hạ nhanh hơn 35%';

  @override
  String get nightCardDoubleGrab => 'Gắp đôi';

  @override
  String get nightCardDoubleGrabPerk =>
      'Hai mèo cùng trong tầm gắp được cả hai';

  @override
  String get nightVariantYardNormal => 'Sân quen';

  @override
  String get nightVariantYardNormalInfo =>
      'Đèn và ánh trăng theo nhịp quen thuộc.';

  @override
  String get nightVariantYardSpread => 'Đèn tản';

  @override
  String get nightVariantYardSpreadInfo =>
      'Đèn tách ra hai bên và cuối sân; ánh trăng bắt đầu từ bên trái.';

  @override
  String get nightVariantYardSweep => 'Trăng quét';

  @override
  String get nightVariantYardSweepInfo =>
      'Đèn xếp chéo; vệt trăng hẹp hơn và quét nhanh gấp rưỡi.';

  @override
  String get nightVariantMarketNormal => 'Chợ thường';

  @override
  String get nightVariantMarketNormalInfo =>
      'Xe qua đều, có khoảng yên tĩnh sau mỗi chuyến.';

  @override
  String get nightVariantMarketRush => 'Giờ cao điểm';

  @override
  String get nightVariantMarketRushInfo =>
      'Xe qua theo nhịp ngắn dài xen kẽ, có báo trước mỗi chuyến.';

  @override
  String get nightVariantMarketConvoy => 'Xe từng cụm';

  @override
  String get nightVariantMarketConvoyInfo =>
      'Hai chuyến gần nhau rồi nghỉ dài; xe đổi hướng sau mỗi chuyến.';

  @override
  String get nightVariantRoofNormal => 'Cầu thẳng';

  @override
  String get nightVariantRoofNormalInfo =>
      'Hai hàng cầu nối thẳng giữa ba mái.';

  @override
  String get nightVariantRoofStaggered => 'Cầu so le';

  @override
  String get nightVariantRoofStaggeredInfo =>
      'Cầu hai phía lệch hàng; mèo phải đi chéo qua mái giữa.';

  @override
  String get nightVariantRoofRepair => 'Cầu đang sửa';

  @override
  String get nightVariantRoofRepairInfo =>
      'Một cầu cần sửa 10 giây đầu đêm; cầu còn lại cùng phía vẫn dùng được.';

  @override
  String get nightVariantWarehouseNormal => 'Ba lồng';

  @override
  String get nightVariantWarehouseNormalInfo =>
      'Ba lồng ngang sân, chốt cửa khi mèo vào trọn lồng.';

  @override
  String get nightVariantWarehouseStaggered => 'Lồng so le';

  @override
  String get nightVariantWarehouseStaggeredInfo =>
      'Lồng đặt trước sau xen kẽ; chọn mồi để chia mèo ra từng lồng.';

  @override
  String get nightVariantWarehouseService => 'Lồng bảo trì';

  @override
  String get nightVariantWarehouseServiceInfo =>
      'Một lồng cần chuẩn bị 8 giây đầu đêm; hai lồng khác dùng ngay.';

  @override
  String get nightVariantReedNormal => 'Lau tĩnh';

  @override
  String get nightVariantReedNormalInfo =>
      'Mười hai bụi lau, mèo đổi chỗ đều và để lại vết rung.';

  @override
  String get nightVariantReedWindy => 'Gió lau';

  @override
  String get nightVariantReedWindyInfo =>
      'Gió làm mèo đổi bụi nhanh hơn; hãy theo vết mới nhất.';

  @override
  String get nightVariantReedMist => 'Sương lau';

  @override
  String get nightVariantReedMistInfo =>
      'Vết rung tan nhanh, nhưng cá dụ được mèo cách hai bụi.';

  @override
  String get nightVariantHarborNormal => 'Bến giữa';

  @override
  String get nightVariantHarborNormalInfo =>
      'Một bến ở luồng giữa; bẻ cửa nước để đưa bè về đó.';

  @override
  String get nightVariantHarborTwin => 'Hai bến';

  @override
  String get nightVariantHarborTwinInfo =>
      'Hai bến ở luồng trên và dưới, luồng giữa trôi ra mép.';

  @override
  String get nightVariantHarborRocks => 'Đá ngầm';

  @override
  String get nightVariantHarborRocksInfo =>
      'Đá chắn giữa sông; phải vòng qua luồng bên rồi quay lại.';

  @override
  String get nightVariantStationNormal => 'Ga nhỏ';

  @override
  String get nightVariantStationNormalInfo =>
      'Tàu ba toa, bảng điện báo trước biển toa chuyến sau.';

  @override
  String get nightVariantStationLong => 'Tàu dài';

  @override
  String get nightVariantStationLongInfo =>
      'Tàu bốn toa, có thêm vạch để xếp mèo.';

  @override
  String get nightVariantStationLate => 'Đổi biển';

  @override
  String get nightVariantStationLateInfo =>
      'Biển toa chỉ hiện khi tàu đang vào ga.';

  @override
  String get nightVariantClawNormal => 'Máy chuẩn';

  @override
  String get nightVariantClawNormalInfo =>
      'Một miệng thả bên trái, càng hạ thẳng.';

  @override
  String get nightVariantClawTwin => 'Hai miệng';

  @override
  String get nightVariantClawTwinInfo =>
      'Miệng thả ở cả hai bên; càng về miệng gần nhất.';

  @override
  String get nightVariantClawSwing => 'Càng lắc';

  @override
  String get nightVariantClawSwingInfo =>
      'Càng đung đưa khi hạ; canh lúc càng lắc về giữa.';

  @override
  String get nightArrivalSteady => 'Rải đều';

  @override
  String get nightArrivalSteadyInfo =>
      'Mèo tới từng con, cách 3 giây; cứu sạch sân sẽ gọi đợt tới sớm.';

  @override
  String get nightArrivalWaves => 'Từng đợt';

  @override
  String get nightArrivalWavesInfo =>
      'Mỗi đợt tới tối đa 3 mèo, cách 9 giây; sân có thể đông hơn 1 mèo.';

  @override
  String get nightArrivalSurge => 'Dồn nhịp';

  @override
  String get nightArrivalSurgeInfo =>
      'Một mèo tới trước, rồi đợt đông; các đợt nhỏ và đông xen kẽ.';

  @override
  String get nightHelperOrange => 'Giữ giờ';

  @override
  String get nightHelperOrangeSummary =>
      'Mèo, bè và đồng hồ chờ đứng yên; tàu giữ cửa 6 giây';

  @override
  String get nightHelperOrangeEffect =>
      'Đồng hồ chờ bế và bế mèo đứng yên 6 giây';

  @override
  String get nightHelperBlack => 'Trấn an';

  @override
  String get nightHelperBlackSummary =>
      'Mèo không hoảng, làm hụt không bị phạt 8 giây';

  @override
  String get nightHelperBlackEffect =>
      'Mèo không giật mình, không giở chiêu 8 giây';

  @override
  String get nightHelperScottish => 'Làm chậm';

  @override
  String get nightHelperScottishSummary =>
      'Chậm một nửa 10 giây; máy gắp: càng gắp rộng hơn';

  @override
  String get nightHelperScottishEffect =>
      'Sân đóng băng: mèo chậm một nửa 10 giây';

  @override
  String get nightHelperCalico => 'Chắc ăn';

  @override
  String get nightHelperCalicoSummary =>
      'Cứu dễ hơn 10 giây: ổ, bến, toa nào cũng nhận';

  @override
  String get nightHelperCalicoEffect =>
      'Thả vào ổ nào cũng bật về đúng ổ 10 giây';

  @override
  String get nightHelperHimalaya => 'Gọi mèo';

  @override
  String get nightHelperHimalayaSummary => 'Ngay lập tức giúp 2 mèo dễ cứu hơn';

  @override
  String get nightHelperHimalayaEffect =>
      '2 mèo trên sân no ngay, sẵn sàng để bế';

  @override
  String get nightRelicEmbers => 'Than hồng';

  @override
  String get nightRelicEmbersInfo =>
      'Kéo dài lợi thế của map: đèn, cầu, lồng, vết, bè, tàu.';

  @override
  String get nightCombo2sAfterglowPerLevel => '+2s dư sáng mỗi cấp';

  @override
  String get nightCombo1sQuietAfterCarts => '+1s yên tĩnh sau xe mỗi cấp';

  @override
  String get nightComboExtendsLanternsBeforeSwitching =>
      'Kéo dài đèn trước khi chuyển sang dư sáng';

  @override
  String get nightComboKeepsBridgesOpenUntil =>
      'Giữ cầu đến khi qua hết, rồi mới dư sáng';

  @override
  String get nightRelicBellInfo =>
      'Lần đầu dùng mỗi điểm điều khiển: giúp 1 mèo gần đó.';

  @override
  String get nightCombo1CatHearsBell => '+1 mèo nhận chuông';

  @override
  String get nightCombo1CatHearsBellMax3 => '+1 mèo nhận chuông/cấp (tối đa 3)';

  @override
  String get nightCombo25BellRangePer => '+25% tầm chuông mỗi cấp';

  @override
  String get nightCombo50BellRange => '+50% tầm chuông';

  @override
  String get nightComboBothBridgesOpenedFor =>
      'Hai cầu mở lần đầu đều phát nhịp chuông';

  @override
  String get nightComboAutoReopenRingsBell =>
      'Lần tự mở lại phát thêm nhịp chuông';

  @override
  String get nightRelicMoonPouch => 'Túi trăng';

  @override
  String get nightRelicMoonPouchInfo =>
      'Mở đèn/cầu hoặc mồi ngăn lồng lần đầu: hồi trợ thủ 2s. Mây tới: hồi 3s (cách 10s).';

  @override
  String get nightComboLanternBridgeBeatsRecharge =>
      'Nhịp mở đèn/cầu hồi thêm 2s';

  @override
  String get nightComboEachBeatRecharges1s => 'Mỗi nhịp hồi thêm 1s mỗi cấp';

  @override
  String get nightComboExtraHelperRechargeOn =>
      'Thêm hồi trợ thủ mỗi lần cứu mèo';

  @override
  String get nightComboBridgeAutoReopenAlso =>
      'Lần cầu tự mở lại cũng phát nhịp hồi';

  @override
  String get nightRelicFeastCharm => 'Bùa liên hoàn';

  @override
  String get nightRelicFeastCharmInfo =>
      'Cứu trong sáng: mèo gần tiến 1 bước. Nối trong 8s: tác động 2 mèo.';

  @override
  String get nightCombo2sChainWindowPer => '+2s nối chuỗi mỗi cấp';

  @override
  String get nightCombo35SpreadRangePer => '+35% tầm lan mỗi cấp';

  @override
  String get nightComboChainsOf3Affects => 'Chuỗi từ 3: tác động thêm 1 mèo';

  @override
  String get nightComboChainRescuesTogetherTo =>
      'Cùng nối chuỗi cứu để kiếm Nguyệt quang';

  @override
  String get nightComboCharmDrivenMealsAlso =>
      'Nhịp ăn do Bùa cũng kéo dài chờ bế cho mèo gần';

  @override
  String get nightRelicPrism => 'Lăng kính';

  @override
  String get nightRelicPrismInfo =>
      'Giao trăng và đèn/lồng: giữ thanh chờ/bế hoặc chốt lồng. Cứu tại đó: +3 Nguyệt quang.';

  @override
  String get nightCombo2MoonlightPerRescue =>
      '+2 Nguyệt quang mỗi lần cứu ở giao sáng';

  @override
  String get nightCombo1MoonlightPerLevel =>
      '+1 Nguyệt quang mỗi cấp ở giao sáng';

  @override
  String get nightComboMoonSpotsCrossingLanterns =>
      'Đốm trăng giao đèn cũng kích hoạt Lăng kính';

  @override
  String get commonNotYet => 'chưa lưu';

  @override
  String get commonProgressLoadedFromYourAccount =>
      'Đã tải tiến độ từ tài khoản.';

  @override
  String get commonProgressSavedToYourAccount =>
      'Đã lưu tiến độ lên tài khoản.';

  @override
  String get commonProgressIsInSync => 'Tiến độ đã được đồng bộ.';

  @override
  String get commonComingSoonOnIphone => 'Sắp có trên iPhone';

  @override
  String get commonAccountComingLater =>
      'Tài khoản sẽ có trong bản cập nhật sau.';

  @override
  String get commonSigningIn => 'Đang đăng nhập…';

  @override
  String get commonSignInWithGoogle => 'Đăng nhập bằng Google';

  @override
  String get commonSyncing => 'Đang đồng bộ…';

  @override
  String commonAutoSaved(Object time) {
    return 'Tự động lưu · lần cuối $time';
  }

  @override
  String get commonSaveConflict =>
      'Máy này và tài khoản có tiến độ khác nhau. Giữ bản nào?';

  @override
  String get commonThisDevice => 'Máy này';

  @override
  String commonAccountWithTime(Object time) {
    return 'Tài khoản ($time)';
  }

  @override
  String get commonSignOut => 'Đăng xuất';

  @override
  String get commonChangeAvatar => 'Đổi avatar';

  @override
  String get commonProgress => 'TIẾN ĐỘ';

  @override
  String get commonNightShiftIsLocked => 'CA TRỰC ĐÊM ĐANG KHÓA';

  @override
  String get commonNightShiftUnlockHint =>
      'Hoàn thành chương 5 · Góc tối để mở.';

  @override
  String get commonLater => 'Để sau';

  @override
  String get commonGoToLevels => 'Đi đến chọn màn';

  @override
  String get commonFishing => 'CÂU CÁ';

  @override
  String get commonCatAdventure => 'MÈO PHIÊU LƯU';

  @override
  String get commonLeadHerd => 'DẪN ĐÀN';

  @override
  String get commonCatCamp => 'TRẠI MÈO';

  @override
  String get commonChapter5 => 'CHƯƠNG 5';

  @override
  String get commonChooseAvatar => 'CHỌN AVATAR';

  @override
  String get commonSettings => 'Cài đặt';

  @override
  String get commonSound => 'Âm thanh';

  @override
  String get commonAccount => 'Tài khoản';

  @override
  String get commonLanguage => 'Ngôn ngữ';

  @override
  String get commonSettingsTitle => 'CÀI ĐẶT';

  @override
  String get commonCloseSettings => 'Đóng cài đặt';

  @override
  String get commonMusic => 'Nhạc nền';

  @override
  String get commonEffects => 'Hiệu ứng';

  @override
  String get commonPlayMusic => 'Phát nhạc';

  @override
  String get commonVibration => 'Rung';

  @override
  String commonPercentLabel(Object title, Object percent) {
    return '$title $percent phần trăm';
  }

  @override
  String get commonChooseGameLanguage => 'Chọn ngôn ngữ hiển thị trong game.';

  @override
  String get commonLoading => 'Đang tải';

  @override
  String get commonYourName => 'TÊN CỦA BẠN';

  @override
  String get commonEnterName => 'Nhập tên';

  @override
  String get commonSave => 'Lưu';

  @override
  String get commonBack => 'Quay lại';

  @override
  String get commonMusicCredits =>
      'Nhạc: Purr Box — Purrple Cat · CC BY 4.0\nhttps://purrplecat.itch.io/cat-nap\nhttps://creativecommons.org/licenses/by/4.0/';

  @override
  String get fishInCave => ' · Trong hang';

  @override
  String nightWithinSeconds(Object seconds) {
    return 'trong ${seconds}s';
  }

  @override
  String get nightTrainCar => 'TOA ';

  @override
  String get commonCoins => 'Xu';

  @override
  String get commonMoonlight => 'Nguyệt quang';
}
