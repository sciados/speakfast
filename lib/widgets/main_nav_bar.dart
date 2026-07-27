import 'package:flutter/material.dart';

import '../screens/category_list_screen.dart';
import '../screens/vocab_category_list_screen.dart';

/// Bottom navigation shared by the two top-level sections of the app.
/// Switches between the Phrases and Vocabulary tabs via pushReplacement,
/// so each keeps its own AppBar/Scaffold as a normal top-level page.
class MainNavBar extends StatelessWidget {
  final int currentIndex;

  const MainNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: (index) {
        if (index == currentIndex) return;
        final route = index == 0
            ? MaterialPageRoute(builder: (_) => const CategoryListScreen())
            : MaterialPageRoute(builder: (_) => const VocabCategoryListScreen());
        Navigator.of(context).pushReplacement(route);
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.chat_bubble_outline),
          selectedIcon: Icon(Icons.chat_bubble),
          label: 'Phrases',
        ),
        NavigationDestination(
          icon: Icon(Icons.menu_book_outlined),
          selectedIcon: Icon(Icons.menu_book),
          label: 'Vocabulary',
        ),
      ],
    );
  }
}
