import 'package:flutter/material.dart';

import '../services/remote_content_service.dart';
import '../services/settings_service.dart';
import 'category_list_screen.dart';

/// Shown once, on first launch only (gated by
/// [SettingsService.hasCompletedOnboarding]). Triggers the first content
/// sync so a first-time install gets the latest curated Spanish vocabulary,
/// not just whatever was bundled at build time — but never blocks on it:
/// "Get Started" is enabled immediately, and if there's no signal the sync
/// just quietly does nothing, same as it would on any later launch.
///
/// No language picker here on purpose — only Spanish has real content
/// today, so offering a choice would be decorative, not functional.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    RemoteContentService.instance.addListener(_onSyncChanged);
    RemoteContentService.instance.sync();
  }

  @override
  void dispose() {
    RemoteContentService.instance.removeListener(_onSyncChanged);
    super.dispose();
  }

  void _onSyncChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _getStarted() async {
    await SettingsService.instance.setOnboardingComplete();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const CategoryListScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSyncing = RemoteContentService.instance.isSyncing;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text('🇪🇸', style: TextStyle(fontSize: 72)),
              const SizedBox(height: 24),
              Text(
                'Welcome to SpeakFast',
                style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'The Spanish phrases and words you\'ll actually need on holiday — '
                'at the airport, hotel, restaurant, shop and more.',
                style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: _getStarted,
                style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14)),
                child: const Text('Get Started'),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 20,
                child: isSyncing
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: theme.colorScheme.outline,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Getting the latest vocabulary…',
                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
