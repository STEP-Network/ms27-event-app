import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ms27_app/app/app.dart';
import 'package:ms27_app/app/bootstrap.dart';
import 'package:ms27_app/app/router.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/notifications/reminder_scheduler.dart';
import 'package:ms27_app/core/widgets/ms_avatar.dart';
import 'package:ms27_app/core/widgets/ms_button.dart';
import 'package:ms27_app/core/widgets/ms_chip.dart';
import 'package:ms27_app/core/widgets/ms_tag.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/contacts/data/cached_contact_repository.dart';
import 'package:ms27_app/features/contacts/presentation/contact_scan_sheet.dart';
import 'package:ms27_app/features/contacts/presentation/people_i_met_screen.dart';
import 'package:ms27_app/features/inbox/presentation/inbox_screen.dart';
import 'package:ms27_app/features/info/presentation/practical_info_screen.dart';
import 'package:ms27_app/features/kit/presentation/kit_screen.dart';
import 'package:ms27_app/features/kit/presentation/kit_variant_card.dart';
import 'package:ms27_app/features/meet/presentation/chat_screen.dart';
import 'package:ms27_app/features/meet/presentation/meet_screen.dart';
import 'package:ms27_app/features/meet/presentation/meeting_request_sheet.dart';
import 'package:ms27_app/features/meet/presentation/person_screen.dart';
import 'package:ms27_app/features/more/presentation/settings_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/code_input.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';
import 'package:ms27_app/features/partners/presentation/partners_screen.dart';
import 'package:ms27_app/features/profile/presentation/photo_pipeline.dart';
import 'package:ms27_app/features/profile/presentation/profile_photo_controller.dart';
import 'package:ms27_app/features/profile/presentation/profile_screen.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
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

/// Screenshot hook: the host (`tools/drive_shots.sh`) watches the drive log for
/// `SHOT <name>` and grabs the simulator screen with `simctl`, so each capture
/// shows the screen at that moment (in-app captures are collected only at the
/// end of the test and come back blank on recent iOS simulators).
Future<void> _shot(IntegrationTestWidgetsFlutterBinding binding, String name) async {
  debugPrint('SHOT $name');
  await Future<void>.delayed(const Duration(milliseconds: 2500));
  await binding.takeScreenshot(name);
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
    await tester.tap(find.byType(MsButton).first);
    await _waitFor(tester, find.byType(CodeInput));
    await _settle(tester, 5);
    await _shot(binding, 'app-code');

    await tester.enterText(find.byType(TextField).first, MockServer.validCode);
    await _waitFor(tester, find.byType(SetupScreen));

    await tester.tap(find.byType(MsButton).last);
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
  });
}
