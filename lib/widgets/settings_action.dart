import 'package:flutter/material.dart';

import '../screens/settings_screen.dart';

/// Gear icon for AppBar actions, opening [SettingsScreen]. Shared by both
/// top-level tabs so Settings has one consistent entry point.
class SettingsAction extends StatelessWidget {
  const SettingsAction({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.settings_outlined),
      tooltip: 'Settings',
      onPressed: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
      },
    );
  }
}
