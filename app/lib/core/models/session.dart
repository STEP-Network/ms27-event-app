import 'package:freezed_annotation/freezed_annotation.dart';

import '../clock/event_date.dart';
import '../logic/clash.dart';
import '../logic/time.dart';

part 'session.freezed.dart';
part 'session.g.dart';

/// Prototype `k`: `main` | `br` | `mc` | `info`.
enum SessionKind {
  @JsonValue('main')
  main,
  @JsonValue('breakout')
  breakout,
  @JsonValue('masterclass')
  masterclass,
  @JsonValue('info')
  info;

  static SessionKind fromPrototype(String k) => switch (k) {
    'main' => SessionKind.main,
    'br' => SessionKind.breakout,
    'mc' => SessionKind.masterclass,
    _ => SessionKind.info,
  };
}

@freezed
abstract class Poll with _$Poll {
  const factory Poll({
    required String question,
    required List<String> options,
    required List<int> votes,
  }) = _Poll;

  factory Poll.fromJson(Map<String, Object?> json) => _$PollFromJson(json);

  /// `{q, o, v}`.
  factory Poll.fromPrototypeJson(Map<String, Object?> j) => Poll(
    question: j['q']! as String,
    options: (j['o']! as List).cast<String>(),
    votes: (j['v']! as List).cast<int>(),
  );
}

@freezed
abstract class Session with _$Session implements Timed {
  const Session._();

  const factory Session({
    required String id,
    required SessionKind kind,
    required String title,
    required String who,
    required int startMin,
    required int endMin,
    required String loc,
    @Default(<String>[]) List<String> interests,
    @Default('') String description,
    String? track,
    String? room,
    int? capacity,
    int? baseBooked,
    Poll? poll,
    @Default(0) int version,
  }) = _Session;

  factory Session.fromJson(Map<String, Object?> json) => _$SessionFromJson(json);

  /// Prototype shape: `{id,t,e,k,title,who,loc,int,desc,tr?,room?,cap?,base?,poll?}`.
  factory Session.fromPrototypeJson(Map<String, Object?> j) => Session(
    id: j['id']! as String,
    kind: SessionKind.fromPrototype(j['k']! as String),
    title: j['title']! as String,
    who: j['who']! as String,
    startMin: mins(j['t']! as String),
    endMin: mins(j['e']! as String),
    loc: j['loc']! as String,
    interests: ((j['int'] as List?) ?? const []).cast<String>(),
    description: (j['desc'] as String?) ?? '',
    track: j['tr'] as String?,
    room: j['room'] as String?,
    capacity: j['cap'] as int?,
    baseBooked: j['base'] as int?,
    poll: j['poll'] == null ? null : Poll.fromPrototypeJson(j['poll']! as Map<String, Object?>),
  );

  DateTime get startsAt => EventDate.at(startMin);
  DateTime get endsAt => EventDate.at(endMin);

  String get startLabel => hhmm(startMin);
  String get endLabel => hhmm(endMin);
  String get timeRange => rangeLabel(startMin, endMin);

  bool get isMasterclass => kind == SessionKind.masterclass;
  bool get isBreak => kind == SessionKind.info;

  /// First name on the `who` line ("Karen Nelson-Field, Amplified Intelligence").
  String get speakerName => who.split(',').first.trim();

  String get speakerCompany {
    final parts = who.split(', ');
    return parts.length > 1 ? parts.sublist(1).join(', ') : '';
  }

  bool get speakerAnnounced => !RegExp('announced|^Panel|^Hosts').hasMatch(who);
}
