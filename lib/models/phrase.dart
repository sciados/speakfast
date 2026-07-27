/// One substitutable option for a blank, e.g. "a coffee" / "un café".
///
/// The Spanish text carries its own article/preposition (e.g. "un café",
/// "la playa") so it can be dropped straight into a template without extra
/// grammar handling.
class BlankOption {
  final String english;
  final String spanish;

  /// Picture-superiority-effect aid shown on the choice chip — closest
  /// visual analog when no exact emoji exists.
  final String? emoji;

  const BlankOption({required this.english, required this.spanish, this.emoji});
}

enum BlankInputType { choice, freeText, choiceOrFreeText }

/// A single fill-in-the-blank slot inside a [Phrase] template.
///
/// [key] must match a `{key}` token in both the English and Spanish
/// templates. For [BlankInputType.choice], [optionListId] selects which
/// list in [blankOptionLists] supplies the choices. [BlankInputType.choiceOrFreeText]
/// offers both the quick-pick chips AND a text field, for blanks like a
/// ticket destination where the option list can't cover every place name
/// (e.g. a specific city).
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

  const PhraseBlank.choiceOrFreeText({
    required this.key,
    required this.optionListId,
    required this.freeTextHint,
  }) : type = BlankInputType.choiceOrFreeText;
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
  /// selections. A selection is a [BlankOption] (from the quick-pick chips)
  /// or a [String] (free text); which one is stored is inferred from its
  /// runtime type, so this works the same for all three [BlankInputType]s.
  /// An unfilled blank renders as an ellipsis.
  String render(Map<String, dynamic> selections, {required bool spanish}) {
    var result = spanish ? this.spanish : english;
    for (final blank in blanks) {
      final selection = selections[blank.key];
      String value;
      if (selection is BlankOption) {
        value = spanish ? selection.spanish : selection.english;
      } else {
        final text = (selection as String?)?.trim();
        value = (text == null || text.isEmpty) ? '…' : text;
      }
      result = result.replaceAll('{${blank.key}}', value);
    }
    if (spanish) {
      result = _applySpanishContractions(result);
    }
    return result;
  }

  /// "a el" and "de el" are never valid standalone Spanish — they always
  /// contract to "al"/"del". Blank options embed their own article (e.g.
  /// "el aeropuerto") so a template like "voy a {place}" can produce
  /// "voy a el aeropuerto" when a masculine place is picked; this fixes
  /// that for every template/option combination, current and future,
  /// without needing per-item special-casing.
  static String _applySpanishContractions(String text) {
    return text
        .replaceAll(RegExp(r'\ba el\b'), 'al')
        .replaceAll(RegExp(r'\bde el\b'), 'del');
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
