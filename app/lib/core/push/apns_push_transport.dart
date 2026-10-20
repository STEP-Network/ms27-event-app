import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'incoming_push.dart';
import 'push_transport.dart';

/// iOS: APNs directly, no Firebase. `AppDelegate.swift` owns the native side —
/// `registerForRemoteNotifications`, the hex device token, and the
/// `UNUserNotificationCenter` callbacks for remote pushes (local reminders stay
/// with flutter_local_notifications). Events `{event, token?, data?, title?,
/// body?, message?}`: `token`, `token_error` (simulator, no capability),
/// `foreground`, `background`, `opened`. A tap that launched the app is read
/// back with `getInitialNotification` on [activate].
class ApnsPushTransport implements PushTransport {
  ApnsPushTransport({MethodChannel? channel, EventChannel? events})
      : _channel = channel ?? const MethodChannel(methodChannelName),
        _events = events ?? const EventChannel(eventChannelName);

  static const methodChannelName = 'dk.stepnetwork.ms27/apns';
  static const eventChannelName = 'dk.stepnetwork.ms27/apns/events';

  final MethodChannel _channel;
  final EventChannel _events;
  final _tokens = StreamController<String>.broadcast();
  final _foreground = StreamController<IncomingPush>.broadcast();
  final _opened = StreamController<IncomingPush>.broadcast();
  StreamSubscription<Object?>? _sub;
  String? _token;
  bool _initialRead = false;

  @override
  String get provider => 'apns';

  @override
  Stream<String> get tokenRefreshes => _tokens.stream;

  @override
  Stream<IncomingPush> get foreground => _foreground.stream;

  @override
  Stream<IncomingPush> get opened => _opened.stream;

  void _listen() {
    _sub ??= _events.receiveBroadcastStream().listen(_onEvent, onError: (Object e) => debugPrint('apns events: $e'));
  }

  @override
  Future<void> activate() async {
    _listen();
    try {
      await _channel.invokeMethod<void>('register');
    } catch (e) {
      debugPrint('apns register failed: $e');
    }
    if (_initialRead) return;
    _initialRead = true;
    try {
      final launch = await _channel.invokeMethod<Map<Object?, Object?>>('getInitialNotification');
      if (launch != null) _opened.add(_toPush(launch));
    } catch (e) {
      debugPrint('apns initial notification failed: $e');
    }
  }

  @override
  Future<String?> token() async {
    _listen();
    if (_token != null) return _token;
    try {
      final t = await _channel.invokeMethod<String>('getToken');
      if (t != null && t.isNotEmpty) _token = t;
    } catch (e) {
      debugPrint('apns token failed: $e');
    }
    return _token;
  }

  void _onEvent(Object? event) {
    if (event is! Map) return;
    switch (event['event']) {
      case 'token':
        final t = event['token'];
        if (t is String && t.isNotEmpty && t != _token) {
          _token = t;
          _tokens.add(t);
        }
      case 'token_error':
        // Simulator or missing capability: stay token-less, nothing is registered.
        debugPrint('apns registration failed: ${event['message']}');
      case 'foreground':
        _foreground.add(_toPush(event));
      case 'background':
        _foreground.add(_toPush(event, banner: false));
      case 'opened':
        _opened.add(_toPush(event));
    }
  }

  static IncomingPush _toPush(Map<Object?, Object?> e, {bool banner = true}) {
    final data = e['data'];
    return IncomingPush.fromData(
      data is Map ? data : const <Object?, Object?>{},
      title: e['title'] as String?,
      body: e['body'] as String?,
      banner: banner,
    );
  }

  Future<void> dispose() async {
    await _sub?.cancel();
    await Future.wait([_tokens.close(), _foreground.close(), _opened.close()]);
  }
}
