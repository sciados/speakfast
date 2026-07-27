import 'package:flutter/material.dart';

import '../data/phrase_data.dart';
import '../models/phrase.dart';
import '../models/vocab_word.dart';
import '../services/favorites_service.dart';
import '../services/remote_content_service.dart';
import '../utils/effective_vocab.dart';
import '../widgets/phrase_card.dart';
import '../widgets/vocab_word_card.dart';

class _FavoritePhrase {
  final String key;
  final Phrase phrase;
  const _FavoritePhrase(this.key, this.phrase);
}

class _FavoriteWord {
  final String key;
  final VocabWord word;
  const _FavoriteWord(this.key, this.word);
}

/// Flat, cross-category view of every starred phrase and vocab word — the
/// quick-access list for the handful of phrases someone actually needs
/// over and over (ordering, greetings, the bill), without hunting through
/// categories each time.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('⭐ Favorites')),
      body: AnimatedBuilder(
        animation: Listenable.merge([FavoritesService.instance, RemoteContentService.instance]),
        builder: (context, _) {
          final favoriteKeys = FavoritesService.instance.keys;

          final phrases = <_FavoritePhrase>[];
          for (final category in phraseCategories) {
            for (final phrase in category.phrases) {
              final key = '${category.id}:${phrase.id}';
              if (favoriteKeys.contains(key)) {
                phrases.add(_FavoritePhrase(key, phrase));
              }
            }
          }

          final words = <_FavoriteWord>[];
          for (final category in effectiveVocabCategories()) {
            for (final word in category.words) {
              final key = '${category.id}:${word.english}';
              if (favoriteKeys.contains(key)) {
                words.add(_FavoriteWord(key, word));
              }
            }
          }

          if (phrases.isEmpty && words.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No favorites yet — tap the star on any phrase or word to pin it here for quick access.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              if (phrases.isNotEmpty) ...[
                _SectionHeader(title: 'Phrases (${phrases.length})'),
                ...phrases.map((f) => PhraseCard(phrase: f.phrase, favoriteKey: f.key)),
              ],
              if (words.isNotEmpty) ...[
                _SectionHeader(title: 'Vocabulary (${words.length})'),
                ...words.map((f) => VocabWordCard(word: f.word, favoriteKey: f.key)),
              ],
            ],
          );
        },
      ),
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
