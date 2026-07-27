import 'package:flutter/material.dart';

import '../data/phrase_data.dart';
import '../widgets/category_grid_tile.dart';
import '../widgets/favorites_action.dart';
import '../widgets/main_nav_bar.dart';
import '../widgets/responsive_category_grid.dart';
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
        actions: const [FavoritesAction(), SearchAction(), SettingsAction()],
      ),
      body: ResponsiveCategoryGrid(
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
