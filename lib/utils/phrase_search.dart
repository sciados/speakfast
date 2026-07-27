import '../data/phrase_data.dart';
import '../models/phrase.dart';

/// Shared text-matching helpers for filtering phrases, used by both the
/// global [SearchScreen] and per-category search boxes.

/// Lowercases and strips Spanish accents so "como" matches "cómo".
String normalizeForSearch(String input) {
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

/// Builds a representative blank-selection map (first option per choice
/// blank, empty for free text) so a phrase with blanks has *some* concrete
/// English/Spanish text to search against — e.g. "coffee" should still find
/// "Can I have a coffee, please?" even before the user picks anything.
Map<String, dynamic> defaultBlankSelections(Phrase phrase) {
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

/// Whether [phrase]'s default-rendered English or Spanish text contains
/// [normalizedQuery] (already passed through [normalizeForSearch]).
bool phraseMatchesQuery(Phrase phrase, String normalizedQuery) {
  final selections = defaultBlankSelections(phrase);
  final english = normalizeForSearch(phrase.render(selections, spanish: false));
  final spanish = normalizeForSearch(phrase.render(selections, spanish: true));
  return english.contains(normalizedQuery) || spanish.contains(normalizedQuery);
}
