import 'dart:async';
import 'dart:io' show Platform;
import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../app/l10n/app_localizations.dart';
import '../../app/l10n/locale_setting.dart';
import '../../app/router.dart';
import '../../features/agenda/presentation/day_providers.dart';
import '../../features/profile/data/cached_profile_repository.dart';
import '../clock/clock_providers.dart';
import '../db/app_database.dart';
import '../deeplinks/payload_router.dart';
import '../logic/event_format.dart';
import '../logic/reminders.dart';
import '../models/models.dart';
import '../widgets/ms_overlays.dart';
import 'reminder_copy.dart';

part 'reminder_scheduler.g.dart';

const reminderChannelId = 'reminders';

/// Local reminders 10 min (event_config `reminderLeadMin`) before each My day
/// item: reschedules on every change of the day items / reminders pref with
/// stable ids, body = location, payload = `ms27://more/map?loc=…`. Permission is
/// asked after onboarding, never at launch. When a reminder is due while the app
/// is in the foreground an inbox row is written as well — and a banner only
/// when the OS notification could not be scheduled, so one reminder produces
/// one artefact.
class ReminderScheduler {
  ReminderScheduler(this._ref, {FlutterLocalNotificationsPlugin? plugin}) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final Ref _ref;
  final FlutterLocalNotificationsPlugin _plugin;
  final Map<int, ReminderPlan> _current = {};

  /// Ids the OS accepted a notification for. Those present themselves, so the
  /// in-app banner would be a second copy of the same reminder.
  final Set<int> _scheduled = {};
  Timer? _foreground;
  bool _initialised = false;
  bool _exact = false;

  /// Integration tests turn this off: the OS permission alert cannot be
  /// dismissed from a test and would sit over every screenshot.
  bool promptEnabled = true;

  AppDatabase get _db => _ref.read(appDatabaseProvider);

  Future<void> init() async {
    if (_initialised) return;
    _initialised = true;
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(requestAlertPermission: false, requestBadgePermission: false, requestSoundPermission: false),
        ),
        onDidReceiveNotificationResponse: (r) => _open(r.payload),
      );
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      _exact = await android?.canScheduleExactNotifications() ?? false;
      final launch = await _plugin.getNotificationAppLaunchDetails();
      if (launch?.didNotificationLaunchApp == true) _open(launch!.notificationResponse?.payload);
      for (final p in await _plugin.pendingNotificationRequests()) {
        // Times are not readable back; re-schedule everything once per launch.
        await _plugin.cancel(id: p.id);
      }
    } catch (e) {
      debugPrint('local notifications unavailable: $e');
    }
    _ref.listen(dayItemsProvider, (_, _) => unawaited(reschedule()), fireImmediately: true);
    _ref.listen(profileProvider, (prev, next) {
      if (prev?.value?.remindersOn != next.value?.remindersOn) unawaited(reschedule());
    });
  }

  /// POST_NOTIFICATIONS (Android 13+) / alert+badge+sound (iOS), asked from
  /// the setup screen while it is still on top.
  ///
  /// `null` means no prompt was shown at all — a drive sets [promptEnabled] to
  /// false — and must never be read as a refusal, or an automated run would
  /// quietly switch the attendee's reminders off (2026-11-24).
  Future<bool?> requestPermission() async {
    if (!promptEnabled) return null;
    try {
      if (Platform.isIOS) {
        return await _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(alert: true, badge: true, sound: true) ?? false;
      }
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      final ok = await android?.requestNotificationsPermission() ?? false;
      _exact = await android?.canScheduleExactNotifications() ?? false;
      return ok;
    } catch (e) {
      debugPrint('notification permission request failed: $e');
      return false;
    } finally {
      unawaited(reschedule());
    }
  }

  Duration get _lead => Duration(minutes: _ref.read(eventConfigProvider).reminderLeadMin);

  AppLocalizations get _l10n => lookupAppLocalizations(Locale(_ref.read(uiLanguageCodeProvider)));

  List<ReminderPlan> _desired() {
    final enabled = _ref.read(profileProvider).value?.remindersOn ?? true;
    final leadMin = _lead.inMinutes;
    return planReminders(
      items: _ref.read(dayItemsProvider),
      now: _ref.read(eventClockProvider).now(),
      enabled: enabled,
      lead: _lead,
      title: (i) => ReminderCopy.title(_l10n, leadMin, i),
      body: ReminderCopy.body,
      payload: ReminderCopy.payload,
    );
  }

  Future<void> reschedule() async {
    final desired = _desired();
    final diff = diffReminders({for (final e in _current.entries) e.key: e.value.at}, desired);
    for (final id in diff.cancel) {
      _current.remove(id);
      _scheduled.remove(id);
      try {
        await _plugin.cancel(id: id);
      } catch (e) {
        debugPrint('cancel reminder $id failed: $e');
      }
    }
    for (final p in diff.schedule) {
      _current[p.id] = p;
      try {
        await _plugin.zonedSchedule(
          id: p.id,
          title: p.title,
          body: p.body,
          payload: p.payload,
          scheduledDate: tz.TZDateTime.from(p.at, _ref.read(eventConfigProvider).location),
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              reminderChannelId,
              _l10n.reminderChannelName,
              channelDescription: _l10n.reminderChannelDescription,
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: const DarwinNotificationDetails(presentAlert: true, presentSound: true, presentBanner: true),
          ),
          androidScheduleMode: _exact ? AndroidScheduleMode.exactAllowWhileIdle : AndroidScheduleMode.inexactAllowWhileIdle,
        );
        _scheduled.add(p.id);
      } catch (e) {
        _scheduled.remove(p.id);
        debugPrint('schedule reminder ${p.itemId} failed: $e');
      }
    }
    _armForeground();
  }

  /// While the app is open, mirror the next reminder into the inbox + banner.
  void _armForeground() {
    _foreground?.cancel();
    final now = _ref.read(eventClockProvider).now();
    final next = _current.values.where((p) => p.at.isAfter(now)).fold<ReminderPlan?>(null, (a, b) => a == null || b.at.isBefore(a.at) ? b : a);
    if (next == null) return;
    _foreground = Timer(next.at.difference(now), () => unawaited(fire(next)));
  }

  /// Foreground delivery: an inbox row (idempotent id), plus a banner only
  /// when no OS notification is going to present this reminder.
  Future<void> fire(ReminderPlan p) async {
    final now = _ref.read(eventClockProvider).now();
    final item = InboxItem(
      id: 'rem-${p.id}',
      kind: InboxKind.reminder,
      title: p.title,
      body: p.body,
      atLabel: EventFormat.hhmm(now),
      createdAt: now,
      deepLink: p.payload,
    );
    await _db.inboxDao.insert(item);
    if (!_scheduled.remove(p.id)) {
      _ref.read(bannerControllerProvider.notifier).show(p.title, p.body, onTap: () => _open(p.payload));
    }
    _current.remove(p.id);
    _armForeground();
  }

  void _open(String? payload) {
    final path = payload == null ? null : PayloadRouter.resolveLink(payload);
    if (path != null) _ref.read(routerProvider).go(path);
  }

  void dispose() => _foreground?.cancel();
}

@Riverpod(keepAlive: true)
ReminderScheduler reminderScheduler(Ref ref) {
  final s = ReminderScheduler(ref);
  ref.onDispose(s.dispose);
  return s;
}

/// Deep links from a tapped inbox row.
extension InboxItemLink on InboxItem {
  String? get resolvedLink => deepLink == null ? null : PayloadRouter.resolveLink(deepLink!);
}
