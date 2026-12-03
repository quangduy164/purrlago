import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Anonymous usage counts (which modes are played, for how long). Runs only
/// where Firebase started (Android, Web); never blocks or breaks play.
abstract final class GameAnalytics {
  static Future<void> modeStart(String mode) =>
      _log('mode_start', {'mode': mode});

  static Future<void> modeEnd(String mode, Duration played) =>
      _log('mode_end', {'mode': mode, 'seconds': played.inSeconds});

  static Future<void> _log(String name, Map<String, Object> parameters) async {
    if (Firebase.apps.isEmpty) return;
    try {
      await FirebaseAnalytics.instance
          .logEvent(name: name, parameters: parameters);
    } catch (e) {
      debugPrint('GameAnalytics: $e');
    }
  }
}
