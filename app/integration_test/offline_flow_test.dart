import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ms27_app/app/app.dart';
import 'package:ms27_app/app/bootstrap.dart';
import 'package:ms27_app/app/l10n/app_localizations.dart';
import 'package:ms27_app/app/router.dart';
import 'package:ms27_app/core/clock/clock_providers.dart';
import 'package:ms27_app/core/clock/event_clock.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/notifications/reminder_scheduler.dart';
import 'package:ms27_app/core/sync/sync_engine.dart';
import 'package:ms27_app/core/sync/sync_status.dart';
import 'package:ms27_app/core/widgets/ms_avatar.dart';
import 'package:ms27_app/core/widgets/ms_button.dart';
import 'package:ms27_app/core/widgets/ms_chip.dart';
import 'package:ms27_app/features/agenda/data/cached_agenda_repository.dart';
import 'package:ms27_app/features/agenda/presentation/my_day_screen.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/info/presentation/practical_info_screen.dart';
import 'package:ms27_app/features/meet/presentation/meet_screen.dart';
import 'package:ms27_app/features/meet/presentation/meeting_request_sheet.dart';
import 'package:ms27_app/features/meet/presentation/person_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/code_input.dart';
import 'package:ms27_app/features/onboarding/presentation/consent_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';
import 'package:ms27_app/features/program/presentation/program_cards.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
import 'package:ms27_app/features/program/presentation/session_screen.dart';
import 'package:ms27_app/features/ratings/presentation/rate_sheet.dart';
import 'package:ms27_app/features/ticket/presentation/ticket_screen.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// Offline matrix (spec §10): warm cache → network gone → the ticket QR,
/// programme, My day and practical info still render (with the offline chip) →
/// add + book + rate + meeting request while offline queue in the outbox →
/// network back → the outbox drains in priority/FIFO order, each write reaches
/// the server exactly once (Idempotency-Key), and the UI reconciles, including
/// the 409 revert of a booking the server refuses.
Future<void> _waitFor(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 15)}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
  }
  expect(finder, findsWidgets);
}

Future<void> _waitUntil(WidgetTester tester, Future<bool> Function() check, {Duration timeout = const Duration(seconds: 20)}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (await check()) return;
  }
  fail('condition not met within $timeout');
}

