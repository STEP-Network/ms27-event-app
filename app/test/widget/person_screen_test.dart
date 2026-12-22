import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/agenda/data/cached_agenda_repository.dart';
import 'package:ms27_app/features/contacts/domain/contact_repository.dart';
import 'package:ms27_app/features/meet/domain/meeting_repository.dart';
import 'package:ms27_app/features/meet/presentation/person_screen.dart';
import 'package:ms27_app/features/program/data/cached_program_repository.dart';

import '../support/pump_app.dart';

class _MeetingRepo extends Mock implements MeetingRepository {}

class _ContactRepo extends Mock implements ContactRepository {}

class _AgendaRepo extends Mock implements CachedAgendaRepository {}

void main() {
  late _MeetingRepo meetings;
  late _ContactRepo contacts;

  setUpAll(() => registerFallbackValue(testPeople.first));
  setUp(() {
    meetings = _MeetingRepo();
    contacts = _ContactRepo();
    when(() => meetings.accept(any())).thenAnswer((_) async {});
    when(() => meetings.decline(any())).thenAnswer((_) async {});
    when(() => meetings.cancel(any())).thenAnswer((_) async {});
    when(() => contacts.save(any())).thenAnswer((_) async {});
  });

  testWidgets('no meeting: Request a meeting + Save to People I met; interests shared with me are highlighted', (tester) async {
    await pumpScreen(
      tester,
      const PersonScreen(id: 'p1'),
      overrides: screenOverrides(sessions: const [], people: testPeople, meetingRepo: meetings, contactRepo: contacts, profile: const Profile(name: 'U', onboarded: true, interests: ['data'])),
    );
    expect(find.text('Mette Holm'), findsOneWidget);
    expect(find.text('Head of Media, Carat'), findsOneWidget);
    expect(find.text('Request a meeting'), findsOneWidget);
    expect(find.text('Programmatic'), findsOneWidget);
    expect(find.text('Data & measurement'), findsOneWidget);
    await tester.tap(find.text('Save to People I met'));
    await tester.pumpAndSettle();
    verify(() => contacts.save(any(that: isA<Person>().having((p) => p.id, 'id', 'p1')))).called(1);
    expect(find.text('Saved to People I met'), findsOneWidget);
  });

  testWidgets('accepted: confirmed card with Message + Cancel meeting (undo toast)', (tester) async {
    const m = Meeting(id: 'mt-p4', personId: 'p4', direction: MeetingDirection.outgoing, status: MeetingStatus.accepted, startMin: 840, location: 'Meeting lounge A, expo floor');
    await pumpScreen(tester, const PersonScreen(id: 'p4'), overrides: screenOverrides(sessions: const [], people: testPeople, meetings: const [m], meetingRepo: meetings, contactRepo: contacts));
    expect(find.text('Meeting confirmed'), findsOneWidget);
    expect(find.text('14:00, Meeting lounge A, expo floor'), findsOneWidget);
    expect(find.text('Message'), findsOneWidget);
    await tester.tap(find.text('Cancel meeting'));
    await tester.pumpAndSettle();
    verify(() => meetings.cancel('mt-p4')).called(1);
    expect(find.text('Meeting cancelled'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
  });

  testWidgets('incoming: wants to meet with note, Accept / Other time / Decline', (tester) async {
    const m = Meeting(id: 'mt-p2', personId: 'p2', direction: MeetingDirection.incoming, status: MeetingStatus.pending, startMin: 750, location: 'Coffee bar by the Main Stage', note: 'Lunch?');
    await pumpScreen(tester, const PersonScreen(id: 'p2'), overrides: screenOverrides(sessions: const [], people: testPeople, meetings: const [m], meetingRepo: meetings, contactRepo: contacts));
    expect(find.text('Jonas wants to meet'), findsOneWidget);
    expect(find.text('"Lunch?"'), findsOneWidget);
    expect(find.text('Other time'), findsOneWidget);
    expect(find.text('Decline'), findsOneWidget);
    await tester.tap(find.text('Accept'));
    await tester.pumpAndSettle();
    verify(() => meetings.accept('mt-p2')).called(1);
    expect(find.text('Meeting confirmed. Added to My day'), findsOneWidget);
  });

  testWidgets('sent request + already a contact', (tester) async {
    const m = Meeting(id: 'mt-p9', personId: 'p9', direction: MeetingDirection.outgoing, status: MeetingStatus.pending, startMin: 900, location: 'Meeting lounge A, expo floor');
    // 08:28 UTC is 09:28 in Copenhagen, which is what the card renders.
    // A host-local DateTime here passed in Denmark and failed on a UTC
    // runner — the screen formats in the event's zone (2026-12-16).
    final contact = Contact(person: testPeople.last, metAt: DateTime.utc(2027, 1, 28, 8, 28));
    await pumpScreen(
      tester,
      const PersonScreen(id: 'p9'),
      overrides: screenOverrides(sessions: const [], people: testPeople, meetings: const [m], contacts: [contact], meetingRepo: meetings, contactRepo: contacts),
    );
    expect(find.text('Request sent'), findsOneWidget);
    expect(find.text('15:00, Meeting lounge A, expo floor. Waiting for Camilla to reply.'), findsOneWidget);
    expect(find.text('In People I met since 09:28'), findsOneWidget);
    expect(find.text('Save to People I met'), findsNothing);
  });

  testWidgets('unknown person: friendly empty state', (tester) async {
    await pumpScreen(tester, const PersonScreen(id: 'nobody'), overrides: screenOverrides(sessions: const [], people: testPeople));
    expect(find.text('This profile is hidden or no longer available.'), findsOneWidget);
  });

  group('a speaker is heard, not booked (2026-12-22)', () {
    const speaker = Person(
      id: 'acc-knapp', name: 'Daniel Knapp', role: 'Chief Economist, IAB Europe',
      group: 'speaker', colorHex: '#3E7F72', speakerId: 'spk-knapp',
    );

    testWidgets('no meeting block at all — no request, no message, no cancel', (tester) async {
      await pumpScreen(tester, const PersonScreen(id: 'acc-knapp'),
        overrides: screenOverrides(sessions: const [], people: const [speaker]));
      expect(find.text('Request a meeting'), findsNothing);
      expect(find.text('Message'), findsNothing);
      // The save-to-contacts path stays: a chat by the stage is still a contact.
      expect(find.text('Save to People I met'), findsOneWidget);
    });

    testWidgets('bio and the session she is on, with a working add toggle', (tester) async {
      final repo = _AgendaRepo();
      when(() => repo.add(any())).thenAnswer((_) async {});
      final talk = makeSession('b9', '14:30', '14:50', kind: SessionKind.breakout, track: 'pm',
          title: 'The ad market in 2027', who: 'Daniel Knapp, IAB Europe')
        .copyWith(speakerIds: ['spk-knapp']);
      await pumpScreen(tester, const PersonScreen(id: 'acc-knapp'), overrides: [
        ...screenOverrides(sessions: [talk], people: const [speaker], agendaRepo: repo),
        speakerInfosProvider.overrideWith((_) => Stream.value(const {
          'spk-knapp': SpeakerInfo(id: 'spk-knapp', name: 'Daniel Knapp', bio: 'Economist of the European ad market.'),
        })),
      ]);
      expect(find.text('Economist of the European ad market.'), findsOneWidget);
      expect(find.text('On stage'), findsOneWidget);
      expect(find.text('The ad market in 2027'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel(RegExp('Add to My day.*')).first);
      await tester.pumpAndSettle();
      verify(() => repo.add('b9')).called(1);
    });
  });
}
