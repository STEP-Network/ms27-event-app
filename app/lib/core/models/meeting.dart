import 'package:freezed_annotation/freezed_annotation.dart';

import '../logic/time.dart';

part 'meeting.freezed.dart';
part 'meeting.g.dart';

enum MeetingDirection {
  @JsonValue('in')
  incoming,
  @JsonValue('out')
  outgoing,
}

enum MeetingStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('accepted')
  accepted,
  @JsonValue('declined')
  declined,
  @JsonValue('cancelled')
  cancelled,
}

/// A 1:1 meeting request with another attendee (prototype `st.meet[pid]`).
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
  }) = _Meeting;

  factory Meeting.fromJson(Map<String, Object?> json) => _$MeetingFromJson(json);

  /// `{dir, status, time, loc, note}` keyed by person id.
  factory Meeting.fromPrototypeJson(String personId, Map<String, Object?> j) => Meeting(
    id: 'mt-$personId',
    personId: personId,
    direction: j['dir'] == 'in' ? MeetingDirection.incoming : MeetingDirection.outgoing,
    status: MeetingStatus.values.firstWhere((s) => s.name == j['status'], orElse: () => MeetingStatus.pending),
    startMin: mins(j['time']! as String),
    location: j['loc']! as String,
    note: (j['note'] as String?) ?? '',
  );

  String get timeLabel => hhmm(startMin);

  /// "Meeting lounge A, expo floor" → "lounge A".
  String get shortLocation => location.split(',').first.replaceFirst('Meeting lounge', 'lounge');
}
