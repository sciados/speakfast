import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum SpanishAccent { spain, latinAmerica }

extension SpanishAccentInfo on SpanishAccent {
  String get ttsLocale => this == SpanishAccent.spain ? 'es-ES' : 'es-MX';

  String get label => this == SpanishAccent.spain ? 'Spain' : 'Latin America';
}

/// Persisted user preferences: TTS speech rate, Spanish accent, and theme
/// mode. A plain [ChangeNotifier] singleton (no external state-management
/// package) so widgets can listen with a simple addListener/setState.
class SettingsService extends ChangeNotifier {
  SettingsService._internal();

  static final SettingsService instance = SettingsService._internal();

  static const _speechRateKey = 'speech_rate';
  static const _accentKey = 'spanish_accent';
  static const _themeModeKey = 'theme_mode';
  static const _onboardingCompleteKey = 'onboarding_complete';

  static const double defaultSpeechRate = 0.42;

  double _speechRate = defaultSpeechRate;
  SpanishAccent _accent = SpanishAccent.spain;
  ThemeMode _themeMode = ThemeMode.system;
  bool _hasCompletedOnboarding = false;
  bool _loaded = false;

  double get speechRate => _speechRate;
  SpanishAccent get accent => _accent;
  ThemeMode get themeMode => _themeMode;
  bool get hasCompletedOnboarding => _hasCompletedOnboarding;

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    _speechRate = prefs.getDouble(_speechRateKey) ?? defaultSpeechRate;
    final accentIndex = prefs.getInt(_accentKey);
    _accent = (accentIndex != null && accentIndex < SpanishAccent.values.length)
        ? SpanishAccent.values[accentIndex]
        : SpanishAccent.spain;
    final themeIndex = prefs.getInt(_themeModeKey);
    _themeMode = (themeIndex != null && themeIndex < ThemeMode.values.length)
        ? ThemeMode.values[themeIndex]
        : ThemeMode.system;
    _hasCompletedOnboarding = prefs.getBool(_onboardingCompleteKey) ?? false;
    _loaded = true;
    notifyListeners();
  }

  Future<void> setOnboardingComplete() async {
    _hasCompletedOnboarding = true;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingCompleteKey, true);
  }

  Future<void> setSpeechRate(double rate) async {
    _speechRate = rate;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_speechRateKey, rate);
  }

  Future<void> setAccent(SpanishAccent accent) async {
    _accent = accent;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_accentKey, accent.index);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeModeKey, mode.index);
  }
}
