import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ms27_app/app/app.dart';
import 'package:ms27_app/app/bootstrap.dart';
import 'package:ms27_app/app/router.dart';
import 'package:ms27_app/core/clock/clock_providers.dart';
import 'package:ms27_app/core/clock/event_clock.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/notifications/reminder_scheduler.dart';
import 'package:ms27_app/core/sync/sync_engine.dart';
import 'package:ms27_app/core/widgets/ms_avatar.dart';
import 'package:ms27_app/core/widgets/ms_button.dart';
import 'package:ms27_app/core/widgets/ms_chip.dart';
import 'package:ms27_app/core/widgets/ms_stars.dart';
import 'package:ms27_app/core/widgets/ms_tag.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/checkin/presentation/checkin_screen.dart';
import 'package:ms27_app/features/contacts/data/cached_contact_repository.dart';
import 'package:ms27_app/features/contacts/presentation/contact_scan_sheet.dart';
import 'package:ms27_app/features/contacts/presentation/people_i_met_screen.dart';
import 'package:ms27_app/features/inbox/presentation/inbox_screen.dart';
import 'package:ms27_app/features/info/presentation/practical_info_screen.dart';
import 'package:ms27_app/features/kit/presentation/kit_screen.dart';
import 'package:ms27_app/features/kit/presentation/kit_variant_card.dart';
import 'package:ms27_app/features/leads/data/lead_repository.dart';
import 'package:ms27_app/features/leads/presentation/lead_result_card.dart';
import 'package:ms27_app/features/leads/presentation/leads_screen.dart';
import 'package:ms27_app/features/live/presentation/poll_card.dart';
import 'package:ms27_app/features/live/presentation/question_list.dart';
import 'package:ms27_app/features/meet/presentation/chat_screen.dart';
import 'package:ms27_app/features/meet/presentation/meet_screen.dart';
import 'package:ms27_app/features/meet/presentation/meeting_request_sheet.dart';
import 'package:ms27_app/features/meet/presentation/person_screen.dart';
import 'package:ms27_app/features/more/presentation/settings_screen.dart';
import 'package:ms27_app/features/nps/presentation/nps_sheet.dart';
import 'package:ms27_app/features/onboarding/presentation/code_input.dart';
import 'package:ms27_app/features/onboarding/presentation/consent_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_steps.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';
import 'package:ms27_app/features/partners/presentation/partners_screen.dart';
import 'package:ms27_app/features/profile/presentation/photo_pipeline.dart';
import 'package:ms27_app/features/profile/presentation/profile_photo_controller.dart';
import 'package:ms27_app/features/profile/presentation/profile_screen.dart';
import 'package:ms27_app/features/program/presentation/program_cards.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
import 'package:ms27_app/features/program/presentation/session_screen.dart';
import 'package:ms27_app/features/ratings/presentation/rate_sheet.dart';
import 'package:ms27_app/features/ratings/presentation/rating_block.dart';
import 'package:ms27_app/features/safety/presentation/blocked_screen.dart';
import 'package:ms27_app/features/safety/presentation/report_sheet.dart';
import 'package:ms27_app/features/ticket/presentation/ticket_screen.dart';
import 'package:ms27_app/features/venue/presentation/venue_map_screen.dart';

/// Pumps frames until [finder] matches (pumpAndSettle never returns while the live
/// badge pulses, and router redirects need a few frames).
Future<void> _waitFor(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 15)}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
  }
  expect(finder, findsWidgets);
}

/// Like [_waitFor] but answers whether it turned up instead of failing — for
/// a step that may already have been passed.
Future<bool> _appears(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 5)}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return true;
  }
  return false;
}

/// Screenshot hook: the host (`tools/drive_shots.sh`) watches the drive log for
/// `SHOT <name>` and grabs the simulator screen with `simctl`, so each capture
/// shows the screen at that moment (in-app captures are collected only at the
/// end of the test and come back blank on recent iOS simulators).
Future<void> _shot(IntegrationTestWidgetsFlutterBinding binding, String name) async {
  debugPrint('SHOT $name');
  await Future<void>.delayed(const Duration(milliseconds: 2500));
  // Android needs convertFlutterSurfaceToImage() for in-app captures and the
  // host grabs the screen with adb anyway; keep the in-app capture for iOS.
  if (!Platform.isAndroid) await binding.takeScreenshot(name);
}

