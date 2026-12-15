import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../database/database_helper.dart';

final databaseProvider = Provider<DatabaseHelper>((ref) {
  final db = DatabaseHelper();
  ref.onDispose(() => db.close());
  return db;
});

/// Overridden at app startup in main.dart with the actual instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Override sharedPreferencesProvider at startup');
});