Future<void> _settle(WidgetTester tester, [int frames = 15]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _shot(IntegrationTestWidgetsFlutterBinding binding, String name) async {
  debugPrint('SHOT $name');
  await Future<void>.delayed(const Duration(milliseconds: 2500));
  // Android needs convertFlutterSurfaceToImage() for in-app captures and the
  // host grabs the screen with adb anyway; keep the in-app capture for iOS.
  if (!Platform.isAndroid) await binding.takeScreenshot(name);
}

GoRouter router0(ProviderContainer c) => c.read(routerProvider);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('offline: cached screens, queued writes, ordered idempotent replay, 409 revert', (tester) async {
    final container = await bootstrap();
    await container.read(authRepositoryProvider).logout();
    container.read(reminderSchedulerProvider).promptEnabled = false;
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const Ms27App()));
    await _waitFor(tester, find.byType(OnboardScreen));
    await _settle(tester);

    // Warm cache: bind the ticket and finish setup while online.
    await tester.tap(find.byType(MsButton).at(1));
    await _waitFor(tester, find.byType(TextField));
    await tester.enterText(find.byType(TextField).first, 'maria@stepnetwork.dk');
    await tester.pump();
    // On Android the soft keyboard covers the button; drop focus first.
    FocusManager.instance.primaryFocus?.unfocus();
    await _settle(tester, 5);
    await tester.ensureVisible(find.byType(MsButton).first);
    await tester.tap(find.byType(MsButton).first);
    await _waitFor(tester, find.byType(CodeInput));
    await _settle(tester, 5);
    await tester.enterText(find.byType(TextField).first, MockServer.validCode);
    await _waitFor(tester, find.byType(ConsentScreen));
    await _settle(tester, 5);
    // One button since 2026-12-16: the screen informs, it does not ask.
    final ack = find.byKey(const ValueKey('consentAcknowledge'));
    await tester.dragUntilVisible(ack, find.byType(ListView).last, const Offset(0, -200));
    await _settle(tester, 3);
    await tester.tap(ack);
    await _waitFor(tester, find.byType(SetupScreen));
    await tester.tap(find.byType(MsButton).last);
    await _waitFor(tester, find.byType(ProgramScreen));
    await _settle(tester, 20);
    // Warm the social cache too: the directory is pulled when Meet first opens.
    router0(container).go(Routes.meet);
    await _waitFor(tester, find.byType(MeetScreen));
    await _waitFor(tester, find.byType(MsAvatar));
    await _settle(tester, 10);
    router0(container).go(Routes.program);
    await _settle(tester, 5);

    final router = container.read(routerProvider);
    final mock = container.read(mockServerProvider);
    final db = container.read(appDatabaseProvider);
    final sync = container.read(syncEngineProvider);
    final l10n = AppLocalizations.of(rootNavigatorKey.currentContext!);
    Future<int> pending() => db.outboxDao.watchPendingCount().first;
    expect(await pending(), 0);

    // ---- Network gone ----
    mock.offline = true;
    // A tick may already be in flight (post-bind sync); poll until one fails.
    await _waitUntil(tester, () async {
      await sync.tick();
      return container.read(syncStatusProvider).offline;
    });
    await _settle(tester, 5);
    expect(find.text(l10n.offlineCachedProgramme), findsOneWidget);
    await _shot(binding, 'offline-program');

    router.go(Routes.day);
    await _waitFor(tester, find.byType(MyDayScreen));
    await _waitFor(tester, find.text(l10n.offlineCachedProgramme));
    await _shot(binding, 'offline-day');

    router.go(Routes.ticket);
    await _waitFor(tester, find.byType(TicketScreen));
    await _waitFor(tester, find.byType(QrImageView));
    expect(find.text(l10n.ticketWorksOffline), findsOneWidget);
    await _shot(binding, 'offline-ticket');

    router.go(Routes.info);
    await _waitFor(tester, find.byType(PracticalInfoScreen));
    await _waitFor(tester, find.text(l10n.offlineCachedProgramme));
    await _shot(binding, 'offline-info');

    // ---- Writes while offline ----
    // 1. Add a main session (m5 is not in the seeded agenda).
    router.go(Routes.program);
    await _settle(tester, 5);
    unawaited(router.push(Routes.session('m5')));
    await _waitFor(tester, find.byType(SessionScreen));
    await _waitFor(tester, find.widgetWithText(MsButton, l10n.addToMyDay));
    await tester.tap(find.widgetWithText(MsButton, l10n.addToMyDay));
    await _waitFor(tester, find.widgetWithText(MsButton, l10n.inMyDay));
    router.go(Routes.program);
    await _settle(tester, 5);

    // 2. Book a masterclass seat (mc2 has seats left).
    unawaited(router.push(Routes.session('mc2')));
    await _waitFor(tester, find.byType(SessionScreen));
    await _waitFor(tester, find.widgetWithText(MsButton, l10n.bookASeat));
    await tester.tap(find.widgetWithText(MsButton, l10n.bookASeat));
    await _waitFor(tester, find.text(l10n.yourSeatIsBooked));
    await _settle(tester, 5);
    await _shot(binding, 'offline-session-booked');
    router.go(Routes.program);
    await _settle(tester, 5);

    // 3. A booking the server will refuse once it arrives: mc3 is full and the
    //    waitlist is switched off server-side → 409 session_full → revert.
    mock.docs['event_config']!['waitlistEnabled'] = false;
    await container.read(cachedAgendaRepositoryProvider).book('mc3');
    expect((await db.agendaDao.get('mc3'))?.pending, isTrue);

    // 4. Meeting request to Mette Holm (p1).
    router.go(Routes.meet);
    await _settle(tester, 5);
    unawaited(router.push(Routes.person('p1')));
    await _waitFor(tester, find.byType(PersonScreen));
    final personButtons = find.descendant(of: find.byType(PersonScreen), matching: find.byType(MsButton));
    await _waitFor(tester, personButtons);
    await _settle(tester, 5);
    await tester.tap(personButtons.first);
    await _waitFor(tester, find.byType(MeetingRequestSheet));
    await _waitFor(tester, find.byType(MsChip));
    await _settle(tester, 5);
    final send = find.descendant(of: find.byType(MeetingRequestSheet), matching: find.byType(MsButton)).last;
    await tester.ensureVisible(send);
    await _settle(tester, 3);
    await tester.tap(send);
    await _waitFor(tester, find.text(l10n.requestSent));
    await _settle(tester, 5);
    await _shot(binding, 'offline-request');

    // 5. Rate the ended welcome session (clock → after the event; meetings
    //    can no longer be requested then, hence the order).
    router.go(Routes.program);
    await _settle(tester, 5);
    final clock = container.read(eventClockProvider) as OverridableEventClock;
    clock.setEventDayTime(mins('24:00'));
    await _settle(tester);
    await _waitFor(tester, find.byType(RateCard));
    await tester.tap(find.byType(RateCard));
    await _waitFor(tester, find.byType(RateSheet));
    await _settle(tester, 8);
    await tester.tap(find.bySemanticsLabel(l10n.rateNStars(5)));
    await _settle(tester, 3);
    final sendRating = find.descendant(of: find.byType(RateSheet), matching: find.byType(MsButton)).last;
    await tester.ensureVisible(sendRating);
    await tester.tap(sendRating);
    await _settle(tester, 8);
    expect(find.byType(RateSheet), findsNothing);
    expect(mock.ratings, isEmpty, reason: 'offline: nothing reaches the server');

    // Everything is queued, nothing reached the server, and the UI shows the
    // optimistic state.
    expect(await pending(), 5);
    expect(mock.writeLog.where((w) => !w.contains('/auth/') && !w.contains('/me/devices') && !w.contains('/analytics') && !w.contains('/me/profile') && !w.contains('/me/onboarding')), isEmpty);
    expect(mock.agenda.containsKey('m5'), isFalse);
    expect(mock.agenda['mc2'], isNot(AgendaKind.booked));
    expect(mock.meetings.where((m) => m.recipientId == 'p1'), isEmpty);
    final queued = await db.outboxDao.due(DateTime.now().add(const Duration(days: 1)));
    expect(queued.length, 5);
    final expectedOrder = [for (final r in queued) '${r.method} ${r.path}'];
    expect(expectedOrder.first, 'POST /sessions/mc2/book', reason: 'bookings are priority 1 and go first');
    expect(expectedOrder, containsAllInOrder(['POST /sessions/mc2/book', 'POST /sessions/mc3/book', 'POST /meetings', 'PUT /me/agenda/m5']));

    // ---- Network back ----
    mock.writeLog.clear();
    mock.offline = false;
    final sessionFullToast = find.text(l10n.toastSessionFull);
    unawaited(sync.reconnected());
    await _waitFor(tester, sessionFullToast, timeout: const Duration(seconds: 20));
    await _waitUntil(tester, () async => await pending() == 0);
    await _settle(tester, 10);

    // Replayed once each, in queue order (priority, then FIFO): the queue was
    // parked on the first transport error, so nothing raced the reconnect.
    final replayed = mock.writeLog.where((w) => expectedOrder.contains(w)).toList();
    expect(replayed, expectedOrder);
    expect(replayed.toSet().length, replayed.length, reason: 'no duplicates');
    for (final priority in queued.map((r) => r.priority).toSet()) {
      final inClass = [for (final r in queued) if (r.priority == priority) '${r.method} ${r.path}'];
      expect(replayed.where(inClass.contains).toList(), inClass, reason: 'FIFO within priority $priority');
    }
    expect(mock.agenda['m5'], AgendaKind.added);
    expect(mock.agenda['mc2'], AgendaKind.booked);
    expect(mock.agenda.containsKey('mc3'), isFalse);
    expect(mock.ratings.length, 1);
    expect(mock.meetings.where((m) => m.recipientId == 'p1').length, 1);
    // Local state reconciled: confirmed rows, the refused seat reverted.
    expect((await db.agendaDao.get('mc2'))!.pending, isFalse);
    expect((await db.agendaDao.get('m5'))!.pending, isFalse);
    expect(await db.agendaDao.get('mc3'), isNull);
    await _waitUntil(tester, () async => !container.read(syncStatusProvider).offline);

    // Back to the live day: after 24:00 the capacity card is no longer shown.
    clock.setEventDayTime(mins('09:28'));
    router.go(Routes.program);
    await _settle(tester, 10);
    // The chip widget stays in the tree and renders nothing once online.
    expect(find.text(l10n.offlineCachedProgramme), findsNothing);
    unawaited(router.push(Routes.session('mc2')));
    await _waitFor(tester, find.text(l10n.yourSeatIsBooked));
    await _settle(tester, 5);
    await _shot(binding, 'online-reconciled');
  });
}
