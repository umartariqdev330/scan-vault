import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scanvault/core/providers/app_providers.dart';
import 'package:scanvault/features/settings/presentation/settings_providers.dart';

void main() {
  group('SettingsNotifier', () {
    late ProviderContainer container;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      container = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
      );
    });

    tearDown(() => container.dispose());

    test('initial state has system theme', () {
      final state = container.read(settingsProvider);
      expect(state.themeMode, ThemeMode.system);
    });

    test('initial state has haptic feedback enabled', () {
      final state = container.read(settingsProvider);
      expect(state.hapticFeedback, isTrue);
    });

    test('initial state has auto-open links disabled', () {
      final state = container.read(settingsProvider);
      expect(state.autoOpenLinks, isFalse);
    });

    test('setThemeMode updates state', () async {
      final notifier = container.read(settingsProvider.notifier);
      await notifier.setThemeMode(ThemeMode.dark);

      final state = container.read(settingsProvider);
      expect(state.themeMode, ThemeMode.dark);
    });

    test('toggleHapticFeedback flips the value', () async {
      final notifier = container.read(settingsProvider.notifier);
      await notifier.toggleHapticFeedback();

      final state = container.read(settingsProvider);
      expect(state.hapticFeedback, isFalse);
    });

    test('toggleAutoOpenLinks flips the value', () async {
      final notifier = container.read(settingsProvider.notifier);
      await notifier.toggleAutoOpenLinks();

      final state = container.read(settingsProvider);
      expect(state.autoOpenLinks, isTrue);
    });

    test('themeModeProvider derives from settingsProvider', () async {
      final notifier = container.read(settingsProvider.notifier);
      await notifier.setThemeMode(ThemeMode.light);

      final mode = container.read(themeModeProvider);
      expect(mode, ThemeMode.light);
    });
  });

  group('SettingsState', () {
    test('copyWith preserves unset fields', () {
      const state = SettingsState(
        themeMode: ThemeMode.dark,
        hapticFeedback: false,
        autoOpenLinks: true,
      );
      final copied = state.copyWith(themeMode: ThemeMode.light);

      expect(copied.themeMode, ThemeMode.light);
      expect(copied.hapticFeedback, isFalse);
      expect(copied.autoOpenLinks, isTrue);
    });
  });
}
