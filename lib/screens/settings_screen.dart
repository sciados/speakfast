import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_volume_controller/flutter_volume_controller.dart';

import '../services/missed_search_service.dart';
import '../services/remote_content_service.dart';
import '../services/settings_service.dart';
import '../services/tts_service.dart';
import 'missed_searches_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final SettingsService _settings = SettingsService.instance;

  /// The device's actual system media volume (0.0-1.0) — separate from
  /// TtsService's own volume, which is already fixed at its maximum.
  double? _deviceVolume;
  StreamSubscription<double>? _volumeSubscription;

  @override
  void initState() {
    super.initState();
    _settings.addListener(_onSettingsChanged);
    // emitOnStart (default true) also gives us the initial reading, and
    // this keeps the slider in sync if the user presses physical buttons.
    _volumeSubscription = FlutterVolumeController.addListener((volume) {
      if (mounted) setState(() => _deviceVolume = volume);
    });
  }

  @override
  void dispose() {
    _settings.removeListener(_onSettingsChanged);
    _volumeSubscription?.cancel();
    super.dispose();
  }

  void _onSettingsChanged() => setState(() {});

  String _speechRateLabel(double rate) {
    if (rate <= 0.3) return 'Slow';
    if (rate <= 0.45) return 'Normal';
    if (rate <= 0.55) return 'Fast';
    return 'Very fast';
  }

  String _formatRelative(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${date.day}/${date.month}/${date.year}';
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
          Row(
            children: [
              Icon(Icons.volume_up_rounded, size: 18, color: theme.colorScheme.outline),
              const SizedBox(width: 6),
              Text('Device volume', style: theme.textTheme.bodyMedium),
              const Spacer(),
              Text(
                _deviceVolume == null ? '…' : '${(_deviceVolume! * 100).round()}%',
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline),
              ),
            ],
          ),
          Slider(
            value: _deviceVolume ?? 0,
            min: 0.0,
            max: 1.0,
            onChanged: _deviceVolume == null
                ? null
                : (value) {
                    setState(() => _deviceVolume = value);
                    FlutterVolumeController.setVolume(value);
                  },
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              'This is your device\'s actual volume — the playback speed setting below is separate.',
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline),
            ),
          ),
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
          Text('Content', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          AnimatedBuilder(
            animation: RemoteContentService.instance,
            builder: (context, _) {
              final service = RemoteContentService.instance;
              final lastSynced = service.lastSyncedAt;
              final subtitle = service.isSyncing
                  ? 'Checking for new words…'
                  : lastSynced == null
                  ? 'Not checked yet'
                  : 'Vocabulary v${service.version} · checked ${_formatRelative(lastSynced)}';
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.cloud_sync_outlined),
                title: const Text('Vocabulary updates'),
                subtitle: Text(subtitle),
                trailing: service.isSyncing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : IconButton(
                        icon: const Icon(Icons.refresh),
                        tooltip: 'Check for updates now',
                        onPressed: () => RemoteContentService.instance.sync(),
                      ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              'New words are added by hand after real searches show what\'s missing — '
              'this only ever adds to the built-in vocabulary, and everything still works '
              'fully offline either way.',
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline),
            ),
          ),
          AnimatedBuilder(
            animation: MissedSearchService.instance,
            builder: (context, _) {
              final count = MissedSearchService.instance.entries.length;
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.playlist_add_check_circle_outlined),
                title: const Text('Missed searches'),
                subtitle: Text(
                  count == 0
                      ? "Words you've searched for that aren't in the app yet"
                      : '$count word${count == 1 ? '' : 's'} not found yet',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const MissedSearchesScreen()),
                  );
                },
              );
            },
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
