import 'package:freezed_annotation/freezed_annotation.dart';

import 'person.dart';

part 'contact.freezed.dart';
part 'contact.g.dart';

/// A saved contact ("People I met"): the person card plus when and how it was
/// saved (API `Contact`). [pending] while the save/removal is in the outbox.
@freezed
abstract class Contact with _$Contact {
  const Contact._();

  const factory Contact({
    required Person person,
    required DateTime metAt,
    @Default('scan') String source,
    String? note,
    @Default(false) bool pending,
  }) = _Contact;

  factory Contact.fromJson(Map<String, Object?> json) => _$ContactFromJson(json);

  /// `{person, metAt, source, note}`.
  factory Contact.fromApiJson(Map<String, Object?> j) => Contact(
    person: Person.fromApiJson((j['person']! as Map).cast<String, Object?>()),
    metAt: DateTime.tryParse((j['metAt'] as String?) ?? '') ?? DateTime.now(),
    source: (j['source'] as String?) ?? 'scan',
    note: j['note'] as String?,
  );

  Map<String, Object?> toApiJson() => {
    'person': person.toApiJson(withEmail: true),
    'metAt': metAt.toUtc().toIso8601String(),
    'source': source,
    'note': note,
  };

  String get personId => person.id;
}

/// One entry of `GET /recommendations/people`: who, why, how strongly.
@freezed
abstract class Recommendation with _$Recommendation {
  const Recommendation._();

  const factory Recommendation({
    required String personId,
    @Default(<String>[]) List<String> sharedInterests,
    @Default(0) int sharedSessions,
    String? complementaryWorkType,
    @Default(0) int score,
    Person? person,
  }) = _Recommendation;

  factory Recommendation.fromJson(Map<String, Object?> json) => _$RecommendationFromJson(json);

  /// `{person, score, reasons: [{kind: interests, slugs} | {kind: sessions, count} | {kind: role, theirs}]}`.
  factory Recommendation.fromApiJson(Map<String, Object?> j) {
    final person = Person.fromApiJson((j['person']! as Map).cast<String, Object?>());
    final reasons = [for (final r in (j['reasons'] as List?) ?? const []) if (r is Map) r.cast<String, Object?>()];
    Map<String, Object?>? reason(String kind) => reasons.where((r) => r['kind'] == kind).firstOrNull;
    return Recommendation(
      personId: person.id,
      sharedInterests: ((reason('interests')?['slugs'] as List?) ?? const []).cast<String>(),
      sharedSessions: (reason('sessions')?['count'] as num?)?.toInt() ?? 0,
      complementaryWorkType: reason('role')?['theirs'] as String?,
      score: (j['score'] as num?)?.toInt() ?? 0,
      person: person,
    );
  }
}
