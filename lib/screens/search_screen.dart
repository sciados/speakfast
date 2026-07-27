import 'dart:async';

import 'package:flutter/material.dart';

import '../data/phrase_data.dart';
import '../models/phrase.dart';
import '../models/vocab_word.dart';
import '../services/missed_search_service.dart';
import '../services/remote_content_service.dart';
import '../utils/effective_vocab.dart';
import '../utils/phrase_search.dart';
import '../widgets/phrase_card.dart';
import '../widgets/vocab_word_card.dart';

class _PhraseMatch {
  final String categoryId;
  final Phrase phrase;
  const _PhraseMatch(this.categoryId, this.phrase);
}

class _WordMatch {
  final String categoryId;
  final VocabWord word;
  const _WordMatch(this.categoryId, this.word);
}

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
  Timer? _missDebounce;

  @override
  void initState() {
    super.initState();
    RemoteContentService.instance.addListener(_onRemoteContentChanged);
  }

  @override
  void dispose() {
    RemoteContentService.instance.removeListener(_onRemoteContentChanged);
    _controller.dispose();
    _missDebounce?.cancel();
    super.dispose();
  }

  void _onRemoteContentChanged() => setState(() {});

  bool _wordMatches(VocabWord word, String normalizedQuery) {
    return normalizeForSearch(word.english).contains(normalizedQuery) ||
        normalizeForSearch(word.spanish).contains(normalizedQuery);
  }

  bool _hasAnyMatch(String normalizedQuery) {
    for (final category in phraseCategories) {
      for (final phrase in category.phrases) {
        if (phraseMatchesQuery(phrase, normalizedQuery)) return true;
      }
    }
    for (final category in effectiveVocabCategories()) {
      for (final word in category.words) {
        if (_wordMatches(word, normalizedQuery)) return true;
      }
    }
    return false;
  }

  void _onQueryChanged(String value) {
    setState(() => _query = value);

    // Only log once typing settles, and only re-check the query that's
    // current when the timer fires — avoids logging "c", "co", "cof"...
    // as separate misses while someone is still typing "coffee".
    _missDebounce?.cancel();
    _missDebounce = Timer(const Duration(milliseconds: 800), () {
      final settled = normalizeForSearch(_query.trim());
      if (settled.isNotEmpty && !_hasAnyMatch(settled)) {
        MissedSearchService.instance.recordMiss(settled);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = normalizeForSearch(_query.trim());

    final matchingPhrases = <_PhraseMatch>[];
    final matchingWords = <_WordMatch>[];
    if (query.isNotEmpty) {
      for (final category in phraseCategories) {
        for (final phrase in category.phrases) {
          if (phraseMatchesQuery(phrase, query)) {
            matchingPhrases.add(_PhraseMatch(category.id, phrase));
          }
        }
      }
      for (final category in effectiveVocabCategories()) {
        for (final word in category.words) {
          if (_wordMatches(word, query)) {
            matchingWords.add(_WordMatch(category.id, word));
          }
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
            ...matchingPhrases.map(
              (m) => PhraseCard(phrase: m.phrase, favoriteKey: '${m.categoryId}:${m.phrase.id}'),
            ),
          ],
          if (matchingWords.isNotEmpty) ...[
            _SectionHeader(title: 'Vocabulary (${matchingWords.length})'),
            ...matchingWords.map(
              (m) => VocabWordCard(word: m.word, favoriteKey: '${m.categoryId}:${m.word.english}'),
            ),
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
          onChanged: _onQueryChanged,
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
