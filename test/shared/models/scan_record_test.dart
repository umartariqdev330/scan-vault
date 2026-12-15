import 'package:flutter_test/flutter_test.dart';
import 'package:scanvault/shared/models/scan_record.dart';

void main() {
  group('ScanRecord', () {
    test('toMap produces correct map without id', () {
      final record = ScanRecord(
        content: 'https://flutter.dev',
        type: RecordType.scan,
        createdAt: DateTime(2026, 1, 15, 10, 30),
      );

      final map = record.toMap();
      expect(map.containsKey('id'), isFalse);
      expect(map['content'], 'https://flutter.dev');
      expect(map['type'], 'scan');
      expect(map['created_at'], '2026-01-15T10:30:00.000');
    });

    test('toMap includes id when present', () {
      final record = ScanRecord(
        id: 42,
        content: 'test',
        type: RecordType.generate,
        createdAt: DateTime(2026, 3, 1),
      );

      expect(record.toMap()['id'], 42);
    });

    test('fromMap roundtrips correctly', () {
      final original = ScanRecord(
        id: 1,
        content: 'test data',
        type: RecordType.scan,
        createdAt: DateTime(2026, 6, 15, 14, 0),
      );

      final restored = ScanRecord.fromMap(original.toMap());
      expect(restored.id, original.id);
      expect(restored.content, original.content);
      expect(restored.type, original.type);
      expect(restored.createdAt, original.createdAt);
    });

    test('copyWith overrides specified fields', () {
      final record = ScanRecord(
        id: 1,
        content: 'old',
        type: RecordType.scan,
        createdAt: DateTime(2026, 1, 1),
      );

      final updated = record.copyWith(content: 'new', id: 5);
      expect(updated.content, 'new');
      expect(updated.id, 5);
      expect(updated.type, RecordType.scan);
    });

    test('equality based on id, content, and type', () {
      final a = ScanRecord(
        id: 1,
        content: 'test',
        type: RecordType.scan,
        createdAt: DateTime(2026, 1, 1),
      );
      final b = ScanRecord(
        id: 1,
        content: 'test',
        type: RecordType.scan,
        createdAt: DateTime(2026, 6, 1),
      );
      expect(a, equals(b));
    });
  });

  group('RecordType', () {
    test('displayName returns human-readable labels', () {
      expect(RecordType.scan.displayName, 'Scanned');
      expect(RecordType.generate.displayName, 'Generated');
    });
  });
}
