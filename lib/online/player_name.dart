import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_language.dart';

/// The name other players see (fishing rooms, chat). Saved with the
/// progress, so a Google account carries it to other devices (the Google
/// profile name is never used). Until the player picks one: "Mèo 1234".
abstract final class PlayerName {
  static const key = 'profile_name_v1',
      _tagKey = 'profile_name_tag_v1',
      askedKey = 'profile_name_asked_v1';
  static const maxLength = 20;

  /// Bumped whenever the shown name may have changed.
  static final revision = ValueNotifier<int>(0);
  static SharedPreferences? _preferences;

  static void load(SharedPreferences preferences) {
    _preferences = preferences;
    if (!preferences.containsKey(_tagKey)) {
      preferences.setInt(_tagKey, 1000 + Random().nextInt(9000));
    }
    revision.value++;
  }

  static String? get custom => _preferences?.getString(key);

  static String get current {
    final picked = custom;
    if (picked != null && picked.isNotEmpty) return picked;
    return l10n.commonDefaultCatName(_preferences?.getInt(_tagKey) ?? 1000);
  }

  /// Single line, no control characters, at most [maxLength] characters.
  static String clean(String input) => String.fromCharCodes(input
      .replaceAll(RegExp(r'[\x00-\x1f\x7f]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim()
      .runes
      .take(maxLength));

  /// Empty input goes back to the default name.
  static Future<void> set(String input) async {
    final name = clean(input);
    if (name.isEmpty) {
      await _preferences?.remove(key);
    } else {
      await _preferences?.setString(key, name);
    }
    await markAsked();
    revision.value++;
  }

  static bool get asked => _preferences?.getBool(askedKey) ?? false;
  static Future<void> markAsked() async =>
      _preferences?.setBool(askedKey, true);
}
