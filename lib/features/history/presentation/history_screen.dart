import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/models/scan_record.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import 'history_detail_screen.dart';
import 'history_providers.dart';
import 'widgets/history_list_tile.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  final _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final historyState = ref.watch(historyProvider);
    final notifier = ref.read(historyProvider.notifier);

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Search history...',
                  border: InputBorder.none,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                ),
                onChanged: notifier.setSearchQuery,
              )
            : const Text('History'),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close_rounded : Icons.search_rounded),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                  notifier.setSearchQuery('');
                }
              });
            },
          ),
          if (historyState.records.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_rounded),
              tooltip: 'Clear all',
              onPressed: () => _confirmClearAll(context, notifier),
            ),
        ],
      ),
      body: _buildBody(historyState, notifier, theme),
    );
  }

  Widget _buildBody(HistoryState state, HistoryNotifier notifier, ThemeData theme) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null) {
      return EmptyStateWidget(
        icon: Icons.error_outline_rounded,
        title: 'Failed to load history',
        subtitle: state.error,
        action: FilledButton.icon(
          onPressed: notifier.loadHistory,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Retry'),
        ),
      );
    }

    final records = state.filteredRecords;

    if (state.records.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.history_rounded,
        title: 'No history yet',
        subtitle: 'Scanned and generated QR codes will appear here',
      );
    }

    if (records.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.search_off_rounded,
        title: 'No results found',
        subtitle: 'Try a different search term',
      );
    }

    return RefreshIndicator(
      onRefresh: notifier.loadHistory,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: records.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final record = records[index];
          return HistoryListTile(
            record: record,
            onTap: () => _openDetail(record),
            onDelete: () {
              if (record.id != null) {
                notifier.deleteRecord(record.id!);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Record deleted')),
                );
              }
            },
          );
        },
      ),
    );
  }

  void _openDetail(ScanRecord record) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HistoryDetailScreen(record: record),
      ),
    );
  }

  void _confirmClearAll(BuildContext context, HistoryNotifier notifier) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear All History'),
        content: const Text(
          'This will permanently delete all scan and generation history. '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              notifier.clearAll();
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('History cleared')),
              );
            },
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }
}
