import 'package:flutter/material.dart';

import '../models/vocab_word.dart';
import '../utils/phrase_search.dart';
import '../widgets/vocab_word_card.dart';

class VocabWordsScreen extends StatefulWidget {
  final VocabCategory category;

  const VocabWordsScreen({super.key, required this.category});

  @override
  State<VocabWordsScreen> createState() => _VocabWordsScreenState();
}

class _VocabWordsScreenState extends State<VocabWordsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = normalizeForSearch(_query.trim());
    final words = query.isEmpty
        ? widget.category.words
        : widget.category.words
              .where(
                (w) =>
                    normalizeForSearch(w.english).contains(query) ||
                    normalizeForSearch(w.spanish).contains(query),
              )
              .toList();

    return Scaffold(
      appBar: AppBar(title: Text('${widget.category.emoji}  ${widget.category.title}')),
      body: Column(
        children: [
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
            child: words.isEmpty
                ? const Center(child: Text('No matching words'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: words.length,
                    itemBuilder: (context, index) => VocabWordCard(
                      word: words[index],
                      favoriteKey: '${widget.category.id}:${words[index].english}',
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
