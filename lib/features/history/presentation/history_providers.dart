import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../shared/models/scan_record.dart';
import '../data/history_repository.dart';

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  return HistoryRepository(ref.watch(databaseProvider));
});

class HistoryState {
  final List<ScanRecord> records;
  final bool isLoading;
  final String? error;
  final String searchQuery;

  const HistoryState({
    this.records = const [],
    this.isLoading = false,
    this.error,
    this.searchQuery = '',
  });

  List<ScanRecord> get filteredRecords {
    if (searchQuery.isEmpty) return records;
    final query = searchQuery.toLowerCase();
    return records
        .where((r) => r.content.toLowerCase().contains(query))
        .toList();
  }

  HistoryState copyWith({
    List<ScanRecord>? records,
    bool? isLoading,
    String? error,
    String? searchQuery,
  }) {
    return HistoryState(
      records: records ?? this.records,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class HistoryNotifier extends Notifier<HistoryState> {
  @override
  HistoryState build() {
    // Defer async load until after build() returns and state is initialized
    Future.microtask(() => loadHistory());
    return const HistoryState(isLoading: true);
  }

  Future<void> loadHistory() async {
    state = state.copyWith(isLoading: true);
    try {
      final records = await ref.read(historyRepositoryProvider).getAll();
      state = state.copyWith(records: records, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<ScanRecord> addRecord(ScanRecord record) async {
    final saved = await ref.read(historyRepositoryProvider).add(record);
    state = state.copyWith(records: [saved, ...state.records]);
    return saved;
  }

  Future<void> deleteRecord(int id) async {
    await ref.read(historyRepositoryProvider).delete(id);
    state = state.copyWith(
      records: state.records.where((r) => r.id != id).toList(),
    );
  }

  Future<void> clearAll() async {
    await ref.read(historyRepositoryProvider).clearAll();
    state = state.copyWith(records: []);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }
}

final historyProvider =
    NotifierProvider<HistoryNotifier, HistoryState>(HistoryNotifier.new);