Future<void> _settle(WidgetTester tester, [int frames = 15]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Happy path against the mock backend: email → code 123456 → setup →
/// programme, ticket, settings, profile photo, kit, map, info, partners, More,
/// then the social flow (meet → person → request → mock accept → chat → scan →
/// People I met → inbox). Locale-independent (finds by type, not label).
/// Screenshots land where the driver puts them.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('email + code → setup → program → ticket → settings', (tester) async {
    final container = await bootstrap();
    // Start from a clean account so the flow is the same on every run. No OS
    // permission alert: it cannot be answered from here and would cover the UI.
    await container.read(authRepositoryProvider).logout();
    container.read(reminderSchedulerProvider).promptEnabled = false;
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const Ms27App()));
    await _waitFor(tester, find.byType(OnboardScreen));
    await _settle(tester);
    await _shot(binding, 'app-onboard');

    // Landing: scan (primary) + "find by email" (ghost).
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
    await _shot(binding, 'app-code');

    await tester.enterText(find.byType(TextField).first, MockServer.validCode);
    await _waitFor(tester, find.byType(ConsentScreen));
    await _settle(tester, 5);
    await _shot(binding, 'app-consent');
    await _finishConsent(tester);
    await _waitFor(tester, find.byType(SetupScreen));

    await _finishSetup(tester);
    await _waitFor(tester, find.byType(ProgramScreen));
    await _settle(tester);
    await _shot(binding, 'app-program');

    final router = container.read(routerProvider);
    router.go(Routes.ticket);
    await _waitFor(tester, find.byType(TicketScreen));
    await _settle(tester);
    await _shot(binding, 'app-ticket');

    router.go('${Routes.more}/settings');
    await _waitFor(tester, find.byType(SettingsScreen));
    await _settle(tester);
    await _shot(binding, 'app-settings');

    // Phase 3a: profile photo through the same pipeline the picker uses (the
    // sample portrait replaces camera/crop, which cannot be driven on a simulator):
    // resize to 512 px JPEG → upload → mock stores a file → avatar + kit use it.
    router.go(Routes.profile);
    await _waitFor(tester, find.byType(ProfileScreen));
    await _settle(tester);
    await _shot(binding, 'app-profile-empty');
    final uploaded = await container.read(profilePhotoControllerProvider.notifier).useImage(await samplePortraitPng());
    expect(uploaded, isTrue);
    await _waitFor(tester, find.text('Tap the photo to change it'), timeout: const Duration(seconds: 30));
    await _settle(tester);
    await _shot(binding, 'app-profile');

    router.go(Routes.kit);
    await _waitFor(tester, find.byType(KitScreen));
    await _waitFor(tester, find.byType(KitVariantCard));
    await _settle(tester, 40);
    await _shot(binding, 'app-kit');
    // Layout check: the last Save/Copy row must clear the raised Ticket button.
    for (var i = 0; i < 6; i++) {
      await tester.drag(find.byType(ListView).first, const Offset(0, -1200));
      await _settle(tester, 3);
    }
    await _shot(binding, 'app-kit-bottom');

    router.go(Routes.map(branch: Routes.more, loc: 'main'));
    await _waitFor(tester, find.byType(VenueMapScreen));
    await _settle(tester);
    await _shot(binding, 'app-map');

    router.go(Routes.info);
    await _waitFor(tester, find.byType(PracticalInfoScreen));
    await _settle(tester);
    await _shot(binding, 'app-info');

    router.go(Routes.partners);
    await _waitFor(tester, find.byType(PartnersScreen));
    await _settle(tester);
    await _shot(binding, 'app-partners');

    router.go(Routes.more);
    await _settle(tester);
    await _shot(binding, 'app-more');

    // Phase 3b: the directory and a meeting with Mette Holm (p1).
    router.go(Routes.meet);
    await _waitFor(tester, find.byType(MeetScreen));
    await _waitFor(tester, find.byType(MsAvatar));
    await _settle(tester);
    await _shot(binding, 'app-meet');

    unawaited(router.push(Routes.person('p1')));
    await _waitFor(tester, find.byType(PersonScreen));
    await _settle(tester);
    await _shot(binding, 'app-person');

    // "Request a meeting" is the first full-width button on the person screen.
    await tester.tap(find.descendant(of: find.byType(PersonScreen), matching: find.byType(MsButton)).first);
    await _waitFor(tester, find.byType(MeetingRequestSheet));
    await _waitFor(tester, find.byType(MsChip));
    await _settle(tester);
    await _shot(binding, 'app-request');

    // Send with the preselected slot; the mock accepts after 5 s → confirmed card + banner.
    final send = find.descendant(of: find.byType(MeetingRequestSheet), matching: find.byType(MsButton)).last;
    await tester.ensureVisible(send);
    await _settle(tester, 5);
    await tester.tap(send);
    await _waitFor(tester, find.byType(MsTag), timeout: const Duration(seconds: 25));
    await _settle(tester, 8);
    await _shot(binding, 'app-person-accepted');

    unawaited(router.push(Routes.chat('p1')));
    await _waitFor(tester, find.byType(ChatScreen));
    await _waitFor(tester, find.byType(MsChip));
    // First quick reply; the mock answers after 2.2 s.
    await tester.tap(find.descendant(of: find.byType(ChatScreen), matching: find.byType(MsChip)).first);
    await _settle(tester, 45);
    await _shot(binding, 'app-chat');

    // Contact exchange: the scan itself goes through the repository (no camera on
    // a simulator); the sheet is shown on its My code tab.
    final mock = container.read(mockServerProvider);
    await container.read(contactRepositoryProvider).scan(mock.contactCodeOf(mock.people[3]));
    router.go(Routes.meet);
    await _waitFor(tester, find.byType(MeetScreen));
    await _settle(tester, 5);
    final ctx = rootNavigatorKey.currentContext!;
    unawaited(showContactScanSheet(ctx, mine: true));
    await _waitFor(tester, find.byType(ContactScanSheet));
    await _settle(tester, 8);
    await _shot(binding, 'app-mycode');
    Navigator.of(rootNavigatorKey.currentContext!, rootNavigator: true).pop();
    await _settle(tester, 5);

    unawaited(router.push(Routes.met));
    await _waitFor(tester, find.byType(PeopleIMetScreen));
    await _settle(tester);
    await _shot(binding, 'app-met');

    router.go(Routes.inbox);
    await _waitFor(tester, find.byType(InboxScreen));
    await _settle(tester);
    await _shot(binding, 'app-inbox');

    // ---- Phase 4 ----
    final clock = container.read(eventClockProvider) as OverridableEventClock;

    // Live poll + Q&A: m3 (09:40–10:10) is live at 09:50 (the 09:28 chip is
    // "next up", not live, so the test moves the clock inside the slot).
    clock.setEventDayTime(mins('09:50'));
    router.go(Routes.program);
    await _settle(tester, 5);
    unawaited(router.push(Routes.session('m3')));
    await _waitFor(tester, find.byType(SessionScreen));
    await _waitFor(tester, find.byType(PollCard));
    await _waitFor(tester, find.byType(QuestionRow));
    await _settle(tester);
    await _shot(binding, 'app-session-live');
    // Vote for the second option → bars with percentages, disabled.
    final optionText = find.descendant(of: find.byType(PollCard), matching: find.byType(Text)).at(2);
    await tester.tap(optionText);
    await _waitFor(tester, find.textContaining('%'));
    // Ask a question (Enter submits) → it joins the list as "You".
    await tester.enterText(find.descendant(of: find.byType(QuestionInput), matching: find.byType(TextField)), 'Any numbers for the Nordic market?');
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await _settle(tester, 10);
    await _shot(binding, 'app-session-voted');

    // Ratings: 24:00 → the prompt banner for the latest ended session in My
    // day, then the Program rate card → sheet → 5 stars → Send.
    router.go(Routes.program);
    await _settle(tester, 5);
    clock.setEventDayTime(mins('24:00'));
    await _settle(tester, 18);
    await _shot(binding, 'app-rate-prompt');
    await _waitFor(tester, find.byType(RateCard));
    await tester.tap(find.byType(RateCard));
    await _waitFor(tester, find.byType(RateSheet));
    // Let the sheet finish sliding up before tapping inside it.
    await _settle(tester, 8);
    await tester.tap(find.bySemanticsLabel('5 stars'));
    await _settle(tester, 3);
    await tester.tap(find.descendant(of: find.byType(RateSheet), matching: find.byType(MsChip)).first);
    await _settle(tester, 3);
    await _shot(binding, 'app-rate-sheet');
    final sendRating = find.descendant(of: find.byType(RateSheet), matching: find.byType(MsButton)).last;
    await tester.ensureVisible(sendRating);
    await tester.tap(sendRating);
    await _settle(tester, 8);
    await _shot(binding, 'app-rate-sent');
    // The rated session shows the rating block with Edit.
    final rated = container.read(mockServerProvider).ratings.keys.first;
    unawaited(router.push(Routes.session(rated)));
    await _waitFor(tester, find.byType(SessionRatingBlock));
    await _waitFor(tester, find.byType(MsStars));
    await _settle(tester);
    await _shot(binding, 'app-session-rated');

    // NPS: the end-of-day prompt sits in the inbox; the More row opens the sheet.
    router.go(Routes.more);
    await _settle(tester, 5);
    unawaited(showNpsSheet(rootNavigatorKey.currentContext!));
    await _waitFor(tester, find.byType(NpsSheet));
    await _settle(tester, 8);
    await tester.tap(find.descendant(of: find.byType(NpsSheet), matching: find.text('9')));
    await _settle(tester, 3);
    await _shot(binding, 'app-nps');
    final sendNps = find.descendant(of: find.byType(NpsSheet), matching: find.byType(MsButton)).last;
    await tester.ensureVisible(sendNps);
    await tester.tap(sendNps);
    await _settle(tester, 8);
    expect(find.byType(NpsSheet), findsNothing);

    // Settings: notification mutes + Shared with (the Adform lead note landed at 40 s).
    router.go(Routes.settings);
    await _waitFor(tester, find.byType(SettingsScreen));
    await _settle(tester, 5);
    await tester.drag(find.byType(ListView).first, const Offset(0, -700));
    await _settle(tester, 5);
    await _shot(binding, 'app-settings-notifications');

    // Privacy: the attendee-list switches, the lead-sharing switch with its
    // note, and the way into Blocked people (2026-12-14).
    await tester.drag(find.byType(ListView).first, const Offset(0, -900));
    await _settle(tester, 5);
    await _shot(binding, 'app-settings-privacy');
    final blocked = find.text('Blocked people');
    await tester.dragUntilVisible(blocked, find.byType(ListView).first, const Offset(0, -200));
    await _settle(tester, 3);
    await tester.tap(blocked);
    await _waitFor(tester, find.byType(BlockedScreen));
    await _settle(tester, 5);
    await _shot(binding, 'app-blocked');
    router.go(Routes.meet);
    await _waitFor(tester, find.byType(MeetScreen));
    await _settle(tester, 5);

    // Report or block, from somebody's profile.
    unawaited(router.push(Routes.person(mock.people[1].id)));
    await _waitFor(tester, find.byType(PersonScreen));
    await _settle(tester, 5);
    await tester.tap(find.bySemanticsLabel('Report or block'));
    await _waitFor(tester, find.byType(ReportSheet));
    await _settle(tester, 5);
    await _shot(binding, 'app-report');
    await tester.tap(find.text('Harassment or abuse'));
    await _settle(tester, 3);
    await _shot(binding, 'app-report-reason');
    Navigator.of(rootNavigatorKey.currentContext!, rootNavigator: true).pop();
    await _settle(tester, 5);
    // Leave the person screen too: the staff sign-in below starts from
    // onboarding, and a route still pushed on top of it hides the staff link.
    router.go(Routes.program);
    await _waitFor(tester, find.byType(ProgramScreen));
    await _settle(tester, 5);

    // Exhibitor staff: "I'm exhibitor staff / organiser" → email → code → Leads.
    await _staffLogin(tester, container, 'stand@adform.com');
    // (mock server handle reused from the contact step)
    await container.read(leadRepositoryProvider).scan(mock.sampleQrFor(mock.people[2]));
    unawaited(
      Navigator.of(rootNavigatorKey.currentContext!, rootNavigator: true).push(
        MaterialPageRoute<void>(builder: (_) => LeadsScreen(scanner: (_, {required title, required hint}) async => mock.sampleQrFor(mock.people[1]))),
      ),
    );
    await _waitFor(tester, find.byType(LeadsScreen));
    await _settle(tester, 5);
    await tester.tap(find.descendant(of: find.byType(LeadsScreen), matching: find.byType(MsButton)).first);
    await _waitFor(tester, find.byType(LeadResultCard));
    await _settle(tester, 8);
    await _shot(binding, 'app-leads');
    Navigator.of(rootNavigatorKey.currentContext!, rootNavigator: true).pop();
    await _settle(tester, 5);

    // Organiser: door scan with the big result card.
    await _staffLogin(tester, container, 'organiser@stepnetwork.dk');
    unawaited(
      Navigator.of(rootNavigatorKey.currentContext!, rootNavigator: true).push(
        MaterialPageRoute<void>(builder: (_) => CheckinScreen(scanner: (_, {required title, required hint}) async => mock.sampleQrFor(mock.people[3]))),
      ),
    );
    await _waitFor(tester, find.byType(CheckinScreen));
    await _settle(tester, 8);
    await tester.tap(find.descendant(of: find.byType(CheckinScreen), matching: find.byType(MsButton)).first);
    await _waitFor(tester, find.byType(MsAvatar));
    await _settle(tester, 8);
    await _shot(binding, 'app-checkin');
  });
}

