import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/push/apns_push_transport.dart';
import 'package:ms27_app/core/push/incoming_push.dart';

/// [ApnsPushTransport] over mocked method / event channels: the native side's
/// token (or its absence on the simulator), register, launch payload, and the
/// foreground / background / opened events.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const methods = MethodChannel(ApnsPushTransport.methodChannelName);
  const events = EventChannel(ApnsPushTransport.eventChannelName);

  late List<String> calls;
  late String? nativeToken;
  late Map<Object?, Object?>? launch;
  late Completer<MockStreamHandlerEventSink> sink;
  late ApnsPushTransport transport;

  setUp(() {
    calls = [];
    nativeToken = null;
    launch = null;
    sink = Completer();
    messenger.setMockMethodCallHandler(methods, (call) async {
      calls.add(call.method);
      return switch (call.method) {
        'getToken' => nativeToken,
        'register' => null,
        'getInitialNotification' => launch,
        _ => throw MissingPluginException(call.method),
      };
    });
    messenger.setMockStreamHandler(events, MockStreamHandler.inline(onListen: (_, s) => sink.complete(s)));
    transport = ApnsPushTransport();
  });
  tearDown(() async {
    await transport.dispose();
    messenger.setMockMethodCallHandler(methods, null);
    messenger.setMockStreamHandler(events, null);
  });

  test('provider is apns and token() is null until the native side has one', () async {
    expect(transport.provider, 'apns');
    expect(await transport.token(), isNull);
    nativeToken = 'ab' * 32;
    expect(await transport.token(), 'ab' * 32);
    expect(calls.where((c) => c == 'getToken'), hasLength(2));
  });

  test('activate registers once per call and reads the launch payload once', () async {
    await transport.activate();
    await transport.activate();
    expect(calls.where((c) => c == 'register'), hasLength(2));
    expect(calls.where((c) => c == 'getInitialNotification'), hasLength(1));
  });

  test('a token event surfaces on tokenRefreshes and is cached', () async {
    final first = transport.tokenRefreshes.first;
    await transport.activate();
    final s = await sink.future;
    s.success({'event': 'token', 'token': 'cafe' * 16});
    expect(await first, 'cafe' * 16);
    expect(await transport.token(), 'cafe' * 16);
    // The same token again is not a refresh.
    var refreshes = 0;
    final sub = transport.tokenRefreshes.listen((_) => refreshes++);
    s.success({'event': 'token', 'token': 'cafe' * 16});
    await Future<void>.delayed(Duration.zero);
    expect(refreshes, 0);
    await sub.cancel();
  });

  test('token_error (simulator) leaves the transport token-less', () async {
    await transport.activate();
    (await sink.future).success({'event': 'token_error', 'message': 'no aps-environment'});
    await Future<void>.delayed(Duration.zero);
    expect(await transport.token(), isNull);
  });

  test('foreground / background / opened events become IncomingPush', () async {
    final fg = <IncomingPush>[];
    final op = <IncomingPush>[];
    transport.foreground.listen(fg.add);
    transport.opened.listen(op.add);
    await transport.activate();
    final s = await sink.future;
    s.success({
      'event': 'foreground',
      'data': {'type': 'chat', 'pushId': 'p1', 'inboxId': 'i1', 'deepLink': 'ms27://meet/chat/m1', 'v': '1'},
      'title': 'Jonas',
      'body': 'See you at 11',
    });
    s.success({'event': 'background', 'data': {'type': 'content_changed', 'v': '1'}});
    s.success({'event': 'opened', 'data': {'type': 'meetings', 'pushId': 'p2', 'deepLink': 'ms27://meet/person/p2'}, 'title': 'Accepted', 'body': 'b'});
    s.success({'event': 'unknown'});
    s.success('not a map');
    await Future<void>.delayed(Duration.zero);
    expect(fg, hasLength(2));
    final chat = fg.first;
    expect(chat.item.id, 'i1');
    expect(chat.item.kind, InboxKind.chat);
    expect(chat.title, 'Jonas');
    expect(chat.banner, isTrue);
    final silent = fg.last;
    expect(silent.silentType, 'content_changed');
    expect(silent.banner, isFalse);
    expect(op, hasLength(1));
    expect(op.single.item.deepLink, 'ms27://meet/person/p2');
  });

  test('the launch payload is delivered on opened', () async {
    launch = {'event': 'opened', 'data': {'type': 'sponsored', 'pushId': 'p9'}, 'title': 'Partner', 'body': 'Visit stand 4'};
    final opened = transport.opened.first;
    await transport.activate();
    final p = await opened;
    expect(p.item.id, 'push:p9');
    expect(p.item.kind, InboxKind.sponsored);
    expect(p.title, 'Partner');
  });

  test('a missing native side (no plugin) is survived', () async {
    messenger.setMockMethodCallHandler(methods, null);
    await transport.activate();
    expect(await transport.token(), isNull);
  });
}
