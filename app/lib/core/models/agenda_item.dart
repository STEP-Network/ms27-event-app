import 'package:freezed_annotation/freezed_annotation.dart';

part 'agenda_item.freezed.dart';
part 'agenda_item.g.dart';

enum AgendaKind {
  @JsonValue('added')
  added,
  @JsonValue('booked')
  booked,
  @JsonValue('waitlisted')
  waitlisted,
}

/// One entry in the attendee's agenda. [pending] is true while the write is still in
/// the outbox (optimistic UI).
@freezed
abstract class AgendaItem with _$AgendaItem {
  const AgendaItem._();

  const factory AgendaItem({
    required String sessionId,
    required AgendaKind kind,
    @Default(false) bool pending,
    int? waitlistPosition,
  }) = _AgendaItem;

  factory AgendaItem.fromJson(Map<String, Object?> json) => _$AgendaItemFromJson(json);

  /// `GET /me/agenda` → `{items: [{sessionId, kind, waitlistPosition}], bookings:
  /// [{sessionId, status, position}]}`; bookings win over plain items.
  static List<AgendaItem> listFromApi(Map<String, Object?> json) {
    final out = <String, AgendaItem>{};
    for (final i in (json['items'] as List?) ?? const []) {
      final m = i! as Map<String, Object?>;
      out[m['sessionId']! as String] = AgendaItem(
        sessionId: m['sessionId']! as String,
        kind: _kind(m['kind'] as String?),
        waitlistPosition: (m['waitlistPosition'] as num?)?.toInt(),
      );
    }
    for (final b in (json['bookings'] as List?) ?? const []) {
      final m = b! as Map<String, Object?>;
      out[m['sessionId']! as String] = AgendaItem(
        sessionId: m['sessionId']! as String,
        kind: _kind(m['status'] as String?),
        waitlistPosition: (m['position'] as num?)?.toInt(),
      );
    }
    return out.values.toList();
  }

  static AgendaKind _kind(String? raw) => switch (raw) {
    'booked' => AgendaKind.booked,
    'waitlisted' => AgendaKind.waitlisted,
    _ => AgendaKind.added,
  };

  /// "Mine" for day/clash purposes = added or booked, never a waitlist entry.
  bool get isMine => kind != AgendaKind.waitlisted;
}

/// Seat state of a masterclass as the server reports it (`GET /sessions/:id/availability`).
/// [bookedByOthers] excludes the attendee's own seat so the UI can add it back.
@freezed
abstract class MasterclassAvailability with _$MasterclassAvailability {
  const factory MasterclassAvailability({
    required String sessionId,
    required int capacity,
    required int bookedByOthers,
    @Default(0) int waitlistCount,
    @Default(true) bool waitlistEnabled,
    String? myStatus,
  }) = _MasterclassAvailability;

  factory MasterclassAvailability.fromJson(Map<String, Object?> json) => _$MasterclassAvailabilityFromJson(json);

  /// `{capacity, booked, seatsLeft, waitlistEnabled, waitlistLength, myStatus}`.
  factory MasterclassAvailability.fromApi(String sessionId, Map<String, Object?> j) {
    final booked = (j['booked'] as num?)?.toInt() ?? 0;
    final mine = j['myStatus'] == 'booked';
    return MasterclassAvailability(
      sessionId: sessionId,
      capacity: (j['capacity'] as num?)?.toInt() ?? 0,
      bookedByOthers: mine ? booked - 1 : booked,
      waitlistCount: (j['waitlistLength'] as num?)?.toInt() ?? 0,
      waitlistEnabled: j['waitlistEnabled'] != false,
      myStatus: j['myStatus'] as String?,
    );
  }
}

/// A session rating (prototype `st.ratings[id]`).
@freezed
abstract class Rating with _$Rating {
  const factory Rating({
    required String sessionId,
    required int stars,
    @Default(<String>[]) List<String> tags,
    @Default('') String feedback,
    @Default(true) bool anonymous,
  }) = _Rating;

  factory Rating.fromJson(Map<String, Object?> json) => _$RatingFromJson(json);
}
