import 'package:freezed_annotation/freezed_annotation.dart';

import '../clock/event_date.dart';
import '../logic/time.dart';
import 'event_lists.dart';
import 'person.dart';

part 'meeting.freezed.dart';
part 'meeting.g.dart';

enum MeetingDirection {
  @JsonValue('in')
  incoming,
  @JsonValue('out')
  outgoing,
}

/// API statuses; `requested` is the prototype's `pending`.
enum MeetingStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('accepted')
  accepted,
  @JsonValue('declined')
  declined,
  @JsonValue('cancelled')
  cancelled,
  @JsonValue('expired')
  expired;

  static MeetingStatus fromApi(String? s) => switch (s) {
    'accepted' => MeetingStatus.accepted,
    'declined' => MeetingStatus.declined,
    'cancelled' => MeetingStatus.cancelled,
    'expired' => MeetingStatus.expired,
    _ => MeetingStatus.pending,
  };

  String get apiName => this == MeetingStatus.pending ? 'requested' : name;

  /// Still shown to both parties (prototype `st.meet[pid]` exists).
  bool get isOpen => this == MeetingStatus.pending || this == MeetingStatus.accepted;
}

const int meetingDurationMinutes = 30;

/// A 1:1 meeting with another attendee (API `Meeting`, prototype `st.meet[pid]`).
/// [direction] is the API `role` seen from me: `requester` → outgoing. [pending]
/// is true while the write sits in the outbox (optimistic UI).
@freezed
abstract class Meeting with _$Meeting {
  const Meeting._();

  const factory Meeting({
    required String id,
    required String personId,
    required MeetingDirection direction,
    required MeetingStatus status,
    required int startMin,
    required String location,
    @Default('') String note,
    int? tableNo,
    String? locationId,
    @Default(meetingDurationMinutes) int durationMin,
    @Default(0) int unreadCount,
    @Default(false) bool pending,
    Person? otherParty,
  }) = _Meeting;

  factory Meeting.fromJson(Map<String, Object?> json) => _$MeetingFromJson(json);

  /// `{dir, status, time, loc, note}` keyed by person id.
  factory Meeting.fromPrototypeJson(String personId, Map<String, Object?> j, {String? locationId}) => Meeting(
    id: 'mt-$personId',
    personId: personId,
    direction: j['dir'] == 'in' ? MeetingDirection.incoming : MeetingDirection.outgoing,
    status: MeetingStatus.values.firstWhere((s) => s.name == j['status'], orElse: () => MeetingStatus.pending),
    startMin: mins(j['time']! as String),
    location: j['loc']! as String,
    locationId: locationId,
    note: (j['note'] as String?) ?? '',
  );

  /// API `Meeting`: `startsAt` becomes Copenhagen minutes, `role` the direction,
  /// `otherParty` the person (null when their profile is hidden).
  factory Meeting.fromApiJson(Map<String, Object?> j, {String locale = 'en'}) {
    final role = j['role'] as String?;
    final other = j['otherParty'] as Map?;
    final loc = j['location'] as Map?;
    return Meeting(
      id: j['id']! as String,
      personId: (other?['id'] as String?) ?? (role == 'requester' ? j['recipientId'] as String? : j['requesterId'] as String?) ?? '',
      direction: role == 'requester' ? MeetingDirection.outgoing : MeetingDirection.incoming,
      status: MeetingStatus.fromApi(j['status'] as String?),
      startMin: EventDate.minutesOfDay(DateTime.parse(j['startsAt']! as String)),
      location: loc == null ? '' : localized(loc['name'], locale),
      locationId: loc?['id'] as String?,
      note: (j['note'] as String?) ?? '',
      tableNo: (j['tableNo'] as num?)?.toInt(),
      durationMin: (j['durationMin'] as num?)?.toInt() ?? meetingDurationMinutes,
      unreadCount: (j['unreadCount'] as num?)?.toInt() ?? 0,
      otherParty: other == null ? null : Person.fromApiJson(other.cast<String, Object?>()),
    );
  }

  String get timeLabel => hhmm(startMin);

  bool get hasLocation => location.isNotEmpty;

  /// "14:00, Meeting lounge A" — or just "14:00" at an event without lounges
  /// (2026-12-21), where the note says where.
  String get timeAndPlace => hasLocation ? '$timeLabel, $location' : timeLabel;
  int get endMin => startMin + durationMin;

  /// Absolute instants (the meeting window is defined on the event day).
  DateTime get startsAt => EventDate.at(startMin);
  DateTime get endsAt => EventDate.at(endMin);

  /// `startsAt` for request / propose bodies.
  String get startsAtIso => startsAtIsoFor(startMin);

  static String startsAtIsoFor(int startMin) => EventDate.at(startMin).toUtc().toIso8601String();

  /// "Meeting lounge A, expo floor" → "lounge A".
  String get shortLocation => location.split(',').first.replaceFirst('Meeting lounge', 'lounge');

  bool get isIncomingRequest => status == MeetingStatus.pending && direction == MeetingDirection.incoming;
  bool get isAccepted => status == MeetingStatus.accepted;
}
