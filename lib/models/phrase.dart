/// One substitutable option for a blank, e.g. "a coffee" / "un café".
///
/// The Spanish text carries its own article/preposition (e.g. "un café",
/// "la playa") so it can be dropped straight into a template without extra
/// grammar handling.
class BlankOption {
  final String english;
  final String spanish;

  const BlankOption({required this.english, required this.spanish});
}

enum BlankInputType { choice, freeText }

/// A single fill-in-the-blank slot inside a [Phrase] template.
///
/// [key] must match a `{key}` token in both the English and Spanish
/// templates. For [BlankInputType.choice], [optionListId] selects which
/// list in [blankOptionLists] supplies the choices.
class PhraseBlank {
  final String key;
  final BlankInputType type;
  final String optionListId;
  final String freeTextHint;

  const PhraseBlank.choice({required this.key, required this.optionListId})
    : type = BlankInputType.choice,
      freeTextHint = '';

  const PhraseBlank.freeText({required this.key, required this.freeTextHint})
    : type = BlankInputType.freeText,
      optionListId = '';
}

class Phrase {
  final String id;
  final String english;
  final String spanish;
  final List<PhraseBlank> blanks;
  final String? note;

  const Phrase({
    required this.id,
    required this.english,
    required this.spanish,
    this.blanks = const [],
    this.note,
  });

  bool get hasBlanks => blanks.isNotEmpty;

  /// Renders the English or Spanish template with the given blank
  /// selections. Values are [BlankOption] for choice blanks or [String]
  /// for free-text blanks; an unfilled blank renders as an ellipsis.
  String render(Map<String, dynamic> selections, {required bool spanish}) {
    var result = spanish ? this.spanish : english;
    for (final blank in blanks) {
      final selection = selections[blank.key];
      String value;
      if (blank.type == BlankInputType.freeText) {
        final text = (selection as String?)?.trim();
        value = (text == null || text.isEmpty) ? '…' : text;
      } else {
        final option = selection as BlankOption?;
        value = option == null ? '…' : (spanish ? option.spanish : option.english);
      }
      result = result.replaceAll('{${blank.key}}', value);
    }
    return result;
  }
}

class PhraseCategory {
  final String id;
  final String title;
  final String emoji;
  final List<Phrase> phrases;

  const PhraseCategory({
    required this.id,
    required this.title,
    required this.emoji,
    required this.phrases,
  });
}
