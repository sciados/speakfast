import 'package:flutter/material.dart';

import '../services/settings_service.dart';
import '../services/tts_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final SettingsService _settings = SettingsService.instance;

  @override
  void initState() {
    super.initState();
    _settings.addListener(_onSettingsChanged);
  }

  @override
  void dispose() {
    _settings.removeListener(_onSettingsChanged);
    super.dispose();
  }

  void _onSettingsChanged() => setState(() {});

  String _speechRateLabel(double rate) {
    if (rate <= 0.3) return 'Slow';
    if (rate <= 0.45) return 'Normal';
    if (rate <= 0.55) return 'Fast';
    return 'Very fast';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Playback', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('Speech rate — ${_speechRateLabel(_settings.speechRate)}', style: theme.textTheme.bodyMedium),
          Slider(
            value: _settings.speechRate,
            min: 0.2,
            max: 0.7,
            divisions: 5,
            label: _speechRateLabel(_settings.speechRate),
            onChanged: (value) => _settings.setSpeechRate(value),
          ),
          const SizedBox(height: 12),
          Text('Accent', style: theme.textTheme.bodyMedium),
          const SizedBox(height: 6),
          SegmentedButton<SpanishAccent>(
            segments: const [
              ButtonSegment(value: SpanishAccent.spain, label: Text('Spain')),
              ButtonSegment(value: SpanishAccent.latinAmerica, label: Text('Latin America')),
            ],
            selected: {_settings.accent},
            onSelectionChanged: (selection) => _settings.setAccent(selection.first),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              'This only changes the pronunciation accent — the phrases and vocabulary themselves are written in Spain Spanish either way.',
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline),
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton.tonalIcon(
              onPressed: () => TtsService.instance.speakSpanish('Hola, ¿cómo está usted?'),
              icon: const Icon(Icons.volume_up_rounded),
              label: const Text('Test voice'),
            ),
          ),
          _VoiceAvailabilityNotice(accent: _settings.accent),
          const Divider(height: 40),
          Text('Appearance', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(
                value: ThemeMode.system,
                label: Text('System'),
                icon: Icon(Icons.brightness_auto_outlined),
              ),
              ButtonSegment(value: ThemeMode.light, label: Text('Light'), icon: Icon(Icons.light_mode_outlined)),
              ButtonSegment(value: ThemeMode.dark, label: Text('Dark'), icon: Icon(Icons.dark_mode_outlined)),
            ],
            selected: {_settings.themeMode},
            onSelectionChanged: (selection) => _settings.setThemeMode(selection.first),
          ),
          const Divider(height: 40),
          Text('About', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            'SpeakFast is a holiday Spanish phrasebook, with a curated vocabulary drawn from the '
            '1,000 most common English words, selected for everyday travel use.',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

/// Warns when the device's TTS engine doesn't have voice data installed for
/// the selected accent — the usual cause of Spanish being read aloud in a
/// fallback (often English) voice instead of failing loudly.
class _VoiceAvailabilityNotice extends StatelessWidget {
  final SpanishAccent accent;

  const _VoiceAvailabilityNotice({required this.accent});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FutureBuilder<bool>(
      key: ValueKey(accent),
      future: TtsService.instance.isAccentVoiceAvailable(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data == true) return const SizedBox.shrink();

        return Container(
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.colorScheme.errorContainer,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded, color: theme.colorScheme.onErrorContainer),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'No ${accent.label} Spanish voice is installed on this device — audio may '
                      'fall back to a different voice mispronouncing Spanish.',
                      style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onErrorContainer),
                    ),
                  ),
                ],
              ),
              if (TtsService.instance.canOpenSystemTtsSettings) ...[
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => TtsService.instance.openSystemTtsSettings(),
                  icon: const Icon(Icons.settings_voice_outlined),
                  label: const Text('Open voice settings'),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
