import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/clock/clock_providers.dart';
import 'package:ms27_app/core/clock/event_config.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/content/data/cached_content_repository.dart';
import 'package:ms27_app/features/meet/presentation/meet_providers.dart';
import 'package:ms27_app/features/ticket/presentation/pass_card.dart';
import 'package:timezone/timezone.dart' as tz;

import '../support/pump_app.dart';

/// `content/event_config` as the admin would publish it, with the event moved
/// to a different day, zone and doors.
const _moved = <String, Object?>{
  'eventDate': '2027-03-04',
  'timezone': 'Europe/London',
  'doorsOpenAt': '07:30',
  'meetingHours': {'from': '09:00', 'to': '17:00', 'stepMin': 10},
  'suggestedSlots': ['09:30', 'nonsense', '10:00'],
  'ratingWindowClosesAt': '2027-03-11T23:59:00Z',
  'reminderLeadMin': 25,
};

Future<ProviderContainer> _container(Map<String, Object?>? doc, {DateTime? now}) async {
  final container = ProviderContainer(
    overrides: [
      eventConfigDocProvider.overrideWith((_) => Stream.value(doc)),
      if (now != null) nowProvider.overrideWith((_) => Stream.value(now)),
    ],
  );
  addTearDown(container.dispose);
  // Keep the overridden streams listened so their first value lands before the
  // assertions read the derived providers.
  container.listen(eventConfigProvider, (_, _) {}, fireImmediately: true);
  container.listen(eventNowProvider, (_, _) {}, fireImmediately: true);
  await Future<void>.delayed(Duration.zero);
  return container;
}

