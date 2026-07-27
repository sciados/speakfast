import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/vocab_word.dart';

/// Fetches vocabulary additions from a hosted JSON file so new words (added
/// once real search-miss data justifies them — see [MissedSearchService])
/// can reach the app without a Play Store release.
///
/// Deliberately NOT a live database: no server to run, no auth, no sync
/// conflicts. The bundled vocabCategories/phraseCategories stay the
/// guaranteed offline baseline; this only ever adds on top, cached locally,
/// and fails silently on any error so a flaky connection never surfaces as
/// a user-facing problem — it just means "nothing new this time".
class RemoteContentService extends ChangeNotifier {
  RemoteContentService._internal();

  static final RemoteContentService instance = RemoteContentService._internal();

  static const _prefsVersionKey = 'remote_vocab_version';
  static const _prefsDataKey = 'remote_vocab_data';
  static const _prefsLastSyncKey = 'remote_vocab_last_sync';

  /// Only Spanish has real content today. One file per language keeps
  /// downloads small and sync simple — a device only ever checks the file
  /// for its own target language, never fetches languages it doesn't use.
  static const String defaultLanguageCode = 'es';

  static String remoteUrlFor(String languageCode) =>
      'https://raw.githubusercontent.com/sciados/speakfast/main/content/vocab_updates_$languageCode.json';

  int _version = 0;
  Map<String, List<VocabWord>> _additionsByCategory = {};
  DateTime? _lastSyncedAt;
  bool _loaded = false;
  bool _syncing = false;

  int get version => _version;
  DateTime? get lastSyncedAt => _lastSyncedAt;
  bool get isSyncing => _syncing;
  Map<String, List<VocabWord>> get additionsByCategory => _additionsByCategory;

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    _version = prefs.getInt(_prefsVersionKey) ?? 0;
    final lastSync = prefs.getString(_prefsLastSyncKey);
    if (lastSync != null) _lastSyncedAt = DateTime.tryParse(lastSync);
    final raw = prefs.getString(_prefsDataKey);
    if (raw != null) {
      try {
        _additionsByCategory = _parseWords(jsonDecode(raw) as List);
      } catch (_) {
        // Corrupt cache — ignore, behaves as if nothing was cached yet.
      }
    }
    _loaded = true;
    notifyListeners();
  }

  /// Checks the hosted JSON for [languageCode] for a newer version and
  /// merges it in if found. Safe to call anytime (app start, manual "check
  /// now", etc.) — every failure mode (offline, timeout, bad JSON, server
  /// error) is swallowed so this can never break the app, only silently do
  /// nothing.
  Future<void> sync({String languageCode = defaultLanguageCode}) async {
    if (_syncing) return;
    _syncing = true;
    notifyListeners();
    try {
      final response = await http
          .get(Uri.parse(remoteUrlFor(languageCode)))
          .timeout(const Duration(seconds: 6));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        final remoteVersion = decoded['version'] as int? ?? 0;
        if (remoteVersion > _version) {
          final words = decoded['words'] as List? ?? const [];
          _version = remoteVersion;
          _additionsByCategory = _parseWords(words);

          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt(_prefsVersionKey, _version);
          await prefs.setString(_prefsDataKey, jsonEncode(words));
        }
        _lastSyncedAt = DateTime.now();
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_prefsLastSyncKey, _lastSyncedAt!.toIso8601String());
      }
    } catch (_) {
      // Offline, DNS failure, timeout, malformed response — all fine,
      // the app just keeps using whatever it already had cached/bundled.
    } finally {
      _syncing = false;
      notifyListeners();
    }
  }

  Map<String, List<VocabWord>> _parseWords(List raw) {
    final result = <String, List<VocabWord>>{};
    for (final item in raw) {
      if (item is! Map) continue;
      final categoryId = item['categoryId'] as String?;
      final english = item['english'] as String?;
      final spanish = item['spanish'] as String?;
      if (categoryId == null || english == null || spanish == null) continue;
      final word = VocabWord(
        english: english,
        spanish: spanish,
        emoji: item['emoji'] as String?,
        note: item['note'] as String?,
      );
      (result[categoryId] ??= []).add(word);
    }
    return result;
  }
}
