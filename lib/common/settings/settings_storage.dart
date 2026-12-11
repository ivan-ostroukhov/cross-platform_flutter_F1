import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  SettingsStorage(this._prefs);

  final SharedPreferencesWithCache _prefs;

  static const String _themeModeKey = 'theme_mode';
  static const String _localeKey = 'locale';

  static const Set<String> keys = {_themeModeKey, _localeKey};

  static Future<SettingsStorage> create() async {
    final prefs = await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(allowList: keys),
    );
    return SettingsStorage(prefs);
  }

  ThemeMode get themeMode => switch (_prefs.getString(_themeModeKey)) {
    'light' => ThemeMode.light,
    'system' => ThemeMode.system,
    _ => ThemeMode.dark,
  };

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(_themeModeKey, mode.name);

  Locale get locale {
    final code = _prefs.getString(_localeKey);
    if (code == null || code.isEmpty) return const Locale('ru');
    return Locale(code);
  }

  Future<void> setLocale(Locale locale) =>
      _prefs.setString(_localeKey, locale.languageCode);
}
