import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/ms_chip.dart';
import 'package:ms27_app/core/widgets/ms_sheet.dart';
import 'package:ms27_app/features/ratings/data/rating_repository.dart';
import 'package:ms27_app/features/ratings/presentation/rate_sheet.dart';

import '../support/pump_app.dart';

class _RatingRepo extends Mock implements CachedRatingRepository {}

class _FakeRating extends Fake implements Rating {}

void main() {
  setUpAll(() => registerFallbackValue(_FakeRating()));
  final m1 = makeSession('m1', '09:00', '09:20', title: 'Welcome to Media Summit', who: 'Hosts, STEP Network');
  final m3 = makeSession('m3', '09:40', '10:10', title: 'Attention is the new currency', who: 'Karen Nelson-Field, Amplified Intelligence');
  const lists = EventLists(ratingTags: ['Inspiring', 'Practical', 'Too long']);
  late _RatingRepo repo;

  setUp(() {
    repo = _RatingRepo();
    when(() => repo.rate(any())).thenAnswer((_) async {});
  });

  /// Opens the sheet the way the app does (modal on the root navigator), so
  /// the pop + toast after Send behave as in production.
  Future<void> pump(WidgetTester tester, String id, {List<Rating> ratings = const [], Rating? initial}) async {
    await pumpScreen(
      tester,
      // Like the Program screen, the opener keeps the "to rate" list warm so
      // the thank-you toast can count what is left.
      Scaffold(
        body: Consumer(
          builder: (ctx, ref, _) {
            ref.watch(sessionsToRateProvider);
            return TextButton(onPressed: () => showMsSheet<void>(ctx, builder: (_) => RateSheet(sessionId: id, initial: initial)), child: const Text('open'));
          },
        ),
      ),
      overrides: [
        ...screenOverrides(sessions: [m1, m3], agenda: const [AgendaItem(sessionId: 'm1', kind: AgendaKind.added), AgendaItem(sessionId: 'm3', kind: AgendaKind.added)], now: '24:00', ratingRepo: repo, ratings: ratings),
      ],
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('send without a star shows the warning; stars + tags + anonymous go to the repository', (tester) async {
    await pump(tester, 'm3');
    expect(find.text('How was it?'), findsOneWidget);
    expect(find.text('Attention is the new currency, 09:40'), findsOneWidget);
    expect(find.text('Tap a star'), findsOneWidget);
    expect(find.textContaining('Feedback to Karen Nelson-Field'), findsOneWidget);
    // Both halves since 2026-12-17: the word "anonymous" used to bind the
    // speaker report only, while the organiser's feedback table still carried
    // the name and the e-mail address beside every comment.
    expect(find.text('Neither Karen nor the organisers see your name.'), findsOneWidget);

    await tester.tap(find.text('Send rating'));
    await tester.pump();
    expect(find.text('Pick a star rating first.'), findsOneWidget);
    verifyNever(() => repo.rate(any()));

    await tester.tap(find.bySemanticsLabel('4 stars'));
    await tester.pump();
    expect(find.text('Good'), findsOneWidget);
    expect(find.text('Pick a star rating first.'), findsNothing);

    await tester.enterText(find.byType(TextField), 'Loved the examples');
    await tester.tap(find.text('Send rating'));
    await tester.pumpAndSettle();
    final sent = verify(() => repo.rate(captureAny())).captured.single as Rating;
    expect(sent.sessionId, 'm3');
    expect(sent.stars, 4);
    expect(sent.comment, 'Loved the examples');
    expect(sent.anonymous, isTrue);
    expect(find.text('Thanks! 1 more to rate'), findsOneWidget);
  });

  testWidgets('tags toggle from the content list; an existing rating pre-fills and says Update', (tester) async {
    const existing = Rating(sessionId: 'm1', stars: 3, tags: ['Practical'], anonymous: false);
    await pump(tester, 'm1', ratings: const [existing], initial: existing);
    expect(find.text('Update rating'), findsOneWidget);
    expect(find.text('OK'), findsOneWidget);
    expect(find.textContaining('Feedback to the hosts'), findsOneWidget);
    expect(find.text('Neither they nor the organisers see your name.'), findsOneWidget);
    expect(lists.ratingTags, hasLength(3));
    // The default test lists carry no rating tags; the chip wrap is empty then.
    expect(find.byType(MsChip), findsNothing);
    await tester.tap(find.text('Update rating'));
    await tester.pumpAndSettle();
    final sent = verify(() => repo.rate(captureAny())).captured.single as Rating;
    expect(sent.stars, 3);
    expect(sent.tags, ['Practical']);
    expect(sent.anonymous, isFalse);
    // m3 is still unrated, so the toast counts it.
    expect(find.text('Thanks! 1 more to rate'), findsOneWidget);
  });
}
