import 'package:flutter/material.dart';

enum QrPresetType {
  plainText('Plain Text', 'Enter any text', Icons.text_fields_rounded, ''),
  url('URL', 'https://example.com', Icons.link_rounded, 'https://'),
  wifi('Wi-Fi', 'WIFI:T:WPA;S:Name;P:Pass;;', Icons.wifi_rounded, 'WIFI:T:WPA;S:;P:;;'),
  phone('Phone', '+1 234 567 8900', Icons.phone_rounded, 'tel:'),
  email('Email', 'user@example.com', Icons.email_rounded, 'mailto:');

  const QrPresetType(this.label, this.hint, this.icon, this.template);

  final String label;
  final String hint;
  final IconData icon;
  final String template;
}

class QrTypeSelector extends StatelessWidget {
  final QrPresetType selected;
  final ValueChanged<QrPresetType> onSelected;

  const QrTypeSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: QrPresetType.values.map((type) {
          final isSelected = type == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Material(
              color: isSelected
                  ? colorScheme.primaryContainer
                  : colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                onTap: () => onSelected(type),
                borderRadius: BorderRadius.circular(14),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        type.icon,
                        size: 20,
                        color: isSelected
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        type.label,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: isSelected
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.onSurfaceVariant,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
