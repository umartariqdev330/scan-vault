import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scanvault/app/app.dart';
import 'package:scanvault/core/providers/app_providers.dart';
import 'package:scanvault/features/history/presentation/history_providers.dart';
import 'package:scanvault/shared/models/scan_record.dart';
import 'package:scanvault/features/history/data/history_repository.dart';
import 'package:scanvault/core/database/database_helper.dart';

/// Fake repository that avoids real database access in tests.
class FakeHistoryRepository extends HistoryRepository {
  FakeHistoryRepository() : super(DatabaseHelper());

  @override
  Future<List<ScanRecord>> getAll() async => [];

  @override
  Future<ScanRecord> add(ScanRecord record) async =>
      record.copyWith(id: 1);

  @override
  Future<void> delete(int id) async {}

  @override
  Future<void> clearAll() async {}
}

void main() {
  testWidgets('App renders with bottom navigation', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          historyRepositoryProvider
              .overrideWithValue(FakeHistoryRepository()),
        ],
        child: const QrCodeApp(),
      ),
    );

    // Pump a few frames to allow async initialization to settle
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Scan'), findsOneWidget);
    expect(find.text('Generate'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