void main() {
  setUpAll(ensureTimeZones);
  // The synchronous accessor is process-wide; never leak a moved event day.
  tearDown(EventConfigScope.reset);

  group('EventConfig.fromJson', () {
    test('reads the published document', () {
      final c = EventConfig.fromJson(_moved);
      expect(c.isoDate, '2027-03-04');
      expect(c.timezoneName, 'Europe/London');
      expect(c.doorsOpenAt, '07:30');
      expect(c.meetingHours, const MeetingHours(from: 9 * 60, to: 17 * 60, stepMin: 10));
      expect(c.reminderLeadMin, 25);
      expect(c.suggestedSlots, [9 * 60 + 30, 10 * 60], reason: 'unreadable slots are dropped, not fatal');
      expect(c.ratingWindowClosesAt, DateTime.utc(2027, 3, 11, 23, 59));
    });

    test('falls back per field when the document is missing, partial or nonsense', () {
      expect(EventConfig.fromJson(null), EventConfig.fallback);
      expect(EventConfig.fromJson(const {}), EventConfig.fallback);
      final odd = EventConfig.fromJson(const {
        'eventDate': '28-01-2027',
        'timezone': 'Mars/Olympus',
        'doorsOpenAt': 'morning',
        'meetingHours': 'all day',
        'reminderLeadMin': 'ten',
        'ratingWindowClosesAt': 'soon',
      });
      expect(odd, EventConfig.fallback);
      expect(
        EventConfig.fromJson(const {'doorsOpenAt': '09:15'}),
        isA<EventConfig>().having((c) => c.isoDate, 'keeps the default day', EventConfig.fallback.isoDate).having((c) => c.doorsOpenAt, 'takes the new doors', '09:15'),
      );
    });

    /// The policy address is editable content shown on the first screen a new
    /// attendee sees, so it has to survive an empty cache AND it must not be
    /// able to hand the launcher a scheme nobody intended.
    test('the privacy policy URL is taken from the document when it is a real http(s) address', () {
      expect(EventConfig.fromJson(null).privacyPolicyUrl, EventConfig.defaultPrivacyPolicyUrl);
      expect(EventConfig.fromJson(const {}).privacyPolicyUrl, EventConfig.defaultPrivacyPolicyUrl);
      expect(EventConfig.fromJson(const {'privacyPolicyUrl': 'https://mediasummit.io/privat'}).privacyPolicyUrl, 'https://mediasummit.io/privat');
      expect(EventConfig.fromJson(const {'privacyPolicyUrl': 'http://example.dk/p'}).privacyPolicyUrl, 'http://example.dk/p');
    });

    /// The compiled fallback said `mediasummit.io` while the portal seeded
    /// `www.mediasummit.io`, under a comment claiming the two were kept in
    /// step (2026-12-17). The apex 308-redirects to `www`, so the two
    /// addresses were a redirect apart and the one an attendee saw depended
    /// on whether her cache had synced yet. Same rule as `PORTAL_BASE_URL`
    /// in the portal's env.
    test('the shipped fallback is the www host the portal seeds, not the apex', () {
      expect(Uri.parse(EventConfig.defaultPrivacyPolicyUrl).host, 'www.mediasummit.io');
      expect(Uri.parse(EventConfig.defaultPrivacyPolicyUrl).scheme, 'https');
    });

    test('anything that is not an absolute http(s) URL keeps the shipped address', () {
      for (final bad in [
        '',
        '   ',
        'mediasummit.io/privat',
        '/privatlivspolitik',
        'javascript:alert(1)',
        'tel:+4512345678',
        'mailto:info@mediasummit.io',
        'ms27://more/settings',
        'file:///etc/passwd',
        'https://',
        42,
        true,
        ['https://mediasummit.io'],
      ]) {
        expect(
          EventConfig.fromJson({'privacyPolicyUrl': bad}).privacyPolicyUrl,
          EventConfig.defaultPrivacyPolicyUrl,
          reason: 'accepted $bad',
        );
      }
    });
  });

  group('the document moves the event', () {
    test('the event day and zone', () async {
      final container = await _container(_moved);
      final c = container.read(eventConfigProvider);
      expect(c.midnight, tz.TZDateTime(tz.getLocation('Europe/London'), 2027, 3, 4));
      // Watching the provider also re-seeds the synchronous accessor the models use.
      expect(EventDate.midnight, c.midnight);
      expect(EventDate.isOnEventDay(DateTime.utc(2027, 3, 4, 12)), isTrue);
      expect(EventDate.isOnEventDay(DateTime.utc(2027, 1, 28, 12)), isFalse);
      expect(EventDate.at(9 * 60).toUtc(), DateTime.utc(2027, 3, 4, 9));
    });

    test('the meeting window bounds', () async {
      expect((await _container(_moved)).read(meetingWindowProvider), (from: 9 * 60, to: 17 * 60, step: 10));
      expect((await _container(null)).read(meetingWindowProvider), (from: 8 * 60, to: 18 * 60 + 30, step: 5));
    });

    test('the "after the event" threshold', () async {
      // 23:00 Copenhagen on the default event day: still during the event…
      final during = DateTime.utc(2027, 1, 28, 22);
      expect((await _container(null, now: during)).read(isAfterEventProvider), isFalse);
      // …and after it once the event is published a day earlier.
      expect((await _container(const {'eventDate': '2027-01-27'}, now: during)).read(isAfterEventProvider), isTrue);
      expect((await _container(_moved, now: during)).read(isAfterEventProvider), isFalse, reason: 'the March event has not happened yet');
    });

    testWidgets('the doors line on the ticket pass', (tester) async {
      const pass = PassCard(profile: Profile(name: 'Ulrik Kristensen'), ticketNo: 'MS27-04817', qrPayload: 'MS27|04817|MOCK');
      await pumpScreen(
        tester,
        const Material(child: Center(child: SizedBox(width: 360, child: pass))),
        overrides: [eventConfigDocProvider.overrideWith((_) => Stream.value(_moved))],
      );
      expect(find.text('07:30'), findsOne);
      expect(find.text('Thu 4 Mar 2027'), findsOne);

      await pumpScreen(
        tester,
        const Material(child: Center(child: SizedBox(width: 360, child: pass))),
        overrides: [eventConfigDocProvider.overrideWith((_) => Stream.value(null))],
      );
      expect(find.text('08:00'), findsOne);
      expect(find.text('Thu 28 Jan 2027'), findsOne);
    });
  });
}
