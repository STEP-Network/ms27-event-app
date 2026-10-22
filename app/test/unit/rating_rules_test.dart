import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/clock/event_config.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/ratings/domain/rating_rules.dart';

import '../support/pump_app.dart';

void main() {
  setUpAll(ensureTimeZones);
  final m1 = makeSession('m1', '09:00', '09:20', title: 'Welcome', who: 'Hosts, STEP Network');
  final m3 = makeSession('m3', '09:40', '10:10', title: 'Attention', who: 'Karen Nelson-Field, Amplified Intelligence');
  final brk = makeSession('l1', '12:00', '13:00', kind: SessionKind.info, who: 'Lunch');
  final panel = makeSession('m6', '13:30', '14:30', who: 'Panel, four CMOs');
  final tba = makeSession('m8', '16:30', '17:00');
  final all = [m1, m3, brk, panel, tba];
  final closes = DateTime.parse('2027-02-04T23:59:00+01:00');
  DateTime at(String hhmm) => EventDate.at(mins(hhmm));

  test('canRate: in agenda + ended + not a break', () {
    expect(canRateSession(m1, mine: true, now: at('09:28')), isTrue);
    expect(canRateSession(m1, mine: false, now: at('09:28')), isFalse);
    expect(canRateSession(m3, mine: true, now: at('09:28')), isFalse, reason: 'not ended');
    expect(canRateSession(m3, mine: true, now: at('10:10')), isTrue, reason: 'ends exactly now');
    expect(canRateSession(brk, mine: true, now: at('24:00')), isFalse, reason: 'breaks are never rated');
  });

  test('canRate respects event_config.ratingWindowClosesAt', () {
    final before = at('24:00');
    final after = DateTime.parse('2027-02-05T08:00:00+01:00');
    expect(canRateSession(m1, mine: true, now: before, windowClosesAt: closes), isTrue);
    expect(canRateSession(m1, mine: true, now: after, windowClosesAt: closes), isFalse);
    expect(canRateSession(m1, mine: true, now: after), isTrue, reason: 'no window published → open');
    expect(EventConfig.fromJson(const {'ratingWindowClosesAt': '2027-02-04T23:59:00+01:00'}).ratingWindowClosesAt, closes);
    expect(EventConfig.fromJson(const {}).ratingWindowClosesAt, isNull);
  });

  test('toRate: unrated rateable sessions, latest first, breaks excluded', () {
    final mine = {'m1', 'm3', 'l1', 'm6', 'm8'};
    expect(rateableSessions(all, mine: mine, rated: const {}, now: at('09:28')).map((s) => s.id), ['m1']);
    expect(rateableSessions(all, mine: mine, rated: const {}, now: at('13:50')).map((s) => s.id), ['m3', 'm1']);
    expect(rateableSessions(all, mine: mine, rated: const {'m3'}, now: at('24:00')).map((s) => s.id), ['m8', 'm6', 'm1']);
    expect(rateableSessions(all, mine: const {}, rated: const {}, now: at('24:00')), isEmpty);
  });

  test('feedback recipient from the who line', () {
    expect(feedbackRecipientOf(m3), FeedbackRecipient.speaker);
    expect(feedbackRecipientOf(panel), FeedbackRecipient.panel);
    expect(feedbackRecipientOf(m1), FeedbackRecipient.hosts);
    expect(feedbackRecipientOf(tba), FeedbackRecipient.unannounced);
  });

  test('rating validation: 1–5 stars, ≤ 10 tags, comment ≤ 1000', () {
    expect(ratingValidationError(0), 'stars');
    expect(ratingValidationError(6), 'stars');
    expect(ratingValidationError(4), isNull);
    expect(ratingValidationError(4, tagCount: 11), 'tags');
    expect(ratingValidationError(4, comment: 'x' * 1001), 'comment');
    expect(const Rating(sessionId: 'm1', stars: 5, comment: '  ').toPutBody(), {'stars': 5, 'tags': <String>[], 'comment': null, 'anonymous': true});
  });
}
