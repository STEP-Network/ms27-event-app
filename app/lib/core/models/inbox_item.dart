import 'package:freezed_annotation/freezed_annotation.dart';

part 'inbox_item.freezed.dart';
part 'inbox_item.g.dart';

/// Inbox row kinds: the prototype's set plus the API's `meeting` / `system`.
enum InboxKind {
  @JsonValue('org')
  organiser,
  @JsonValue('crit')
  critical,
  @JsonValue('seat')
  seat,
  @JsonValue('ok')
  accepted,
  @JsonValue('remind')
  reminder,
  @JsonValue('rate')
  rate,
  @JsonValue('lead')
  lead,
  @JsonValue('chat')
  chat,
  @JsonValue('req')
  request,
  @JsonValue('spon')
  sponsored,
  @JsonValue('stamp')
  stamp,
  @JsonValue('dma')
  award,
  @JsonValue('meeting')
  meeting,
  @JsonValue('system')
  system,
  @JsonValue('nps')
  nps;

  static InboxKind fromPrototype(String k) =>
      InboxKind.values.firstWhere((v) => _proto[v] == k, orElse: () => InboxKind.organiser);

  /// API `kind` enum: org, critical, sponsored, meeting, seat, lead, rating, chat,
  /// system (+ `nps` for the end-of-day prompt).
  static InboxKind fromApi(String? k) => switch (k) {
    'critical' => InboxKind.critical,
    'sponsored' => InboxKind.sponsored,
    'meeting' => InboxKind.meeting,
    'seat' => InboxKind.seat,
    'lead' => InboxKind.lead,
    'rating' => InboxKind.rate,
    'chat' => InboxKind.chat,
    'system' => InboxKind.system,
    'nps' => InboxKind.nps,
    _ => InboxKind.organiser,
  };

  String get apiName => switch (this) {
    InboxKind.critical => 'critical',
    InboxKind.sponsored => 'sponsored',
    InboxKind.meeting || InboxKind.request || InboxKind.accepted => 'meeting',
    InboxKind.seat => 'seat',
    InboxKind.lead => 'lead',
    InboxKind.rate => 'rating',
    InboxKind.chat => 'chat',
    InboxKind.system => 'system',
    InboxKind.nps => 'nps',
    _ => 'org',
  };

  /// Any meeting-related row (request, accepted, generic).
  bool get isMeeting => this == InboxKind.meeting || this == InboxKind.request || this == InboxKind.accepted;

  static const _proto = {
    InboxKind.organiser: 'org',
    InboxKind.critical: 'crit',
    InboxKind.seat: 'seat',
    InboxKind.accepted: 'ok',
    InboxKind.reminder: 'remind',
    InboxKind.rate: 'rate',
    InboxKind.lead: 'lead',
    InboxKind.chat: 'chat',
    InboxKind.request: 'req',
    InboxKind.sponsored: 'spon',
    InboxKind.stamp: 'stamp',
    InboxKind.award: 'dma',
    InboxKind.nps: 'nps',
  };
}

/// One inbox row. [sessionId] / [personId] are parsed out of [deepLink] for API
/// rows and set directly by the prototype fixtures. [atLabel] is empty for API
/// rows; the UI formats [createdAt] then.
@freezed
abstract class InboxItem with _$InboxItem {
  const InboxItem._();

  const factory InboxItem({
    required String id,
    required InboxKind kind,
    required String title,
    required String body,
    required DateTime createdAt,
    @Default('') String atLabel,
    @Default(false) bool read,
    String? sessionId,
    String? personId,
    String? sponsor,
    String? deepLink,
    String? pushId,
  }) = _InboxItem;

  factory InboxItem.fromJson(Map<String, Object?> json) => _$InboxItemFromJson(json);

  /// `{id, kind, title, body, at, link?, pid?, sponsor?}`.
  factory InboxItem.fromPrototypeJson(Map<String, Object?> j, {required DateTime createdAt, bool read = false}) =>
      InboxItem(
        id: j['id']! as String,
        kind: InboxKind.fromPrototype(j['kind']! as String),
        title: j['title']! as String,
        body: j['body']! as String,
        atLabel: (j['at'] as String?) ?? '',
        createdAt: createdAt,
        read: read,
        sessionId: j['link'] as String?,
        personId: j['pid'] as String?,
        sponsor: j['sponsor'] as String?,
      );

  /// API `InboxItem`: `{id, kind, title, body, deepLink, pushId, readAt, createdAt}`.
  /// The optional `sponsor` rides along for sponsored rows (mock + future API).
  factory InboxItem.fromApiJson(Map<String, Object?> j) {
    final link = j['deepLink'] as String?;
    final uri = link == null ? null : Uri.tryParse(link);
    final seg = uri == null ? const <String>[] : [if (uri.host.isNotEmpty) uri.host, ...uri.pathSegments];
    String? after(String key) {
      final i = seg.indexOf(key);
      return i >= 0 && i + 1 < seg.length ? seg[i + 1] : null;
    }
    return InboxItem(
      id: j['id']! as String,
      kind: InboxKind.fromApi(j['kind'] as String?),
      title: (j['title'] as String?) ?? '',
      body: (j['body'] as String?) ?? '',
      createdAt: DateTime.tryParse((j['createdAt'] as String?) ?? '') ?? DateTime.now(),
      read: j['readAt'] != null,
      sessionId: after('session'),
      personId: after('person') ?? after('chat'),
      sponsor: j['sponsor'] as String?,
      deepLink: link,
      pushId: j['pushId'] as String?,
    );
  }

  Map<String, Object?> toApiJson() => {
    'id': id,
    'kind': kind.apiName,
    'title': title,
    'body': body,
    'deepLink': deepLink,
    'pushId': pushId,
    'readAt': read ? createdAt.toUtc().toIso8601String() : null,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'sponsor': ?sponsor,
  };
}
