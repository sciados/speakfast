import 'package:flutter/material.dart';

import '../models/vocab_word.dart';
import '../services/favorites_service.dart';
import '../services/tts_service.dart';

class VocabWordCard extends StatelessWidget {
  final VocabWord word;

  /// Composite key ("{categoryId}:{word.english}") identifying this word
  /// for [FavoritesService].
  final String favoriteKey;

  const VocabWordCard({super.key, required this.word, required this.favoriteKey});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (word.emoji != null) ...[
                  Padding(
                    padding: const EdgeInsets.only(right: 10, top: 2),
                    child: Text(word.emoji!, style: const TextStyle(fontSize: 32)),
                  ),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        word.english,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        word.spanish,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.volume_up_rounded),
                  tooltip: 'Listen',
                  color: theme.colorScheme.primary,
                  onPressed: () => TtsService.instance.speakSpanish(word.spanish),
                ),
                AnimatedBuilder(
                  animation: FavoritesService.instance,
                  builder: (context, _) {
                    final isFavorite = FavoritesService.instance.isFavorite(favoriteKey);
                    return IconButton(
                      icon: Icon(isFavorite ? Icons.star_rounded : Icons.star_border_rounded),
                      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
                      color: isFavorite ? Colors.amber[700] : theme.colorScheme.outline,
                      onPressed: () => FavoritesService.instance.toggleFavorite(favoriteKey),
                    );
                  },
                ),
              ],
            ),
            if (word.note != null) ...[
              const SizedBox(height: 4),
              Text(
                word.note!,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: theme.colorScheme.outline,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
