import 'package:flutter/material.dart';

import '../data/phrase_data.dart';
import '../models/phrase.dart';
import '../services/tts_service.dart';

class PhraseCard extends StatefulWidget {
  final Phrase phrase;

  const PhraseCard({super.key, required this.phrase});

  @override
  State<PhraseCard> createState() => _PhraseCardState();
}

class _PhraseCardState extends State<PhraseCard> {
  final Map<String, dynamic> _selections = {};

  @override
  void initState() {
    super.initState();
    for (final blank in widget.phrase.blanks) {
      if (blank.type == BlankInputType.choice) {
        final options = blankOptionLists[blank.optionListId];
        if (options != null && options.isNotEmpty) {
          _selections[blank.key] = options.first;
        }
      } else {
        _selections[blank.key] = '';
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
          ],
        ),
      ),
    );
  }

  Widget _buildBlankEditor(PhraseBlank blank) {
    if (blank.type == BlankInputType.freeText) {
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

    final options = blankOptionLists[blank.optionListId] ?? const [];
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: options.map((option) {
          final selected = identical(_selections[blank.key], option);
          return ChoiceChip(
            label: Text(option.english),
            selected: selected,
            onSelected: (_) => setState(() => _selections[blank.key] = option),
          );
        }).toList(),
      ),
    );
  }
}
