/// A single English/Spanish word pair, optionally with a teaching note
/// (e.g. flagging a false friend, a regional variant, or a grammar quirk).
class VocabWord {
  final String english;
  final String spanish;
  final String? note;

  const VocabWord({required this.english, required this.spanish, this.note});
}

class VocabCategory {
  final String id;
  final String title;
  final String emoji;
  final List<VocabWord> words;

  const VocabCategory({
    required this.id,
    required this.title,
    required this.emoji,
    required this.words,
  });
}
