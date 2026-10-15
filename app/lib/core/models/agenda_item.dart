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

  /// "Mine" for day/clash purposes = added or booked, never a waitlist entry.
  bool get isMine => kind != AgendaKind.waitlisted;
}

/// Seat state of a masterclass as the server reports it.
@freezed
abstract class MasterclassAvailability with _$MasterclassAvailability {
  const factory MasterclassAvailability({
    required String sessionId,
    required int capacity,
    required int bookedByOthers,
    @Default(0) int waitlistCount,
  }) = _MasterclassAvailability;

  factory MasterclassAvailability.fromJson(Map<String, Object?> json) => _$MasterclassAvailabilityFromJson(json);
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
