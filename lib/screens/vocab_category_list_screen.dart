import 'package:flutter/material.dart';

import '../services/remote_content_service.dart';
import '../utils/effective_vocab.dart';
import '../widgets/category_grid_tile.dart';
import '../widgets/favorites_action.dart';
import '../widgets/main_nav_bar.dart';
import '../widgets/responsive_category_grid.dart';
import '../widgets/search_action.dart';
import '../widgets/settings_action.dart';
import 'vocab_words_screen.dart';

class VocabCategoryListScreen extends StatelessWidget {
  const VocabCategoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Holiday Vocabulary'),
        actions: const [FavoritesAction(), SearchAction(), SettingsAction()],
      ),
      body: AnimatedBuilder(
        animation: RemoteContentService.instance,
        builder: (context, _) {
          final categories = effectiveVocabCategories();
          return ResponsiveCategoryGrid(
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return CategoryGridTile(
                emoji: category.emoji,
                title: category.title,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => VocabWordsScreen(category: category)),
                  );
                },
              );
            },
          );
        },
      ),
      bottomNavigationBar: const MainNavBar(currentIndex: 1),
    );
  }
}
