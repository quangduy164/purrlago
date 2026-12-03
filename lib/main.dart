import 'dart:async';

import 'fishing/player_identity.dart';
import 'online/cloud_save.dart';
import 'online/firebase_session.dart';
import 'online/game_account.dart';
import 'online/player_name.dart';
import 'l10n/app_language.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'audio/game_audio.dart';

import 'ui/design.dart';
import 'ui/screens/home_screen.dart';
import 'collection/fish_collection.dart';
import 'camp/camp_state.dart';
import 'camp/player_avatar.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  unawaited(PlayerIdentity.load(preferences).saved);
  FishCollection.instance = FishCollection(preferences);
  CampState.instance = CampState(preferences);
  PlayerAvatar.load(preferences);
  PlayerName.load(preferences);
  AppLanguage.load(preferences);
  GameAudio.instance.initialize(preferences);
  // Khóa màn hình ngang và ẩn thanh hệ thống trước khung hình đầu tiên, để
  // trang chủ không bị dàn lại khi cửa sổ đổi kích thước.
  if (!kIsWeb) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    // Ẩn status bar & navigation bar
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  // A new root key on language change rebuilds every screen in the new language.
  runApp(ValueListenableBuilder<AppLanguage>(
      valueListenable: AppLanguage.current,
      builder: (context, language, _) => MaterialApp(
            key: ValueKey(language),
            title: 'Purrlago',
            debugShowCheckedModeBanner: false,
            theme: DS.theme,
            locale: language.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            navigatorObservers: [homeRouteObserver],
            // Every route, dialog and game canvas is laid out in design units and
            // scaled to the real screen; see lib/ui/responsive.dart.
            builder: (context, child) {
              final scaled = UiScaleBox(child: child!);
              if (!kIsWeb) return scaled;
              return Listener(
                onPointerDown: (_) => GameAudio.instance.onUserGesture(),
                child: Focus(
                  canRequestFocus: false,
                  onKeyEvent: (_, event) {
                    if (event is KeyDownEvent) {
                      GameAudio.instance.onUserGesture();
                    }
                    return KeyEventResult.ignored;
                  },
                  child: scaled,
                ),
              );
            },
            home: const HomeScreen(),
          )));
  // Guest sign-in runs in the background; Home never waits for the network.
  // Signed-in Google players: pull/push the cloud progress once online.
  CloudSave.instance.start();
  unawaited(FirebaseSession.instance.connect().then((_) async {
    if (GameAccount.instance.signedIn) await CloudSave.instance.sync();
  }));
}
