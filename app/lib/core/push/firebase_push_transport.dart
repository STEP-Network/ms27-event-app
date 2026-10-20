import 'dart:async';
import 'dart:ui' show Locale;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../app/l10n/app_localizations.dart';
import '../../app/l10n/locale_setting.dart';
import '../notifications/reminder_scheduler.dart' show reminderChannelId;
import 'incoming_push.dart';
import 'push_transport.dart';

/// Android: FCM. Firebase is initialised from [Env.firebaseAndroid] (dart-defines,
/// no `google-services.json`); without it the transport behaves like
/// [LocalPushTransport]. [activate] creates the notification channels — one per
/// push category, so the server's `type` is the channel id and the prefs key —
/// with localised names. Pushes with a notification block are drawn by the
/// system while the app is in the background and reach Dart on tap
/// (`onMessageOpenedApp` / `getInitialMessage`); in the foreground `onMessage`
/// feeds the in-app banner. Data-only pushes (`content_changed`) are only seen
/// while the app runs — no background isolate handler is registered, so a
/// `content_changed` that arrives while the process is dead is simply dropped
/// and the sync engine catches up on the next resume. `session_revoked` is sent
/// as a visible alert precisely so it does not depend on that.
///
/// Nothing here runs on iOS: `pushTransportProvider` only builds this on
/// Android, and `FirebaseAppDelegateProxyEnabled=false` in `Info.plist` keeps
/// the linked-but-unconfigured iOS plugin away from the APNs delegate.
class FirebasePushTransport implements PushTransport {
  FirebasePushTransport(this._ref, {FirebaseAndroidConfig? config, FlutterLocalNotificationsPlugin? plugin})
      : _config = config ?? Env.firebaseAndroid,
        _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  /// Channel id → importance. The ids are the server's push categories (the
  /// payload `type`, which is also the mute-prefs key), so a broadcast lands in
  /// `broadcasts` and a sponsored push in `sponsored` without any mapping.
  /// `reminders` is deliberately the same id `ReminderScheduler` already posts
  /// local reminders to — naming it here only gives that channel a localised
  /// name and description.
  static const channels = <String, Importance>{
    'meetings': Importance.high,
    'chat': Importance.high,
    reminderChannelId: Importance.high,
    'broadcasts': Importance.defaultImportance,
    'sponsored': Importance.low,
    'rating_prompts': Importance.defaultImportance,
    'system': Importance.high,
  };

  final Ref _ref;
  final FirebaseAndroidConfig? _config;
  final FlutterLocalNotificationsPlugin _plugin;
  final _tokens = StreamController<String>.broadcast();
  final _foreground = StreamController<IncomingPush>.broadcast();
  final _opened = StreamController<IncomingPush>.broadcast();
  final _subs = <StreamSubscription<Object?>>[];
  Future<void>? _init;
  bool _channelsWatched = false;

  @override
  String get provider => 'fcm';

  @override
  Stream<String> get tokenRefreshes => _tokens.stream;

  @override
  Stream<IncomingPush> get foreground => _foreground.stream;

  @override
  Stream<IncomingPush> get opened => _opened.stream;

  Future<bool> _ensureInit() async {
    final cfg = _config;
    if (cfg == null) return false;
    try {
      await (_init ??= _start(cfg));
      return true;
    } catch (e) {
      debugPrint('firebase init failed: $e');
      _init = null;
      return false;
    }
  }

  Future<void> _start(FirebaseAndroidConfig cfg) async {
    try {
      await Firebase.initializeApp(
        options: FirebaseOptions(apiKey: cfg.apiKey, appId: cfg.appId, messagingSenderId: cfg.senderId, projectId: cfg.projectId),
      );
    } on FirebaseException catch (e) {
      // Hot restart: the native app survives the Dart isolate.
      if (e.code != 'duplicate-app') rethrow;
    }
    final messaging = FirebaseMessaging.instance;
    _subs.addAll([
      // firebase_messaging 17 deprecates onTokenRefresh/getToken in favour of
      // register() + onRegistered, but those emit the Firebase *installation id*
      // (FID), a different identifier from the FCM registration token. The API
      // sends through firebase-admin's `token:` field, which only accepts a
      // registration token, so the deprecated pair is the correct one here
      // (2026-10-20). Revisit if firebase-admin grows FID direct-send.
      // ignore: deprecated_member_use
      messaging.onTokenRefresh.listen(_tokens.add),
      FirebaseMessaging.onMessage.listen((m) => _foreground.add(_toPush(m))),
      FirebaseMessaging.onMessageOpenedApp.listen((m) => _opened.add(_toPush(m))),
    ]);
    final initial = await messaging.getInitialMessage();
    if (initial != null) _opened.add(_toPush(initial));
  }

  @override
  Future<void> activate() async {
    if (!await _ensureInit()) return;
    await _createChannels();
    if (!_channelsWatched) {
      _channelsWatched = true;
      // Channel names follow the UI language.
      _ref.listen(uiLanguageCodeProvider, (prev, next) {
        if (prev != next) unawaited(_createChannels());
      });
    }
  }

  @override
  Future<String?> token() async {
    if (!await _ensureInit()) return null;
    try {
      // The FCM registration token, not the installation id — see `_start`.
      // ignore: deprecated_member_use
      final t = await FirebaseMessaging.instance.getToken();
      return t == null || t.isEmpty ? null : t;
    } catch (e) {
      debugPrint('fcm token failed: $e');
      return null;
    }
  }

  Future<void> _createChannels() async {
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;
    final l10n = lookupAppLocalizations(Locale(_ref.read(uiLanguageCodeProvider)));
    for (final e in channels.entries) {
      final (name, description) = _copy(l10n, e.key);
      try {
        await android.createNotificationChannel(AndroidNotificationChannel(e.key, name, description: description, importance: e.value));
      } catch (err) {
        debugPrint('channel ${e.key} failed: $err');
      }
    }
  }

  static (String, String) _copy(AppLocalizations l10n, String id) => switch (id) {
    'meetings' => (l10n.pushChannelMeetingsName, l10n.pushChannelMeetingsDescription),
    'chat' => (l10n.pushChannelChatName, l10n.pushChannelChatDescription),
    'reminders' => (l10n.reminderChannelName, l10n.reminderChannelDescription),
    'broadcasts' => (l10n.pushChannelBroadcastsName, l10n.pushChannelBroadcastsDescription),
    'sponsored' => (l10n.pushChannelSponsoredName, l10n.pushChannelSponsoredDescription),
    'rating_prompts' => (l10n.pushChannelRatingPromptsName, l10n.pushChannelRatingPromptsDescription),
    _ => (l10n.pushChannelSystemName, l10n.pushChannelSystemDescription),
  };

  static IncomingPush _toPush(RemoteMessage m) =>
      IncomingPush.fromData(m.data, title: m.notification?.title, body: m.notification?.body, banner: m.notification != null);

  Future<void> dispose() async {
    for (final s in _subs) {
      await s.cancel();
    }
    await Future.wait([_tokens.close(), _foreground.close(), _opened.close()]);
  }
}
