import 'dart:async';

import 'package:flutter/material.dart';

import 'screens/category_list_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/favorites_service.dart';
import 'services/missed_search_service.dart';
import 'services/remote_content_service.dart';
import 'services/settings_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SettingsService.instance.load();
  await FavoritesService.instance.load();
  await MissedSearchService.instance.load();
  await RemoteContentService.instance.load();
  runApp(const SpeakFastApp());
  // Fire-and-forget: never blocks startup, fails silently if offline. The
  // app is fully usable on cached/bundled content either way.
  unawaited(RemoteContentService.instance.sync());
}

class SpeakFastApp extends StatelessWidget {
  const SpeakFastApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: SettingsService.instance,
      builder: (context, _) {
        return MaterialApp(
          title: 'SpeakFast',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2A9D8F)),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF2A9D8F),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          themeMode: SettingsService.instance.themeMode,
          home: SettingsService.instance.hasCompletedOnboarding
              ? const CategoryListScreen()
              : const WelcomeScreen(),
        );
      },
    );
  }
}
