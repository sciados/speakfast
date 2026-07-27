import 'package:flutter_tts/flutter_tts.dart';

import 'settings_service.dart';

/// Thin wrapper around [FlutterTts] configured for clear Spanish playback.
/// Re-applies the current speech rate and accent from [SettingsService] on
/// every call, so a user changing settings takes effect immediately.
class TtsService {
  TtsService._internal();

  static final TtsService instance = TtsService._internal();

  final FlutterTts _tts = FlutterTts();

  Future<void> speakSpanish(String text) async {
    final settings = SettingsService.instance;
    await _tts.setLanguage(settings.accent.ttsLocale);
    await _tts.setSpeechRate(settings.speechRate);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    await _tts.stop();
    await _tts.speak(text);
  }

  Future<void> stop() => _tts.stop();
}
