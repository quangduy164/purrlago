import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:shared_preferences/shared_preferences.dart';

import 'gen/app_localizations.dart';
import 'web_language_stub.dart'
    if (dart.library.js_interop) 'web_language.dart';

export 'gen/app_localizations.dart' show AppLocalizations;

/// Game language. Vietnamese is the default.
enum AppLanguage {
  vi('Tiếng Việt'),
  en('English');

  const AppLanguage(this.label);
  final String label;

  static const key = 'app_language_v1';
  static final current = ValueNotifier<AppLanguage>(AppLanguage.vi);
  static SharedPreferences? _preferences;

  static void load(SharedPreferences preferences) {
    _preferences = preferences;
    current.value = preferences.getString(key) == 'en' ? en : vi;
    syncWebLanguage(current.value.name);
  }

  Locale get locale => Locale(name);

  static Future<void> choose(AppLanguage language) async {
    if (current.value == language) return;
    current.value = language;
    syncWebLanguage(language.name);
    await _preferences?.setString(key, language.name);
  }
}

final _strings = <AppLanguage, AppLocalizations>{};

/// Generated strings (lib/l10n/arb) in the chosen language. Works anywhere,
/// also in Flame painters and data getters that have no BuildContext; the app
/// rebuilds from the root when the language changes.
AppLocalizations get l10n => _strings[AppLanguage.current.value] ??=
    lookupAppLocalizations(AppLanguage.current.value.locale);
