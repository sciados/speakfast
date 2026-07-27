import 'package:flutter/material.dart';

import '../data/vocab_data.dart';
import '../widgets/main_nav_bar.dart';
import '../widgets/settings_action.dart';
import 'vocab_words_screen.dart';

class VocabCategoryListScreen extends StatelessWidget {
  const VocabCategoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Holiday Vocabulary'), actions: const [SettingsAction()]),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: vocabCategories.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final category = vocabCategories[index];
          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Text(category.emoji, style: const TextStyle(fontSize: 28)),
              title: Text(category.title, style: theme.textTheme.titleMedium),
              subtitle: Text('${category.words.length} words'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => VocabWordsScreen(category: category)),
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: const MainNavBar(currentIndex: 1),
    );
  }
}
