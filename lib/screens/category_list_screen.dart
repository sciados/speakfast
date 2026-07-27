import 'package:flutter/material.dart';

import '../data/phrase_data.dart';
import '../widgets/category_grid_tile.dart';
import '../widgets/main_nav_bar.dart';
import '../widgets/search_action.dart';
import '../widgets/settings_action.dart';
import 'category_screen.dart';

class CategoryListScreen extends StatelessWidget {
  const CategoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SpeakFast — Spanish for Travel'),
        actions: const [SearchAction(), SettingsAction()],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.85,
        ),
        itemCount: phraseCategories.length,
        itemBuilder: (context, index) {
          final category = phraseCategories[index];
          return CategoryGridTile(
            emoji: category.emoji,
            title: category.title,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => CategoryScreen(category: category)),
              );
            },
          );
        },
      ),
      bottomNavigationBar: const MainNavBar(currentIndex: 0),
    );
  }
}
