import 'package:flutter/material.dart';

import '../services/missed_search_service.dart';

/// Review list for searches that found nothing — a signal for what to
/// hand-curate next, not an auto-add mechanism. See
/// [MissedSearchService] for why this stays manual.
class MissedSearchesScreen extends StatelessWidget {
  const MissedSearchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Missed Searches'),
        actions: [
          AnimatedBuilder(
            animation: MissedSearchService.instance,
            builder: (context, _) {
              if (MissedSearchService.instance.entries.isEmpty) return const SizedBox.shrink();
              return IconButton(
                icon: const Icon(Icons.clear_all),
                tooltip: 'Clear all',
                onPressed: () => MissedSearchService.instance.clearAll(),
              );
            },
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: MissedSearchService.instance,
        builder: (context, _) {
          final entries = MissedSearchService.instance.entries;
          if (entries.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  "Nothing here yet. Searches that don't find anything in Phrases or "
                  'Vocabulary get logged here — a signal for what to add next, not '
                  'something the app adds on its own.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: entries.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final entry = entries[index];
              return ListTile(
                title: Text(entry.query),
                subtitle: Text(
                  '${entry.count} ${entry.count == 1 ? 'search' : 'searches'} · '
                  'last ${_formatDate(entry.lastSearchedAt)} · ${entry.targetLanguage}',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: 'Dismiss',
                  onPressed: () => MissedSearchService.instance.dismiss(entry),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${date.day}/${date.month}/${date.year}';
  }
}
