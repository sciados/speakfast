import 'package:flutter/material.dart';

import '../models/phrase.dart';
import '../widgets/phrase_card.dart';

class CategoryScreen extends StatelessWidget {
  final PhraseCategory category;

  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${category.emoji}  ${category.title}')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: category.phrases.length,
        itemBuilder: (context, index) => PhraseCard(phrase: category.phrases[index]),
      ),
    );
  }
}
