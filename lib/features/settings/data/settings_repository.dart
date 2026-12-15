import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepository {
  final SharedPreferences _prefs;

  SettingsRepository(this._prefs);

  static const _themeModeKey = 'theme_mode';
  static const _hapticFeedbackKey = 'haptic_feedback';
  static const _autoOpenLinksKey = 'auto_open_links';

  ThemeMode get themeMode {
    final value = _prefs.getString(_themeModeKey);
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(_themeModeKey, mode.name);
  }

  bool get hapticFeedback => _prefs.getBool(_hapticFeedbackKey) ?? true;

  Future<void> setHapticFeedback(bool value) async {
    await _prefs.setBool(_hapticFeedbackKey, value);
  }

  bool get autoOpenLinks => _prefs.getBool(_autoOpenLinksKey) ?? false;

  Future<void> setAutoOpenLinks(bool value) async {
    await _prefs.setBool(_autoOpenLinksKey, value);
  }
}
