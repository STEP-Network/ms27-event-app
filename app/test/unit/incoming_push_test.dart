import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/push/incoming_push.dart';

/// `IncomingPush.fromData`: the server's `{type, pushId, inboxId, deepLink, v}`
/// data payload + alert title/body → a provisional inbox row.
void main() {
  final at = DateTime.utc(2027, 1, 28, 9, 30);

  test('inbox id wins so the next refresh upserts the same row', () {
    final p = IncomingPush.fromData(
      {'type': 'meetings', 'pushId': 'push-1', 'inboxId': 'inbox-9', 'deepLink': 'ms27://meet/person/p2', 'v': '1'},
      title: 'Meeting accepted',
      body: 'Jonas accepted 11:15',
      now: at,
    );
    expect(p.item.id, 'inbox-9');
    expect(p.item.kind, InboxKind.meeting);
    expect(p.item.title, 'Meeting accepted');
    expect(p.item.body, 'Jonas accepted 11:15');
    expect(p.item.deepLink, 'ms27://meet/person/p2');
    expect(p.item.personId, 'p2');
    expect(p.item.pushId, 'push-1');
    expect(p.item.createdAt, at);
    expect(p.item.read, isFalse);
    expect(p.banner, isTrue);
    expect(p.silentType, isNull);
  });

  test('without an inbox id the row is keyed by the push id', () {
    final p = IncomingPush.fromData({'type': 'sponsored', 'pushId': 'push-2'}, title: 't', body: 'b', now: at);
    expect(p.item.id, 'push:push-2');
    expect(p.item.kind, InboxKind.sponsored);
    expect(p.pushId, 'push-2');
  });

  test('deep links outside the allow-list are dropped', () {
    final p = IncomingPush.fromData({'type': 'chat', 'pushId': 'x', 'deepLink': 'https://evil.example/phish'}, title: 't', body: 'b');
    expect(p.item.deepLink, isNull);
    final ok = IncomingPush.fromData({'type': 'chat', 'pushId': 'x', 'deepLink': 'ms27://meet/chat/m1'}, title: 't', body: 'b');
    expect(ok.item.deepLink, 'ms27://meet/chat/m1');
    expect(ok.item.personId, 'm1');
  });

  test('silent types are flagged and never need title/body', () {
    expect(IncomingPush.fromData({'type': 'content_changed', 'v': '1'}).silentType, 'content_changed');
    expect(IncomingPush.fromData({'type': 'session_revoked', 'pushId': 'p'}, title: 'Signed in elsewhere').silentType, 'session_revoked');
    expect(IncomingPush.fromData({'type': 'system'}, title: 't').silentType, isNull);
  });

  test('type → kind covers channels, API kinds and unknowns', () {
    expect(IncomingPush.kindFor('meetings'), InboxKind.meeting);
    expect(IncomingPush.kindFor('chat'), InboxKind.chat);
    expect(IncomingPush.kindFor('reminders'), InboxKind.reminder);
    expect(IncomingPush.kindFor('broadcasts'), InboxKind.organiser);
    expect(IncomingPush.kindFor('sponsored'), InboxKind.sponsored);
    expect(IncomingPush.kindFor('rating_prompts'), InboxKind.rate);
    expect(IncomingPush.kindFor('system'), InboxKind.system);
    expect(IncomingPush.kindFor('critical'), InboxKind.critical);
    expect(IncomingPush.kindFor('nps'), InboxKind.nps);
    expect(IncomingPush.kindFor('whatever'), InboxKind.organiser);
    expect(IncomingPush.kindFor(null), InboxKind.organiser);
  });

  test('non-string and empty values are ignored', () {
    final p = IncomingPush.fromData({'type': 42, 'pushId': '', 'inboxId': null, 'deepLink': ''}, title: 't', body: 'b');
    expect(p.type, isNull);
    expect(p.pushId, isNull);
    expect(p.item.id, startsWith('push:'));
    expect(p.item.deepLink, isNull);
    expect(p.item.kind, InboxKind.organiser);
  });
}
