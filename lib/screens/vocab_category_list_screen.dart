import 'package:flutter/material.dart';

import '../data/vocab_data.dart';
import '../widgets/category_grid_tile.dart';
import '../widgets/main_nav_bar.dart';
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
        itemCount: vocabCategories.length,
        itemBuilder: (context, index) {
          final category = vocabCategories[index];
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
      ),
      bottomNavigationBar: const MainNavBar(currentIndex: 1),
    );
  }
}
