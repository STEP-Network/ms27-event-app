import 'package:freezed_annotation/freezed_annotation.dart';

part 'inbox_item.freezed.dart';
part 'inbox_item.g.dart';

/// Prototype inbox `kind` values.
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
  award;

  static InboxKind fromPrototype(String k) =>
      InboxKind.values.firstWhere((v) => _proto[v] == k, orElse: () => InboxKind.organiser);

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
  };
}

@freezed
abstract class InboxItem with _$InboxItem {
  const factory InboxItem({
    required String id,
    required InboxKind kind,
    required String title,
    required String body,
    required String atLabel,
    required DateTime createdAt,
    @Default(false) bool read,
    String? sessionId,
    String? personId,
    String? sponsor,
    String? deepLink,
  }) = _InboxItem;

  factory InboxItem.fromJson(Map<String, Object?> json) => _$InboxItemFromJson(json);

  /// `{id, kind, title, body, at, link?, pid?, sponsor?}`.
  factory InboxItem.fromPrototypeJson(Map<String, Object?> j, {required DateTime createdAt, bool read = false}) =>
      InboxItem(
        id: j['id']! as String,
        kind: InboxKind.fromPrototype(j['kind']! as String),
        title: j['title']! as String,
        body: j['body']! as String,
        atLabel: j['at']! as String,
        createdAt: createdAt,
        read: read,
        sessionId: j['link'] as String?,
        personId: j['pid'] as String?,
        sponsor: j['sponsor'] as String?,
      );
}
