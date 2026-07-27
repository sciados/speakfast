import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/missed_search.dart';

/// Tracks searches that found nothing, purely as a signal for what to
/// hand-curate next — deliberately NOT wired to any translation source.
/// Auto-adding arbitrary translated words would drift the app away from
/// "simple phrases a tourist actually needs" into a general dictionary.
class MissedSearchService extends ChangeNotifier {
  MissedSearchService._internal();

  static final MissedSearchService instance = MissedSearchService._internal();

  static const _prefsKey = 'missed_searches';

  /// Spanish today; other languages will pass their own code once added.
  static const currentTargetLanguage = 'es';

  List<MissedSearchEntry> _entries = [];
  bool _loaded = false;

  /// Most-searched-for misses first, then most recent.
  List<MissedSearchEntry> get entries {
    final sorted = [..._entries];
    sorted.sort((a, b) {
      final byCount = b.count.compareTo(a.count);
      if (byCount != 0) return byCount;
      return b.lastSearchedAt.compareTo(a.lastSearchedAt);
    });
    return sorted;
  }

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_prefsKey) ?? const [];
    _entries = raw
        .map((s) {
          try {
            return MissedSearchEntry.fromJson(jsonDecode(s) as Map<String, dynamic>);
          } catch (_) {
            return null;
          }
        })
        .whereType<MissedSearchEntry>()
        .toList();
    _loaded = true;
    notifyListeners();
  }

  Future<void> recordMiss(String query, {String targetLanguage = currentTargetLanguage}) async {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return;

    final index = _entries.indexWhere(
      (e) => e.query == normalized && e.targetLanguage == targetLanguage,
    );
    if (index >= 0) {
      _entries[index] = _entries[index].copyWith(
        count: _entries[index].count + 1,
        lastSearchedAt: DateTime.now(),
      );
    } else {
      _entries.add(
        MissedSearchEntry(
          query: normalized,
          targetLanguage: targetLanguage,
          count: 1,
          lastSearchedAt: DateTime.now(),
        ),
      );
    }
    notifyListeners();
    await _persist();
  }

  Future<void> dismiss(MissedSearchEntry entry) async {
    _entries.removeWhere(
      (e) => e.query == entry.query && e.targetLanguage == entry.targetLanguage,
    );
    notifyListeners();
    await _persist();
  }

  Future<void> clearAll() async {
    _entries = [];
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, _entries.map((e) => jsonEncode(e.toJson())).toList());
  }
}
