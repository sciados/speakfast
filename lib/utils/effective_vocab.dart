import '../data/vocab_data.dart';
import '../models/vocab_word.dart';
import '../services/remote_content_service.dart';

/// The bundled [vocabCategories] merged with any words
/// [RemoteContentService] has synced — the bundled list is always the
/// baseline (works fully offline, unaffected by this), remote additions
/// only ever add on top. Words matching an existing category's id slot in
/// naturally; anything targeting an unrecognized id lands in a fallback
/// "New Words" category rather than being silently dropped.
List<VocabCategory> effectiveVocabCategories() {
  final additions = RemoteContentService.instance.additionsByCategory;
  if (additions.isEmpty) return vocabCategories;

  final result = <VocabCategory>[];
  final knownCategoryIds = <String>{};

  for (final category in vocabCategories) {
    knownCategoryIds.add(category.id);
    final extra = additions[category.id];
    if (extra == null || extra.isEmpty) {
      result.add(category);
      continue;
    }
    final existingEnglish = category.words.map((w) => w.english.toLowerCase()).toSet();
    final newWords = extra.where((w) => !existingEnglish.contains(w.english.toLowerCase()));
    result.add(
      VocabCategory(
        id: category.id,
        title: category.title,
        emoji: category.emoji,
        words: [...category.words, ...newWords],
      ),
    );
  }

  final orphaned = <VocabWord>[];
  for (final entry in additions.entries) {
    if (!knownCategoryIds.contains(entry.key)) orphaned.addAll(entry.value);
  }
  if (orphaned.isNotEmpty) {
    result.add(VocabCategory(id: 'new_words', title: 'New Words', emoji: '🆕', words: orphaned));
  }

  return result;
}
