import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'settings_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          const _SectionHeader(title: 'Appearance'),
          _SettingsCard(
            children: [
              ListTile(
                leading: Icon(Icons.palette_outlined, color: colorScheme.primary),
                title: const Text('Theme'),
                subtitle: Text(_themeModeLabel(settings.themeMode)),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _showThemeDialog(context, settings.themeMode, notifier),
              ),
            ],
          ),
          const _SectionHeader(title: 'Behavior'),
          _SettingsCard(
            children: [
              SwitchListTile(
                secondary: Icon(Icons.vibration_rounded, color: colorScheme.primary),
                title: const Text('Haptic Feedback'),
                subtitle: const Text('Vibrate on successful scan'),
                value: settings.hapticFeedback,
                onChanged: (_) => notifier.toggleHapticFeedback(),
              ),
              SwitchListTile(
                secondary: Icon(Icons.open_in_browser_rounded, color: colorScheme.primary),
                title: const Text('Auto-open Links'),
                subtitle: const Text('Automatically open URLs after scanning'),
                value: settings.autoOpenLinks,
                onChanged: (_) => notifier.toggleAutoOpenLinks(),
              ),
            ],
          ),
          const _SectionHeader(title: 'Data'),
          _SettingsCard(
            children: [
              ListTile(
                leading: Icon(Icons.file_download_outlined, color: colorScheme.outline),
                title: const Text('Export History'),
                subtitle: const Text('Coming soon'),
                enabled: false,
              ),
            ],
          ),
          const _SectionHeader(title: 'About'),
          _SettingsCard(
            children: [
              const ListTile(
                leading: Icon(Icons.info_outline_rounded),
                title: Text('ScanVault'),
                subtitle: Text('Version 1.0.0'),
              ),
              ListTile(
                leading: Icon(Icons.code_rounded, color: colorScheme.primary),
                title: const Text('Built with Flutter'),
                subtitle: const Text('Material 3 Design'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _themeModeLabel(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => 'System default',
      ThemeMode.light => 'Light',
      ThemeMode.dark => 'Dark',
    };
  }

  void _showThemeDialog(
    BuildContext context,
    ThemeMode current,
    SettingsNotifier notifier,
  ) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose Theme'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ThemeMode.values.map((mode) {
            final isSelected = mode == current;
            return ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              leading: Icon(
                isSelected ? Icons.radio_button_checked_rounded : Icons.radio_button_unchecked_rounded,
                color: isSelected ? theme.colorScheme.primary : theme.colorScheme.outline,
              ),
              title: Text(_themeModeLabel(mode)),
              onTap: () {
                notifier.setThemeMode(mode);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;

  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: children,
        ),
      ),
    );
  }
}
