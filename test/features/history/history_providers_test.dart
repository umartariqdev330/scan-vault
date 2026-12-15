import 'package:flutter_test/flutter_test.dart';
import 'package:scanvault/features/history/presentation/history_providers.dart';
import 'package:scanvault/shared/models/scan_record.dart';

void main() {
  group('HistoryState', () {
    test('filteredRecords returns all when searchQuery is empty', () {
      final state = HistoryState(
        records: [
          ScanRecord(
            id: 1,
            content: 'https://flutter.dev',
            type: RecordType.scan,
            createdAt: DateTime.now(),
          ),
          ScanRecord(
            id: 2,
            content: 'hello',
            type: RecordType.generate,
            createdAt: DateTime.now(),
          ),
        ],
      );

      expect(state.filteredRecords.length, 2);
    });

    test('filteredRecords filters by content case-insensitively', () {
      final state = HistoryState(
        searchQuery: 'flutter',
        records: [
          ScanRecord(
            id: 1,
            content: 'https://FLUTTER.dev',
            type: RecordType.scan,
            createdAt: DateTime.now(),
          ),
          ScanRecord(
            id: 2,
            content: 'hello world',
            type: RecordType.generate,
            createdAt: DateTime.now(),
          ),
        ],
      );

      expect(state.filteredRecords.length, 1);
      expect(state.filteredRecords.first.content, 'https://FLUTTER.dev');
    });

    test('copyWith preserves unchanged fields', () {
      const state = HistoryState(isLoading: true, searchQuery: 'test');
      final updated = state.copyWith(isLoading: false);

      expect(updated.isLoading, isFalse);
      expect(updated.searchQuery, 'test');
    });
  });
}
