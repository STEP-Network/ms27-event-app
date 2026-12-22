import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';

import '../support/pump_app.dart';

void main() {
  setUpAll(ensureTimeZones);
  test('Lead maps consented and non-consented scans', () {
    final consented = Lead.fromJson(const {
      'id': 'lead-1',
      'ticketId': '6f1a2b3c-0000-4000-8000-000000000000',
      'attendeeId': 'acc-1',
      'consentGranted': true,
      'sharedFields': {'name': 'Mette Holm', 'title': 'Head of Media', 'company': 'Carat', 'email': 'mette@carat.example'},
      'note': null,
      'rating': 'hot',
      'scannedBy': 'acc-staff',
      'scannedAt': '2027-01-28T09:12:00.000Z',
      'updatedAt': '2027-01-28T09:12:00.000Z',
    });
    expect(consented.consentGranted, isTrue);
    expect(consented.displayName, 'Mette Holm');
    expect(consented.sharedFields!.roleLine, 'Head of Media, Carat');
    expect(consented.ticketRef, 'MS27-6F1A2B3C');
    expect(consented.rating, 'hot');
    expect(consented.matches('carat'), isTrue);
    expect(consented.matches('MS27-6F1A'), isTrue);
    expect(consented.matches('nobody'), isFalse);

    final silent = Lead.fromJson(const {
      'id': 'lead-2',
      'ticketId': 'abcdef12-1111-4000-8000-000000000000',
      'attendeeId': null,
      'consentGranted': false,
      'sharedFields': null,
      'note': 'Asked about retail media',
      'rating': null,
      'scannedBy': null,
      'scannedAt': '2027-01-28T09:15:00.000Z',
      'updatedAt': '2027-01-28T09:15:00.000Z',
    });
    expect(silent.consentGranted, isFalse);
    expect(silent.sharedFields, isNull);
    expect(silent.displayName, 'MS27-ABCDEF12');
    expect(silent.matches('retail'), isTrue);
    final round = Lead.fromJson(silent.copyWith(rating: () => 'warm', pending: true).toJson());
    expect(round.rating, 'warm');
    expect(round.pending, isTrue);
    expect(round.note, 'Asked about retail media');
  });

  test('CheckinResult + stats + shared-with mapping', () {
    final r = CheckinResult.fromJson(const {
      'ticket': {'firstName': 'Jonas', 'lastName': 'Sørensen', 'company': 'Nordic Retail Group', 'ticketType': 'Attendee', 'photoUrl': null},
      'checkedIn': true,
      'alreadyCheckedIn': true,
      'checkedInAt': '2027-01-28T07:58:00.000Z',
    });
    expect(r.name, 'Jonas Sørensen');
    expect(r.alreadyCheckedIn, isTrue);
    expect(r.checkedInAt, isNotNull);
    expect(const CheckinResult.queued().queued, isTrue);
    expect(CheckinStats.fromJson(const {'tickets': 1180, 'checkedIn': 412, 'bound': 864}).bump().checkedIn, 413);
    final co = SharedCompany.fromJson(const {'id': 'co-1', 'name': 'Adform', 'sharedAt': '2027-01-28T10:00:00.000Z'});
    expect(co.name, 'Adform');
    expect(SharedCompany.fromJson(co.toJson()).sharedAt, co.sharedAt);
  });

  test('SessionLive maps polls and withheld tallies; the retired questions field is ignored', () {
    final live = SessionLive.fromJson(const {
      'sessionId': 'm3',
      'version': 4,
      'isLive': true,
      // The server still sends these two for older builds; this build ignores them.
      'qaEnabled': false,
      'questions': [
        {'id': 'q1', 'body': 'Why?', 'status': 'answered', 'pinned': true, 'voteCount': 3, 'mine': false, 'voted': true, 'createdAt': '2027-01-28T08:50:00.000Z'},
      ],
      'polls': [
        {
          'id': 'p1',
          'question': {'en': 'Biggest shift?', 'da': 'Største skift?'},
          'options': [
            {'id': 'o1', 'label': {'en': 'AI', 'da': 'AI'}},
            {'id': 'o2', 'label': {'en': 'Retail', 'da': 'Retail'}},
          ],
          'status': 'open',
          'resultsVisible': 'after_close',
          'myVote': null,
          'results': null,
          'total': null,
          'openedAt': null,
          'closedAt': null,
        },
      ],
    }, etag: '"live:m3:4"', locale: 'da');
    expect(live.etag, '"live:m3:4"');
    expect(live.polls.single.question, 'Største skift?');
    expect(live.polls.single.results, isNull);
    expect(live.polls.single.voted, isFalse);
    expect(InboxKind.fromApi('nps'), InboxKind.nps);
    expect(InboxKind.nps.apiName, 'nps');
  });

  test('Session materials: https links only, release time respected', () {
    final s = Session.fromApiJson(
      {
        'id': 's1',
        'kind': 'main',
        'title': {'en': 'T', 'da': 'T'},
        'description': {'en': null, 'da': null},
        'startsAt': '2027-01-28T08:00:00.000Z',
        'endsAt': '2027-01-28T08:30:00.000Z',
        'qaEnabled': true,
        'slidesUrl': 'https://cdn.example/slides.pdf',
        'recordingUrl': 'javascript:alert(1)',
        'materialsReleasedAt': '2027-01-28T17:00:00.000Z',
      },
      stages: const {},
      speakers: const {},
    );
    expect(s.qaEnabled, isTrue);
    expect(s.slidesUrl, 'https://cdn.example/slides.pdf');
    expect(s.recordingUrl, isNull);
    expect(s.materialsReleased(DateTime.parse('2027-01-28T12:00:00.000Z')), isFalse);
    expect(s.materialsReleased(DateTime.parse('2027-01-28T18:00:00.000Z')), isTrue);
  });

  group('Session.materialsReleased', () {
    Session session({String? slidesUrl, String? recordingUrl, String? releasedAt}) => Session.fromApiJson(
      {
        'id': 's1',
        'kind': 'main',
        'title': {'en': 'T', 'da': 'T'},
        'startsAt': '2027-01-28T08:00:00.000Z',
        'endsAt': '2027-01-28T08:30:00.000Z',
        'slidesUrl': ?slidesUrl,
        'recordingUrl': ?recordingUrl,
        'materialsReleasedAt': ?releasedAt,
      },
      stages: const {},
      speakers: const {},
    );

    final duringTheTalk = DateTime.parse('2027-01-28T08:15:00.000Z');
    final afterTheTalk = DateTime.parse('2027-01-28T09:00:00.000Z');

    test('nothing to show when the programme carries no links', () {
      final s = session();
      expect(s.slidesUrl, isNull);
      expect(s.recordingUrl, isNull);
      expect(s.materialsReleasedAt, isNull);
      expect(s.materialsReleased(afterTheTalk), isFalse);
    });

    test('a link pasted before the talk stays hidden until the session has ended', () {
      final s = session(slidesUrl: 'https://cdn.example/slides.pdf');
      expect(s.materialsReleased(duringTheTalk), isFalse);
      expect(s.materialsReleased(DateTime.parse('2027-01-28T08:30:00.000Z')), isTrue, reason: 'the end instant counts as ended');
      expect(s.materialsReleased(afterTheTalk), isTrue);
    });

    test('an explicit release time in the future holds the link back after the end too', () {
      final s = session(recordingUrl: 'https://cdn.example/rec.mp4', releasedAt: '2027-01-29T10:00:00.000Z');
      expect(s.materialsReleased(afterTheTalk), isFalse);
      expect(s.materialsReleased(DateTime.parse('2027-01-29T11:00:00.000Z')), isTrue);
    });

    test('a release time already past still needs the session to have ended', () {
      final s = session(slidesUrl: 'https://cdn.example/slides.pdf', releasedAt: '2027-01-27T09:00:00.000Z');
      expect(s.materialsReleased(duringTheTalk), isFalse);
      expect(s.materialsReleased(afterTheTalk), isTrue);
    });
  });
}
