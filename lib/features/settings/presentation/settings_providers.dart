import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../data/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(sharedPreferencesProvider));
});

class SettingsState {
  final ThemeMode themeMode;
  final bool hapticFeedback;
  final bool autoOpenLinks;

  const SettingsState({
    this.themeMode = ThemeMode.system,
    this.hapticFeedback = true,
    this.autoOpenLinks = false,
  });

  SettingsState copyWith({
    ThemeMode? themeMode,
    bool? hapticFeedback,
    bool? autoOpenLinks,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      hapticFeedback: hapticFeedback ?? this.hapticFeedback,
      autoOpenLinks: autoOpenLinks ?? this.autoOpenLinks,
    );
  }
}

class SettingsNotifier extends Notifier<SettingsState> {
  @override
  SettingsState build() {
    final repo = ref.watch(settingsRepositoryProvider);
    return SettingsState(
      themeMode: repo.themeMode,
      hapticFeedback: repo.hapticFeedback,
      autoOpenLinks: repo.autoOpenLinks,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await ref.read(settingsRepositoryProvider).setThemeMode(mode);
    state = state.copyWith(themeMode: mode);
  }

  Future<void> toggleHapticFeedback() async {
    final newValue = !state.hapticFeedback;
    await ref.read(settingsRepositoryProvider).setHapticFeedback(newValue);
    state = state.copyWith(hapticFeedback: newValue);
  }

  Future<void> toggleAutoOpenLinks() async {
    final newValue = !state.autoOpenLinks;
    await ref.read(settingsRepositoryProvider).setAutoOpenLinks(newValue);
    state = state.copyWith(autoOpenLinks: newValue);
  }
}

final settingsProvider =
    NotifierProvider<SettingsNotifier, SettingsState>(SettingsNotifier.new);

final themeModeProvider = Provider<ThemeMode>((ref) {
  return ref.watch(settingsProvider).themeMode;
});
