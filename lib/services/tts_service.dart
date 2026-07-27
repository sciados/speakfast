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
}
