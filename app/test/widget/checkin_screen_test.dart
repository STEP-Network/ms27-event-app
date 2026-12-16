import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/checkin/data/checkin_repository.dart';
import 'package:ms27_app/features/checkin/presentation/checkin_screen.dart';

import '../support/pump_app.dart';

class _CheckinRepo extends Mock implements CheckinRepository {}

void main() {
  late _CheckinRepo repo;
  setUp(() {
    repo = _CheckinRepo();
    when(() => repo.stats()).thenAnswer((_) async => const CheckinStats(tickets: 1180, checkedIn: 412, bound: 864));
  });

  Future<void> pump(WidgetTester tester, String payload) => pumpScreen(
    tester,
    CheckinScreen(scanner: (_, {required title, required hint}) async => payload),
    overrides: [...screenOverrides(sessions: const []), checkinRepositoryProvider.overrideWithValue(repo)],
  );

  testWidgets('first scan shows the big welcome result; a repeat is flagged in warn copy', (tester) async {
    when(() => repo.scan(qrPayload: any(named: 'qrPayload'), ticketNo: any(named: 'ticketNo'))).thenAnswer(
      // 07:02 UTC is 08:02 in Copenhagen, which is what the screen renders:
      // `EventFormat.time` formats in the EVENT's zone, not the device's. Written
      // as a local `DateTime(…, 8, 2)` this passed in Denmark and failed on a UTC
      // runner — the test was wrong, not the screen (2026-12-16).
      (_) async => CheckinResult(firstName: 'Jonas', lastName: 'Sørensen', company: 'Nordic Retail Group', ticketType: 'Attendee', checkedInAt: DateTime.utc(2027, 1, 28, 7, 2)),
    );
    await pump(tester, 'MS27|01001|MOCKMOCKMOCKMOCK');
    await tester.pump();
    expect(find.text('412'), findsOneWidget);
    expect(find.text('Ready to scan'), findsOneWidget);
    await tester.tap(find.text('Scan a ticket'));
    await tester.pumpAndSettle();
    verify(() => repo.scan(qrPayload: 'MS27|01001|MOCKMOCKMOCKMOCK')).called(1);
    expect(find.text('Jonas Sørensen'), findsOneWidget);
    expect(find.text('Nordic Retail Group'), findsOneWidget);
    expect(find.text('Attendee'), findsOneWidget);
    expect(find.text('Checked in at 08:02. Welcome!'), findsOneWidget);
    expect(find.text('1'), findsOneWidget, reason: 'this-device counter');

    when(() => repo.scan(qrPayload: any(named: 'qrPayload'), ticketNo: any(named: 'ticketNo'))).thenAnswer(
      (_) async => CheckinResult(firstName: 'Jonas', lastName: 'Sørensen', alreadyCheckedIn: true, checkedInAt: DateTime.utc(2027, 1, 28, 7, 2)),
    );
    await tester.tap(find.text('Scan a ticket'));
    await tester.pumpAndSettle();
    expect(find.text('Already checked in at 08:02'), findsOneWidget);
  });

  testWidgets('offline scans show the queued card', (tester) async {
    when(() => repo.scan(qrPayload: any(named: 'qrPayload'), ticketNo: any(named: 'ticketNo'))).thenAnswer((_) async => const CheckinResult.queued());
    await pump(tester, 'MS27|01001|MOCKMOCKMOCKMOCK');
    await tester.tap(find.text('Scan a ticket'));
    await tester.pumpAndSettle();
    expect(find.text('Saved offline'), findsOneWidget);
  });
}
