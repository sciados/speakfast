/// A search query that found nothing, logged as a signal for what to
/// curate next — never auto-translated or auto-added. [targetLanguage]
/// (ISO code, e.g. "es") tags which language pack the miss belongs to, so
/// once other languages ship the log can tell them apart without a
/// migration.
class MissedSearchEntry {
  final String query;
  final String targetLanguage;
  final int count;
  final DateTime lastSearchedAt;

  const MissedSearchEntry({
    required this.query,
    required this.targetLanguage,
    required this.count,
    required this.lastSearchedAt,
  });

  MissedSearchEntry copyWith({int? count, DateTime? lastSearchedAt}) {
    return MissedSearchEntry(
      query: query,
      targetLanguage: targetLanguage,
      count: count ?? this.count,
      lastSearchedAt: lastSearchedAt ?? this.lastSearchedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'query': query,
    'targetLanguage': targetLanguage,
    'count': count,
    'lastSearchedAt': lastSearchedAt.toIso8601String(),
  };

  factory MissedSearchEntry.fromJson(Map<String, dynamic> json) {
    return MissedSearchEntry(
      query: json['query'] as String,
      targetLanguage: json['targetLanguage'] as String? ?? 'es',
      count: json['count'] as int? ?? 1,
      lastSearchedAt: DateTime.tryParse(json['lastSearchedAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
