import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The player's chosen avatar. Saved with the progress (so the cloud save
/// carries it); every `assets/images/avatars/avatar-N.webp` is selectable,
/// so new avatars only need a new file.
abstract final class PlayerAvatar {
  static const key = 'profile_avatar_v1';
  static const folder = 'assets/images/avatars/';
  static const fallback = '${folder}avatar-1.webp';

  static final selected = ValueNotifier<String>(fallback);
  static SharedPreferences? _preferences;

  static void load(SharedPreferences preferences) {
    _preferences = preferences;
    final name = preferences.getString(key);
    selected.value = name == null ? fallback : '$folder$name';
  }

  static Future<void> choose(String asset) async {
    selected.value = asset;
    await _preferences?.setString(key, asset.substring(folder.length));
  }

  /// All avatar files in the bundle, in number order.
  static Future<List<String>> all() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      int number(String a) =>
          int.tryParse(RegExp(r'(\d+)\.\w+$').firstMatch(a)?.group(1) ?? '') ??
          0;
      final list = manifest
          .listAssets()
          .where((a) => a.startsWith(folder) && a.endsWith('.webp'))
          .toList()
        ..sort((a, b) => number(a).compareTo(number(b)));
      return list.isEmpty ? [fallback] : list;
    } catch (e) {
      debugPrint('PlayerAvatar: $e');
      return [fallback];
    }
  }
}
