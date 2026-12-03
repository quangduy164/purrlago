import 'package:flutter/foundation.dart';

import 'fishing_world_directory.dart';

/// Room invite links: https://purrlago.com/?room=1234567 opens the web game
/// straight into that friend's room (after picking a cat).
class FishingInvite {
  static const site = 'https://purrlago.com';
  static String link(String code) => '$site/?room=$code';

  static String? _pending = kIsWeb ? _fromAddress() : null;
  static String? _fromAddress() {
    final code = Uri.base.queryParameters['room']?.trim();
    return code != null && FishingWorldDirectory.validCode(code) ? code : null;
  }

  static bool get pending => _pending != null;

  /// The invite's room code, handed out once per page load.
  static String? take() {
    final code = _pending;
    _pending = null;
    return code;
  }
}
