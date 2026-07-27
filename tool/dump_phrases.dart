// Dev tool — not part of the app. Renders every phrase against every one
// of its blank options (one blank varied at a time, others held at their
// default) so the full set of real sentences can be read through and
// checked for naturalness, not just the default combination.
//
// Run with: dart run tool/dump_phrases.dart
import 'package:speakfast/data/phrase_data.dart';
import 'package:speakfast/models/phrase.dart';

void main() {
  for (final category in phraseCategories) {
    print('\n=== ${category.emoji} ${category.title} ===');
    for (final phrase in category.phrases) {
      print('--- ${phrase.id} ---');
      if (phrase.blanks.isEmpty) {
        _printRendered(phrase, {});
        continue;
      }

      final defaults = _defaultSelections(phrase);
      for (final blank in phrase.blanks) {
        if (blank.type == BlankInputType.freeText) {
          // User-authored text, not our content — nothing to validate.
          continue;
        }
        final options = blankOptionLists[blank.optionListId] ?? const [];
        for (final option in options) {
          final selections = {...defaults, blank.key: option};
          _printRendered(phrase, selections);
        }
      }
    }
  }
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

void _printRendered(Phrase phrase, Map<String, dynamic> selections) {
  final english = phrase.render(selections, spanish: false);
  final spanish = phrase.render(selections, spanish: true);
  print('  $english  |  $spanish');
}
