import 'package:android_intent_plus/android_intent.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter_tts/flutter_tts.dart';

import 'settings_service.dart';

/// Thin wrapper around [FlutterTts] configured for clear Spanish playback.
/// Re-applies the current speech rate and accent from [SettingsService] on
/// every call, so a user changing settings takes effect immediately.
class TtsService {
  TtsService._internal();

  static final TtsService instance = TtsService._internal();

  final FlutterTts _tts = FlutterTts();

  /// Beginner-practice pace, used regardless of the user's general speed
  /// setting so step-by-step practice is always slow enough to follow.
  static const double practiceRate = 0.3;

  /// Speaks [text] in Spanish. Pass [rateOverride] to force a specific
  /// speed (e.g. [practiceRate]) instead of the user's general setting.
  Future<void> speakSpanish(String text, {double? rateOverride}) async {
    final settings = SettingsService.instance;
    await _tts.setLanguage(settings.accent.ttsLocale);
    await _tts.setSpeechRate(rateOverride ?? settings.speechRate);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    await _tts.stop();
    await _tts.speak(text);
  }

  Future<void> stop() => _tts.stop();

  /// Whether the device's TTS engine actually has voice data installed for
  /// the currently selected [SpanishAccent]. If this is false, the engine
  /// will silently fall back to a different (often English) voice instead
  /// of failing loudly — which is exactly the "male, English-accented
  /// Spanish" symptom this exists to catch. Fails open (returns true) on
  /// any platform-channel error, since that only happens outside a real
  /// device (e.g. widget tests) and a false warning would be worse than none.
  Future<bool> isAccentVoiceAvailable() async {
    try {
      final locale = SettingsService.instance.accent.ttsLocale;
      final result = await _tts.isLanguageAvailable(locale);
      return result == true;
    } catch (_) {
      return true;
    }
  }

  /// Whether [openSystemTtsSettings] can do anything on this platform.
  bool get canOpenSystemTtsSettings => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Deep-links into Android's system Text-to-Speech settings, where the
  /// user can install the missing voice pack in a couple of taps instead
  /// of hunting through Settings menus. No-op off Android.
  Future<void> openSystemTtsSettings() async {
    if (!canOpenSystemTtsSettings) return;
    const intent = AndroidIntent(action: 'android.settings.TTS_SETTINGS');
    await intent.launch();
  }
}
