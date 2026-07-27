import 'package:flutter/material.dart';

import '../models/phrase.dart';
import '../utils/phrase_search.dart';
import '../widgets/phrase_card.dart';

class CategoryScreen extends StatefulWidget {
  final PhraseCategory category;

  const CategoryScreen({super.key, required this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = normalizeForSearch(_query.trim());
    final phrases = query.isEmpty
        ? widget.category.phrases
        : widget.category.phrases.where((p) => phraseMatchesQuery(p, query)).toList();

    return Scaffold(
      appBar: AppBar(title: Text('${widget.category.emoji}  ${widget.category.title}')),
      body: Column(
        children: [
          if (widget.category.phrases.length > 4)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
              child: TextField(
                decoration: const InputDecoration(
                  isDense: true,
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search this category…',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
          Expanded(
            child: phrases.isEmpty
                ? const Center(child: Text('No matching phrases'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: phrases.length,
                    itemBuilder: (context, index) => PhraseCard(
                      phrase: phrases[index],
                      favoriteKey: '${widget.category.id}:${phrases[index].id}',
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
