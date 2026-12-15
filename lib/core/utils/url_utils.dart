class UrlUtils {
  static final _urlRegex = RegExp(
    r'^https?://[^\s/$.?#].[^\s]*$',
    caseSensitive: false,
  );

  static bool isUrl(String text) => _urlRegex.hasMatch(text.trim());

  static bool isEmail(String text) {
    return RegExp(r'^[\w.\-]+@[\w.\-]+\.\w+$').hasMatch(text.trim());
  }

  static bool isPhone(String text) {
    return RegExp(r'^\+?[\d\s\-()]{7,}$').hasMatch(text.trim());
  }

  static String detectType(String text) {
    final trimmed = text.trim();
    if (isUrl(trimmed)) return 'URL';
    if (isEmail(trimmed)) return 'Email';
    if (isPhone(trimmed)) return 'Phone';
    if (trimmed.startsWith('WIFI:')) return 'Wi-Fi';
    return 'Text';
  }
}
