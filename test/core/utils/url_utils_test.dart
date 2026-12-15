import 'package:flutter_test/flutter_test.dart';
import 'package:scanvault/core/utils/url_utils.dart';

void main() {
  group('UrlUtils', () {
    group('isUrl', () {
      test('detects valid http URL', () {
        expect(UrlUtils.isUrl('http://example.com'), isTrue);
      });

      test('detects valid https URL', () {
        expect(UrlUtils.isUrl('https://example.com/path?q=1'), isTrue);
      });

      test('rejects plain text', () {
        expect(UrlUtils.isUrl('hello world'), isFalse);
      });

      test('rejects empty string', () {
        expect(UrlUtils.isUrl(''), isFalse);
      });

      test('trims whitespace', () {
        expect(UrlUtils.isUrl('  https://example.com  '), isTrue);
      });
    });

    group('isEmail', () {
      test('detects valid email', () {
        expect(UrlUtils.isEmail('user@example.com'), isTrue);
      });

      test('rejects URL', () {
        expect(UrlUtils.isEmail('https://example.com'), isFalse);
      });
    });

    group('isPhone', () {
      test('detects phone number with country code', () {
        expect(UrlUtils.isPhone('+1 234 567 8900'), isTrue);
      });

      test('rejects short numbers', () {
        expect(UrlUtils.isPhone('123'), isFalse);
      });
    });

    group('detectType', () {
      test('detects URL type', () {
        expect(UrlUtils.detectType('https://flutter.dev'), 'URL');
      });

      test('detects Email type', () {
        expect(UrlUtils.detectType('test@mail.com'), 'Email');
      });

      test('detects Phone type', () {
        expect(UrlUtils.detectType('+44 7911 123456'), 'Phone');
      });

      test('detects Wi-Fi type', () {
        expect(UrlUtils.detectType('WIFI:T:WPA;S:Net;P:pass;;'), 'Wi-Fi');
      });

      test('defaults to Text', () {
        expect(UrlUtils.detectType('hello world'), 'Text');
      });
    });
  });
}
