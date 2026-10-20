import '../deeplinks/payload_router.dart';
import '../models/models.dart';

/// A push as the app sees it, whatever carried it (APNs on iOS, FCM on
/// Android, the mock server's scripted pushes in mock builds).
class IncomingPush {
  const IncomingPush({
    required this.item,
    this.banner = true,
    this.source = 'MS27',
    this.titleOverride,
    this.bodyOverride,
    this.type,
    this.pushId,
  });

  /// The server's data payload `{type, pushId, inboxId, deepLink, v: "1"}`
  /// plus the alert's [title] / [body]. The row is provisional: `inboxId` is
  /// the server's inbox row id, so the next inbox refresh upserts the same row;
  /// without one the id is `push:<pushId>`. [deepLink] is kept only when
  /// [PayloadRouter] accepts it, so a payload can never steer the app elsewhere.
  factory IncomingPush.fromData(Map<Object?, Object?> data, {String? title, String? body, DateTime? now, bool banner = true}) {
    String? str(String key) {
      final v = data[key];
      return v is String && v.isNotEmpty ? v : null;
    }

    final type = str('type');
    final pushId = str('pushId');
    final inboxId = str('inboxId');
    final rawLink = str('deepLink');
    final link = rawLink != null && PayloadRouter.resolveLink(rawLink) != null ? rawLink : null;
    final item = InboxItem.fromApiJson({
      'id': inboxId ?? 'push:${pushId ?? DateTime.now().microsecondsSinceEpoch}',
      'kind': kindFor(type).apiName,
      'title': title ?? '',
      'body': body ?? '',
      'deepLink': link,
      'pushId': pushId,
      'createdAt': (now ?? DateTime.now()).toUtc().toIso8601String(),
    }).copyWith(kind: kindFor(type));
    return IncomingPush(item: item, banner: banner, type: type, pushId: pushId);
  }

  final InboxItem item;
  final bool banner;
  final String source;
  final String? titleOverride;
  final String? bodyOverride;

  /// The payload `type`: a category (= Android channel = prefs key) for
  /// transactional pushes, otherwise the kind (`nps`, `content_changed`, …).
  final String? type;
  final String? pushId;

  String get title => titleOverride ?? item.title;
  String get body => bodyOverride ?? item.body;

  /// Set for pushes that carry no user-visible row of their own:
  /// `content_changed` (sync tick, Android only) and `session_revoked`
  /// (local sign-out). Null for everything else.
  String? get silentType => switch (type) {
    'content_changed' || 'session_revoked' => type,
    _ => null,
  };

  /// Payload `type` → inbox kind. Channel names, API kind names and the
  /// prototype's short names are all accepted; unknown types read as organiser.
  static InboxKind kindFor(String? type) => switch (type) {
    'meetings' || 'meeting' => InboxKind.meeting,
    'chat' => InboxKind.chat,
    'reminders' || 'reminder' => InboxKind.reminder,
    'broadcasts' || 'broadcast' || 'org' || 'organiser' => InboxKind.organiser,
    'sponsored' => InboxKind.sponsored,
    'rating_prompts' || 'rating' || 'rate' => InboxKind.rate,
    'system' || 'session_revoked' || 'content_changed' => InboxKind.system,
    'critical' => InboxKind.critical,
    'nps' => InboxKind.nps,
    'seat' => InboxKind.seat,
    'lead' => InboxKind.lead,
    _ => InboxKind.organiser,
  };
}
