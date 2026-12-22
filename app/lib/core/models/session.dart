import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:timezone/timezone.dart' as tz;

import '../clock/event_date.dart';
import '../logic/clash.dart';
import '../logic/event_format.dart';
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

/// A programme session. [startsAt] / [endsAt] are absolute instants (UTC, as
/// the API sends them); every label is rendered on the event clock
/// (Europe/Copenhagen) through [EventFormat], whatever the phone's zone.
@freezed
abstract class Session with _$Session implements Timed {
  const Session._();

  const factory Session({
    required String id,
    required SessionKind kind,
    required String title,
    required String who,
    required DateTime startsAt,
    required DateTime endsAt,
    required String loc,
    @Default(<String>[]) List<String> interests,
    /// Programme speaker ids — the person screen's speaker view looks up
    /// "her sessions" through these (2026-12-22).
    @Default(<String>[]) List<String> speakerIds,
    @Default('') String description,
    String? track,
    String? room,

    /// The published stage's own name ("Main Stage", "Data, Tech &
    /// Measurement"). Empty when the programme carries no stage record for
    /// this session, which is the only case where the UI falls back to the
    /// translated constants.
    @Default('') String stageName,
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
  /// `t` / `e` are `HH:MM` on [day] (midnight in the event zone, normally
  /// `event_config.eventDate`); `24:00` is the following midnight.
  factory Session.fromPrototypeJson(Map<String, Object?> j, {tz.TZDateTime? day}) {
    final anchor = day ?? EventDate.midnight;
    return Session(
      id: j['id']! as String,
      kind: SessionKind.fromPrototype(j['k']! as String),
      title: j['title']! as String,
      who: j['who']! as String,
      startsAt: EventDate.onDay(anchor, j['t']! as String),
      endsAt: EventDate.onDay(anchor, j['e']! as String),
      loc: j['loc']! as String,
      interests: ((j['int'] as List?) ?? const []).cast<String>(),
      description: (j['desc'] as String?) ?? '',
      track: j['tr'] as String?,
      room: j['room'] as String?,
      capacity: j['cap'] as int?,
      baseBooked: j['base'] as int?,
      poll: j['poll'] == null ? null : Poll.fromPrototypeJson(j['poll']! as Map<String, Object?>),
    );
  }

  /// API `ProgramSession`: `{id, kind, stageId, roomId, title{en,da}, description,
  /// who, startsAt, endsAt, speakerIds, interests, capacity, bookedCount,
  /// waitlistEnabled, bookingClosesAt, qaEnabled, mapLocation, updatedAt}`.
  /// Breakout stages carry the track slug; masterclass rooms come from
  /// `mapLocation` until `/rooms` exists. The stage's own name is kept on the
  /// session ([stageName]) so screens can show what the organiser published
  /// instead of the compiled-in "Main Stage, Hall A".
  factory Session.fromApiJson(
    Map<String, Object?> j, {
    required Map<String, StageInfo> stages,
    required Map<String, SpeakerInfo> speakers,
    String locale = 'en',
    int version = 0,
  }) {
    final stage = stages[j['stageId'] as String?];
    // The stage's own kind stands in when the session does not name one.
    final kind = switch (j['kind'] ?? stage?.kind) {
      'main' => SessionKind.main,
      'breakout' => SessionKind.breakout,
      'masterclass' => SessionKind.masterclass,
      _ => SessionKind.info,
    };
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
      startsAt: DateTime.parse(j['startsAt']! as String).toUtc(),
      endsAt: DateTime.parse(j['endsAt']! as String).toUtc(),
      loc: mapLocation?.isNotEmpty == true ? mapLocation! : (stage?.slug ?? ''),
      interests: ((j['interests'] as List?) ?? const []).cast<String>(),
      speakerIds: ids,
      description: localized(j['description'], locale),
      track: kind == SessionKind.breakout ? stage?.slug : null,
      room: kind == SessionKind.masterclass ? (mapLocation?.isNotEmpty == true ? mapLocation : stage?.name) : null,
      stageName: stage?.name ?? '',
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

  /// `"09:40"` on the event clock.
  String get startLabel => EventFormat.hhmm(startsAt);
  String get endLabel => EventFormat.hhmm(endsAt);
  String get timeRange => EventFormat.range(startsAt, endsAt);

  /// False for a session scheduled on another calendar day (event zone); the
  /// programme shows the date in the group header then.
  bool get isOnEventDay => EventDate.isOnEventDay(startsAt);

  bool get isMasterclass => kind == SessionKind.masterclass;
  bool get isBreak => kind == SessionKind.info;

  /// First name on the `who` line ("Karen Nelson-Field, Amplified Intelligence").
  String get speakerName => who.split(',').first.trim();

  String get speakerCompany {
    final parts = who.split(', ');
    return parts.length > 1 ? parts.sublist(1).join(', ') : '';
  }

  bool get speakerAnnounced => !RegExp('announced|^Panel|^Hosts').hasMatch(who);

  /// Slides / recording links may be shown once the session has ended **and**
  /// the organiser released them (`materialsReleasedAt` in the past, or unset).
  /// The end check used to be missing, so a link pasted into the admin before
  /// the talk appeared on the session screen while it was still running.
  bool materialsReleased(DateTime now) =>
      (slidesUrl != null || recordingUrl != null) &&
      !endsAt.isAfter(now) &&
      (materialsReleasedAt == null || !materialsReleasedAt!.isAfter(now));

  /// Only web links from the published programme are ever opened.
  static String? _httpsOnly(String? url) {
    final u = url == null ? null : Uri.tryParse(url.trim());
    return u != null && (u.scheme == 'https' || u.scheme == 'http') && u.host.isNotEmpty ? u.toString() : null;
  }
}