/// Signs out and back in as a ticket-less staff account through the onboarding
/// screen's staff link (`POST /auth/staff/*`), then finishes setup.
Future<void> _staffLogin(WidgetTester tester, ProviderContainer container, String email) async {
  await container.read(authRepositoryProvider).logout();
  container.read(syncEngineProvider).resetPersonal();
  await _waitFor(tester, find.byType(OnboardScreen));
  final staffLink = find.descendant(of: find.byType(OnboardScreen), matching: find.byType(TextButton));
  await _waitFor(tester, staffLink);
  await _settle(tester, 5);
  // The landing step cross-fades, and a toast from the step before can still
  // be over the link: re-find it at the moment of the tap, and tap again if
  // the step did not change. This has failed both ways — "No element" on a
  // finder resolved a frame too early, and a tap that landed on nothing.
  for (var attempt = 0; attempt < 4 && find.byType(EmailStep).evaluate().isEmpty; attempt++) {
    final found = await _appears(tester, staffLink);
    if (found) await tester.tap(staffLink.first, warnIfMissed: false);
    await _settle(tester, 5);
  }
  await _waitFor(tester, find.byType(EmailStep));
  // The step switcher cross-fades for 200 ms, and for a few frames the email
  // field exists in neither step: wait for the field itself, not the step.
  final emailField = find.descendant(of: find.byType(EmailStep), matching: find.byType(TextField));
  await _waitFor(tester, emailField);
  await _settle(tester, 5);
  await _waitFor(tester, emailField);
  await tester.enterText(emailField.first, email);
  await tester.pump();
  FocusManager.instance.primaryFocus?.unfocus();
  await _settle(tester, 5);
  final emailCta = find.descendant(of: find.byType(EmailStep), matching: find.byType(MsButton));
  await _waitFor(tester, emailCta);
  await tester.tap(emailCta.first);
  await _waitFor(tester, find.byType(CodeInput));
  // Let the step switcher finish so the code lands in the code field, not the
  // outgoing email field.
  final codeField = find.descendant(of: find.byType(CodeInput), matching: find.byType(TextField));
  await _waitFor(tester, codeField);
  await _settle(tester, 5);
  await _waitFor(tester, codeField);
  await tester.enterText(codeField.first, MockServer.validCode);
  await _finishConsent(tester);
  await _waitFor(tester, find.byType(SetupScreen));
  await _finishSetup(tester);
  await _waitFor(tester, find.byType(ProgramScreen));
  await _settle(tester, 10);
}

/// Acknowledges the data notice, which stands between the code and setup.
///
/// It was a consent screen with two switches until 2026-12-16; there is
/// nothing to answer now, only one button, because the ticket terms settle
/// what the other attendees can see and an address is released at the stand
/// that asks for it.
Future<void> _finishConsent(WidgetTester tester) async {
  await _waitFor(tester, find.byType(ConsentScreen));
  await _settle(tester, 5);
  final ack = find.byKey(const ValueKey('consentAcknowledge'));
  await tester.dragUntilVisible(ack, find.byType(ListView).last, const Offset(0, -200));
  await _settle(tester, 3);
  await tester.tap(ack);
}

/// Taps the setup screen's call to action.
///
/// Not `find.byType(MsButton).last`: the screen scrolls, and the moment it
/// grew a data-use notice the button fell outside the list's build range and
/// that finder threw "No element" (2026-11-24). Scroll to the button by its
/// own label instead, which is what a person does.
Future<void> _finishSetup(WidgetTester tester) async {
  final cta = find.widgetWithText(MsButton, 'Skip for now');
  await tester.dragUntilVisible(cta, find.byType(ListView).last, const Offset(0, -200));
  await _settle(tester, 3);
  await tester.tap(cta);
}
