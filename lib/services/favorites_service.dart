import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persisted set of starred phrases/vocab words, identified by a composite
/// key of `"{categoryId}:{itemId}"` (built by callers — see
/// [PhraseCard]/[VocabWordCard] usage). A plain [ChangeNotifier] singleton,
/// same pattern as [SettingsService].
class FavoritesService extends ChangeNotifier {
  FavoritesService._internal();

  static final FavoritesService instance = FavoritesService._internal();

  static const _prefsKey = 'favorite_keys';

  Set<String> _keys = {};
  bool _loaded = false;

  Set<String> get keys => _keys;

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    _keys = (prefs.getStringList(_prefsKey) ?? const []).toSet();
    _loaded = true;
    notifyListeners();
  }

  bool isFavorite(String key) => _keys.contains(key);

  Future<void> toggleFavorite(String key) async {
    if (_keys.contains(key)) {
      _keys = {..._keys}..remove(key);
    } else {
      _keys = {..._keys, key};
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, _keys.toList());
  }
}
