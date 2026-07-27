import 'package:flutter/material.dart';

import '../data/phrase_data.dart';
import '../data/vocab_data.dart';
import '../models/phrase.dart';
import '../models/vocab_word.dart';
import '../widgets/phrase_card.dart';
import '../widgets/vocab_word_card.dart';

/// Searches across every phrase and vocabulary word at once, matching
/// English or Spanish text (accent-insensitive). Phrases with blanks are
/// matched against their default rendering (first option per blank) so
/// e.g. searching "coffee" finds "Can I have a coffee, please?".
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _normalize(String input) {
    final lower = input.toLowerCase();
    const from = 'áéíóúüñ';
    const to = 'aeiouun';
    final buffer = StringBuffer();
    for (final ch in lower.split('')) {
      final idx = from.indexOf(ch);
      buffer.write(idx >= 0 ? to[idx] : ch);
    }
    return buffer.toString();
  }

  Map<String, dynamic> _defaultSelections(Phrase phrase) {
    final selections = <String, dynamic>{};
    for (final blank in phrase.blanks) {
      if (blank.type == BlankInputType.freeText) {
        selections[blank.key] = '';
        continue;
      }
      final options = blankOptionLists[blank.optionListId];
      if (options != null && options.isNotEmpty) {
        selections[blank.key] = options.first;
      }
    }
    return selections;
  }

  bool _phraseMatches(Phrase phrase, String normalizedQuery) {
    final selections = _defaultSelections(phrase);
    final english = _normalize(phrase.render(selections, spanish: false));
    final spanish = _normalize(phrase.render(selections, spanish: true));
    return english.contains(normalizedQuery) || spanish.contains(normalizedQuery);
  }

  bool _wordMatches(VocabWord word, String normalizedQuery) {
    return _normalize(word.english).contains(normalizedQuery) ||
        _normalize(word.spanish).contains(normalizedQuery);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = _normalize(_query.trim());

    final matchingPhrases = <Phrase>[];
    final matchingWords = <VocabWord>[];
    if (query.isNotEmpty) {
      for (final category in phraseCategories) {
        for (final phrase in category.phrases) {
          if (_phraseMatches(phrase, query)) matchingPhrases.add(phrase);
        }
      }
      for (final category in vocabCategories) {
        for (final word in category.words) {
          if (_wordMatches(word, query)) matchingWords.add(word);
        }
      }
    }

    Widget body;
    if (query.isEmpty) {
      body = const Center(child: Text('Type an English phrase or Spanish word to search'));
    } else if (matchingPhrases.isEmpty && matchingWords.isEmpty) {
      body = const Center(child: Text('No matches found'));
    } else {
      body = ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          if (matchingPhrases.isNotEmpty) ...[
            _SectionHeader(title: 'Phrases (${matchingPhrases.length})'),
            ...matchingPhrases.map((phrase) => PhraseCard(phrase: phrase)),
          ],
          if (matchingWords.isNotEmpty) ...[
            _SectionHeader(title: 'Vocabulary (${matchingWords.length})'),
            ...matchingWords.map((word) => VocabWordCard(word: word)),
          ],
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          decoration: const InputDecoration(
            hintText: 'Search in English or Spanish…',
            border: InputBorder.none,
          ),
          style: theme.textTheme.titleMedium,
          onChanged: (value) => setState(() => _query = value),
        ),
      ),
      body: body,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
