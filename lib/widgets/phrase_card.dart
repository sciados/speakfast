import 'package:flutter/material.dart';

import '../data/phrase_data.dart';
import '../models/phrase.dart';
import '../services/favorites_service.dart';
import '../services/tts_service.dart';
import 'phrase_practice_breakdown.dart';

class PhraseCard extends StatefulWidget {
  final Phrase phrase;

  /// Composite key ("{categoryId}:{phrase.id}") identifying this phrase for
  /// [FavoritesService]. Callers build this since a bare [Phrase] doesn't
  /// know which category it came from.
  final String favoriteKey;

  const PhraseCard({super.key, required this.phrase, required this.favoriteKey});

  @override
  State<PhraseCard> createState() => _PhraseCardState();
}

class _PhraseCardState extends State<PhraseCard> {
  final Map<String, dynamic> _selections = {};
  bool _practiceOpen = false;

  @override
  void initState() {
    super.initState();
    for (final blank in widget.phrase.blanks) {
      if (blank.type == BlankInputType.freeText) {
        _selections[blank.key] = '';
        continue;
      }
      final options = blankOptionLists[blank.optionListId];
      if (options != null && options.isNotEmpty) {
        _selections[blank.key] = options.first;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final phrase = widget.phrase;
    final englishText = phrase.render(_selections, spanish: false);
    final spanishText = phrase.render(_selections, spanish: true);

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
                Expanded(
                  child: Text(
                    englishText,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    spanishText,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.volume_up_rounded),
                  tooltip: 'Listen',
                  color: theme.colorScheme.primary,
                  onPressed: () => TtsService.instance.speakSpanish(spanishText),
                ),
                AnimatedBuilder(
                  animation: FavoritesService.instance,
                  builder: (context, _) {
                    final isFavorite = FavoritesService.instance.isFavorite(widget.favoriteKey);
                    return IconButton(
                      icon: Icon(isFavorite ? Icons.star_rounded : Icons.star_border_rounded),
                      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
                      color: isFavorite ? Colors.amber[700] : theme.colorScheme.outline,
                      onPressed: () => FavoritesService.instance.toggleFavorite(widget.favoriteKey),
                    );
                  },
                ),
              ],
            ),
            if (phrase.note != null) ...[
              const SizedBox(height: 4),
              Text(
                phrase.note!,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: theme.colorScheme.outline,
                ),
              ),
            ],
            if (phrase.hasBlanks) ...[
              const Divider(height: 20),
              ...phrase.blanks.map(_buildBlankEditor),
            ],
            if (_wordCount(spanishText) > 1) ...[
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => setState(() => _practiceOpen = !_practiceOpen),
                  icon: Icon(_practiceOpen ? Icons.expand_less : Icons.school_outlined),
                  label: Text(_practiceOpen ? 'Hide practice' : 'Practice step by step'),
                ),
              ),
              if (_practiceOpen) PhrasePracticeBreakdown(spanishText: spanishText),
            ],
          ],
        ),
      ),
    );
  }

  int _wordCount(String text) => text.trim().split(RegExp(r'\s+')).length;

  Widget _buildBlankEditor(PhraseBlank blank) {
    switch (blank.type) {
      case BlankInputType.freeText:
        return _freeTextField(blank);
      case BlankInputType.choice:
        return _choiceChips(blank);
      case BlankInputType.choiceOrFreeText:
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [_choiceChips(blank, padBottom: false), const SizedBox(height: 6), _freeTextField(blank)],
          ),
        );
    }
  }

  Widget _freeTextField(PhraseBlank blank) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: TextField(
        decoration: InputDecoration(
          isDense: true,
          hintText: blank.freeTextHint,
          border: const OutlineInputBorder(),
        ),
        onChanged: (value) => setState(() => _selections[blank.key] = value),
      ),
    );
  }

  Widget _choiceChips(PhraseBlank blank, {bool padBottom = true}) {
    final options = blankOptionLists[blank.optionListId] ?? const [];
    final chips = Wrap(
      spacing: 6,
      runSpacing: 6,
      children: options.map((option) {
        final selected = identical(_selections[blank.key], option);
        final emoji = option.emoji;
        return ChoiceChip(
          label: emoji == null
              ? Text(option.english)
              : Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: '$emoji ', style: const TextStyle(fontSize: 28)),
                      TextSpan(text: option.english),
                    ],
                  ),
                ),
          selected: selected,
          onSelected: (_) => setState(() => _selections[blank.key] = option),
        );
      }).toList(),
    );
    if (!padBottom) return chips;
    return Padding(padding: const EdgeInsets.only(bottom: 6), child: chips);
  }
}
