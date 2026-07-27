import 'package:flutter/material.dart';

import 'screens/category_list_screen.dart';

void main() {
  runApp(const SpeakFastApp());
}

class SpeakFastApp extends StatelessWidget {
  const SpeakFastApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpeakFast',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2A9D8F)),
        useMaterial3: true,
      ),
      home: const CategoryListScreen(),
    );
  }
}
