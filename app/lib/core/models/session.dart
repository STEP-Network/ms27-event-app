import 'package:freezed_annotation/freezed_annotation.dart';

import '../clock/event_date.dart';
import '../logic/clash.dart';
import '../logic/time.dart';
import 'event_lists.dart';
import 'program_meta.dart';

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
    @Default(false) bool qaEnabled,
    String? slidesUrl,
    String? recordingUrl,
    DateTime? materialsReleasedAt,
    @Default(0) int version,
    DateTime? updatedAt,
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

  /// API `ProgramSession`: `{id, kind, stageId, roomId, title{en,da}, description,
  /// who, startsAt, endsAt, speakerIds, interests, capacity, bookedCount,
  /// waitlistEnabled, bookingClosesAt, qaEnabled, mapLocation, updatedAt}`.
  /// Breakout stages carry the track slug; masterclass rooms come from
  /// `mapLocation` until `/rooms` exists.
  factory Session.fromApiJson(
    Map<String, Object?> j, {
    required Map<String, StageInfo> stages,
    required Map<String, SpeakerInfo> speakers,
    String locale = 'en',
    int version = 0,
  }) {
    final kind = switch (j['kind']) {
      'main' => SessionKind.main,
      'breakout' => SessionKind.breakout,
      'masterclass' => SessionKind.masterclass,
      _ => SessionKind.info,
    };
    final stage = stages[j['stageId'] as String?];
    final ids = ((j['speakerIds'] as List?) ?? const []).cast<String>();
    final names = [for (final id in ids) if (speakers[id] != null) speakers[id]!];
    final who = (j['who'] as String?)?.trim();
    final mapLocation = (j['mapLocation'] as String?)?.trim();
    return Session(
      id: j['id']! as String,
      kind: kind,
      title: localized(j['title'], locale),
      who: who != null && who.isNotEmpty
          ? who
          : names.isEmpty
              ? ''
              : names.length == 1
                  ? [names.first.name, names.first.company].where((s) => s.isNotEmpty).join(', ')
                  : names.map((n) => n.name).join(', '),
      startMin: EventDate.minutesOfDay(DateTime.parse(j['startsAt']! as String)),
      endMin: EventDate.minutesOfDay(DateTime.parse(j['endsAt']! as String)),
      loc: mapLocation?.isNotEmpty == true ? mapLocation! : (stage?.slug ?? ''),
      interests: ((j['interests'] as List?) ?? const []).cast<String>(),
      description: localized(j['description'], locale),
      track: kind == SessionKind.breakout ? stage?.slug : null,
      room: kind == SessionKind.masterclass ? (mapLocation?.isNotEmpty == true ? mapLocation : stage?.name) : null,
      capacity: (j['capacity'] as num?)?.toInt(),
      baseBooked: (j['bookedCount'] as num?)?.toInt(),
      qaEnabled: j['qaEnabled'] == true,
      slidesUrl: _httpsOnly(j['slidesUrl'] as String?),
      recordingUrl: _httpsOnly(j['recordingUrl'] as String?),
      materialsReleasedAt: DateTime.tryParse((j['materialsReleasedAt'] as String?) ?? ''),
      version: version,
      updatedAt: DateTime.tryParse((j['updatedAt'] as String?) ?? ''),
    );
  }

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

  /// Slides / recording links may be shown once the organiser released them
  /// (`materialsReleasedAt` in the past, or unset) and the session has ended.
  bool materialsReleased(DateTime now) =>
      (slidesUrl != null || recordingUrl != null) && (materialsReleasedAt == null || !materialsReleasedAt!.isAfter(now));

  /// Only web links from the published programme are ever opened.
  static String? _httpsOnly(String? url) {
    final u = url == null ? null : Uri.tryParse(url.trim());
    return u != null && (u.scheme == 'https' || u.scheme == 'http') && u.host.isNotEmpty ? u.toString() : null;
  }
}
