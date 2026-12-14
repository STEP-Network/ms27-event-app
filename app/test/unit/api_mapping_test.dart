import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/models/models.dart';

import '../support/pump_app.dart';

void main() {
  setUpAll(ensureTimeZones);

  const stage = StageInfo(id: 'st-dt', slug: 'dt', name: 'Data, Tech & Measurement', kind: 'breakout');
  const mcStage = StageInfo(id: 'st-mc', slug: 'masterclass', name: 'Masterclass', kind: 'masterclass');
  const speaker = SpeakerInfo(id: 'sp-1', name: 'Karen Nelson-Field', company: 'Amplified Intelligence');

  Map<String, Object?> apiSession({String kind = 'breakout', String stageId = 'st-dt', String? who, String? mapLocation, int? capacity}) => {
    'id': 'uuid-1',
    'kind': kind,
    'stageId': stageId,
    'roomId': null,
    'title': {'en': 'Measurement that survives the cookie', 'da': 'Måling der overlever cookien'},
    'description': {'en': 'About measurement', 'da': null},
    'who': who,
    'startsAt': '2027-01-28T09:30:00.000Z',
    'endsAt': '2027-01-28T10:00:00.000Z',
    'speakerIds': ['sp-1'],
    'interests': ['data'],
    'capacity': capacity,
    'bookedCount': 37,
    'waitlistEnabled': true,
    'bookingClosesAt': null,
    'qaEnabled': true,
    'mapLocation': mapLocation,
    'updatedAt': '2026-10-15T12:00:00.000Z',
  };

  group('Session.fromApiJson', () {
    test('maps a breakout: Copenhagen minutes, track from the stage slug, speaker line', () {
      final s = Session.fromApiJson(apiSession(), stages: {'st-dt': stage}, speakers: {'sp-1': speaker}, version: 3);
      expect(s.kind, SessionKind.breakout);
      expect(s.startsAt, DateTime.utc(2027, 1, 28, 9, 30));
      expect(s.startsAt.isUtc, isTrue);
      expect(s.endsAt, DateTime.utc(2027, 1, 28, 10));
      expect(s.timeRange, '10:30–11:00'); // 09:30Z = 10:30 CET
      expect(s.isOnEventDay, isTrue);
      expect(s.track, 'dt');
      expect(s.title, 'Measurement that survives the cookie');
      expect(s.who, 'Karen Nelson-Field, Amplified Intelligence');
      expect(s.description, 'About measurement');
      expect(s.loc, 'dt');
      expect(s.stageName, 'Data, Tech & Measurement', reason: 'the published stage name reaches the screens');
      expect(s.version, 3);
      expect(s.updatedAt, DateTime.utc(2026, 10, 15, 12));
    });

    test('Danish locale picks da and falls back to en for null descriptions', () {
      final s = Session.fromApiJson(apiSession(), stages: {'st-dt': stage}, speakers: const {}, locale: 'da');
      expect(s.title, 'Måling der overlever cookien');
      expect(s.description, 'About measurement');
      expect(s.who, '');
    });

    test('masterclass takes the room from mapLocation; break → info; explicit who wins', () {
      final mc = Session.fromApiJson(
        apiSession(kind: 'masterclass', stageId: 'st-mc', mapLocation: 'Charlie', capacity: 49, who: 'Panel'),
        stages: {'st-mc': mcStage},
        speakers: {'sp-1': speaker},
      );
      expect(mc.isMasterclass, isTrue);
      expect(mc.room, 'Charlie');
      expect(mc.capacity, 49);
      expect(mc.baseBooked, 37);
      expect(mc.who, 'Panel');
      expect(mc.stageName, 'Masterclass');
      final br = Session.fromApiJson(apiSession(kind: 'break'), stages: const {}, speakers: const {});
      expect(br.isBreak, isTrue);
      expect(br.stageName, '');
      final noKind = Session.fromApiJson({...apiSession(), 'kind': null}, stages: {'st-dt': stage}, speakers: const {});
      expect(noKind.kind, SessionKind.breakout, reason: 'the stage’s kind stands in when the session names none');
    });
  });

  test('AgendaItem.listFromApi merges items and bookings (bookings win)', () {
    final items = AgendaItem.listFromApi({
      'items': [
        {'sessionId': 'a', 'kind': 'added', 'waitlistPosition': null, 'createdAt': 'x'},
        {'sessionId': 'b', 'kind': 'added', 'waitlistPosition': null, 'createdAt': 'x'},
      ],
      'bookings': [
        {'sessionId': 'b', 'status': 'waitlisted', 'position': 3, 'createdAt': 'x', 'promotedAt': null},
        {'sessionId': 'c', 'status': 'booked', 'createdAt': 'x', 'promotedAt': null},
      ],
    });
    final byId = {for (final i in items) i.sessionId: i};
    expect(byId['a']!.kind, AgendaKind.added);
    expect(byId['b']!.kind, AgendaKind.waitlisted);
    expect(byId['b']!.waitlistPosition, 3);
    expect(byId['c']!.kind, AgendaKind.booked);
    expect(byId['b']!.isMine, isFalse);
  });

  test('MasterclassAvailability.fromApi removes my own seat from bookedByOthers', () {
    final a = MasterclassAvailability.fromApi('mc2', {'capacity': 49, 'booked': 38, 'seatsLeft': 11, 'waitlistEnabled': false, 'waitlistLength': 2, 'myStatus': 'booked'});
    expect(a.bookedByOthers, 37);
    expect(a.waitlistEnabled, isFalse);
    expect(a.waitlistCount, 2);
    final b = MasterclassAvailability.fromApi('mc2', {'capacity': 49, 'booked': 38, 'seatsLeft': 11, 'waitlistEnabled': true, 'waitlistLength': 0, 'myStatus': null});
    expect(b.bookedByOthers, 38);
  });

  group('Profile / AuthSession', () {
    final account = {
      'id': 'acc-1',
      'role': 'attendee',
      'email': 'maria@stepnetwork.dk',
      'firstName': 'Maria',
      'lastName': 'Andersen',
      'displayName': null,
      'title': 'Head of Product',
      'company': 'STEP Network',
      'photoUrl': null,
      'workType': 'pub',
      'interests': ['data'],
      'directoryVisible': false,
      'fieldVisibility': {'title': true, 'company': true, 'photo': true},
      'locale': 'da',
      'contactCode': 'c-1',
      'onboardedAt': null,
      'createdAt': '2026-10-15T00:00:00Z',
    };

    test('fromAccount builds the name, prefs drive reminders, patch body only carries API fields', () {
      final p = Profile.fromAccount(account, prefs: {'reminders': false});
      expect(p.name, 'Maria Andersen');
      expect(p.firstName, 'Maria');
      expect(p.visible, isFalse);
      expect(p.remindersOn, isFalse);
      expect(p.kitLanguage, 'da');
      expect((p.showTitle, p.showCompany, p.showPhoto), (true, true, true));
      final hidden = Profile.fromAccount({...account, 'fieldVisibility': {'title': false, 'photo': false}});
      expect((hidden.showTitle, hidden.showCompany, hidden.showPhoto), (false, true, false), reason: 'an absent key counts as shown');
      expect(Profile.fromAccount({...account, 'fieldVisibility': 'nope'}).showTitle, isTrue);
      expect(p.toPatchBody(), {
        'displayName': 'Maria Andersen',
        'title': 'Head of Product',
        'company': 'STEP Network',
        'workType': 'pub',
        'interests': ['data'],
        'directoryVisible': false,
        'fieldVisibility': {'title': true, 'company': true, 'photo': true},
      });
      expect(p.samePatchAs(p.copyWith(remindersOn: true)), isTrue);
      expect(p.samePatchAs(p.copyWith(interests: ['prog'])), isFalse);
      expect(p.samePatchAs(p.copyWith(showPhoto: false)), isFalse, reason: 'per-field visibility reaches the server');
    });

    test('the consent record comes back from /me, so a re-login is not asked again', () {
      final answered = Profile.fromAccount({
        ...account,
        'consentAnsweredAt': '2027-01-28T08:12:00.000Z',
        'consentVersion': '2026-12-a',
        'leadSharingConsent': true,
      });
      expect(answered.consentAnsweredAt, DateTime.utc(2027, 1, 28, 8, 12));
      expect(answered.consentVersion, '2026-12-a');
      expect(answered.leadSharingConsent, isTrue);

      // Nobody has answered: all three stay null, and "not asked" keeps being
      // a different thing from "said no".
      final unasked = Profile.fromAccount(account);
      expect(unasked.consentAnsweredAt, isNull);
      expect(unasked.leadSharingConsent, isNull);
      expect(Profile.fromAccount({...account, 'leadSharingConsent': false}).leadSharingConsent, isFalse);
    });

    test('the lead-consent source rides on the ticket, and only "ticket" closes the question', () {
      AuthSession withSource(String? source) => AuthSession.fromApi(
        account,
        ticket: {'qrPayload': 'MS27|6f1a2b3c|MZXW6YTBOI2DKNRW', 'shareConsent': false, 'leadConsentSource': ?source},
      );
      expect(withSource('ticket').leadConsentFromTicket, isTrue);
      expect(withSource('app').leadConsentFromTicket, isFalse);
      expect(withSource('unanswered').leadConsentFromTicket, isFalse);
      // An older server, or no ticket at all: askable, because the one thing
      // that must never happen is sharing on an answer nobody gave.
      expect(withSource(null).leadConsentFromTicket, isFalse);
      expect(AuthSession.fromApi(account).leadConsentFromTicket, isFalse);
    });

    test('AuthSession.fromApi reads ticket, role, company and features from /me; ticket number from the QR', () {
      final s = AuthSession.fromApi(
        account,
        ticket: {'type': 'Partner', 'qrPayload': 'MS27|6f1a2b3c|MZXW6YTBOI2DKNRW', 'checkedInAt': null, 'shareConsent': true},
        me: {
          'role': 'exhibitor_staff',
          'company': {'id': 'co', 'name': 'Adnami', 'standNo': 'B12'},
          'features': {'leads': true, 'checkin': false},
        },
      );
      expect(s.ticketNumber, 'MS27-6F1A2B3C');
      expect(s.role, 'exhibitor_staff');
      expect(s.companyName, 'Adnami');
      expect(s.standNo, 'B12');
      expect(s.feature('leads'), isTrue);
      expect(s.feature('checkin'), isFalse);
      expect(const AuthSession(accountId: 'x', email: 'e').ticketNumber, '');
    });

    test('BindResult / MeSnapshot parse the 201 and /me bodies', () {
      final bind = BindResult.fromJson({'token': 'ms27_abc', 'account': account, 'onboardingRequired': true});
      expect(bind.token, 'ms27_abc');
      expect(bind.profile.onboarded, isFalse);
      expect(bind.session.accountId, 'acc-1');
      final me = MeSnapshot.fromJson({
        'account': account,
        'role': 'attendee',
        'company': null,
        'features': {'leads': false, 'checkin': false},
        'ticket': null,
        'prefs': {'reminders': true, 'meetings': true, 'chat': false, 'broadcasts': true, 'sponsored': true, 'ratingPrompts': true},
        'onboardingCompleted': true,
      });
      expect(me.profile.onboarded, isTrue);
      expect(me.prefs['chat'], isFalse);
      expect(me.session.qrPayload, isNull);
    });
  });

  test('EventLists.fromApi maps companyTypes to work types, sorted, keeping seed-only lists', () {
    final lists = EventLists.fromApi(
      {
        'version': 2,
        'interests': [
          {'slug': 'prog', 'label': {'en': 'Programmatic', 'da': 'Programmatisk'}, 'sortOrder': 2},
          {'slug': 'data', 'label': {'en': 'Data', 'da': 'Data'}, 'sortOrder': 1},
        ],
        'companyTypes': [
          {'slug': 'adv', 'label': {'en': 'Advertiser', 'da': 'Annoncør'}, 'sortOrder': 1},
        ],
        'ratingTags': [
          {'slug': 'insp', 'label': {'en': 'Inspiring', 'da': 'Inspirerende'}, 'sortOrder': 1},
        ],
        'quickReplies': [],
      },
      base: testLists,
      locale: 'da',
    );
    expect(lists.interests.map((i) => i.id), ['data', 'prog']);
    expect(lists.workTypes.single.label, 'Annoncør');
    expect(lists.ratingTags, ['Inspirerende']);
    expect(lists.tracks, testLists.tracks);
    expect(lists.groups, testLists.groups, reason: 'no directory_groups in the payload: keep what we had');
  });

  group('Meet group chips', () {
    Map<String, Object?> listsBody(Object? groups) => {
      'version': 3,
      'interests': const [],
      'companyTypes': [
        {'slug': 'adv', 'label': {'en': 'Advertiser', 'da': 'Annoncør'}, 'sortOrder': 1},
        {'slug': 'agency', 'label': {'en': 'Agency', 'da': 'Agentur'}, 'sortOrder': 2},
      ],
      'ratingTags': const [],
      'quickReplies': const [],
      'directory_groups': ?groups,
    };

    test('directory_groups is used when the server publishes it', () {
      final lists = EventLists.fromApi(
        listsBody([
          {'slug': 'media', 'label': {'en': 'Media', 'da': 'Medier'}, 'sortOrder': 2},
          {'slug': 'adv', 'label': {'en': 'Advertisers', 'da': 'Annoncører'}, 'sortOrder': 1},
        ]),
        locale: 'da',
      );
      expect(lists.groups.map((g) => g.id), ['adv', 'media']);
      expect(lists.directoryGroups('Alle').map((g) => g.id), ['all', 'adv', 'media']);
      expect(lists.directoryGroups('Alle').first.label, 'Alle');
      expect(lists.directoryGroups('Alle')[1].label, 'Annoncører');
    });

    test('the camelCase spelling is accepted too', () {
      final body = listsBody(null)..['directoryGroups'] = [
        {'slug': 'media', 'label': {'en': 'Media', 'da': 'Medier'}, 'sortOrder': 1},
      ];
      expect(EventLists.fromApi(body).groups.map((g) => g.id), ['media']);
    });

    test('without a published list the chips fall back to the company types the filter matches', () {
      final lists = EventLists.fromApi(listsBody(null));
      expect(lists.groups, isEmpty);
      expect(lists.directoryGroups('Everyone').map((g) => g.id), ['all', 'adv', 'agency']);
    });

    test('the chip row is never empty, and never shows two Everyone chips', () {
      expect(const EventLists().directoryGroups('Everyone').map((g) => g.id), ['all']);
      expect(testLists.directoryGroups('Alle').map((g) => g.id), ['all', 'adv', 'agency', 'speaker']);
      expect(testLists.directoryGroups('Alle').first.label, 'Alle', reason: 'the Everyone label is localised, never taken from content');
    });
  });

  test('KitTemplates.fromShareTemplates groups by language and keeps the seed date/venue', () {
    const base = KitTemplates(
      en: KitLanguage(date: '28 Jan 2027', venue: 'The Hangar', variants: [], posts: []),
      da: KitLanguage(date: '28. jan 2027', venue: 'The Hangar', variants: [], posts: []),
      accents: ['#F2C46B'],
    );
    final kit = KitTemplates.fromShareTemplates([
      {'variant': 'see_you', 'lang': 'en', 'label': 'See you', 'kicker': 'K', 'headline': 'H', 'subtitle': 'S', 'postText': 'P2', 'sortOrder': 2},
      {'variant': 'classic', 'lang': 'en', 'label': 'Classic', 'kicker': 'K', 'headline': 'H', 'subtitle': 'S', 'postText': 'P1', 'sortOrder': 1},
    ], base: base);
    expect(kit.en.variants.map((v) => v.label), ['Classic', 'See you']);
    expect(kit.en.posts, ['P1', 'P2']);
    expect(kit.en.date, '28 Jan 2027');
    expect(kit.da.variants, isEmpty);
    expect(kit.accents, ['#F2C46B']);
  });

  group('the share kit frame served beside the templates', () {
    const base = KitTemplates(
      en: KitLanguage(date: 'bundled date', venue: 'bundled venue', variants: [], posts: [], defaults: {'int': 'THE BIG DEBATE'}),
      da: KitLanguage(date: 'bundled dato', venue: 'bundled sted', variants: [], posts: [], defaults: {'int': 'DEBATTEN'}),
      defaultSessionId: 'm3',
    );
    const rows = [
      {'variant': 'classic', 'lang': 'en', 'label': 'Classic', 'kicker': 'K', 'headline': 'H', 'subtitle': 'S', 'postText': 'P', 'sortOrder': 1},
      {'variant': 'classic', 'lang': 'da', 'label': 'Klassisk', 'kicker': 'K', 'headline': 'H', 'subtitle': 'S', 'postText': 'P', 'sortOrder': 1},
    ];

    test('date, venue, defaults and the default session come from the server', () {
      final kit = KitTemplates.fromShareTemplates(
        rows,
        kit: const {
          'en': {'date': '28 JANUARY 2027', 'venue': 'THE HANGAR, COPENHAGEN', 'defaults': {'mainStage': 'Main Stage, Hall A'}},
          'da': {'date': '28. JANUAR 2027', 'venue': 'THE HANGAR, KØBENHAVN', 'defaults': {'mainStage': 'Hovedscenen, Hal A'}},
          'defaultSessionId': 'sess-7',
          'hashtags': ['#mediasummit27'],
          'eventUrl': 'https://mediasummit.io',
        },
        base: base,
      );
      expect(kit.en.date, '28 JANUARY 2027');
      expect(kit.da.venue, 'THE HANGAR, KØBENHAVN');
      expect(kit.da.fallback('mainStage', 'x'), 'Hovedscenen, Hal A');
      expect(kit.da.fallback('int', 'x'), 'x', reason: 'a published defaults map replaces the bundle, it does not merge');
      expect(kit.defaultSessionId, 'sess-7');
    });

    test('an absent, empty or malformed frame keeps the bundled values', () {
      for (final frame in <Object?>[
        null,
        'nonsense',
        const <String, Object?>{},
        const {'en': {'date': '  ', 'venue': '', 'defaults': <String, Object?>{}}, 'da': 42, 'defaultSessionId': null},
        const {'en': {'defaults': {'int': 7}}},
      ]) {
        final kit = KitTemplates.fromShareTemplates(rows, kit: frame, base: base);
        expect(kit.en.date, 'bundled date', reason: '$frame');
        expect(kit.da.venue, 'bundled sted', reason: '$frame');
        expect(kit.en.fallback('int', 'x'), 'THE BIG DEBATE', reason: '$frame');
        expect(kit.defaultSessionId, 'm3', reason: '$frame');
      }
    });

    test('with no bundle to fall back on the frame is empty, never English', () {
      final kit = KitTemplates.fromShareTemplates(rows, kit: const {'en': {'date': '28 JANUARY 2027'}});
      expect(kit.en.date, '28 JANUARY 2027');
      expect(kit.en.venue, '');
      expect(kit.da.date, '');
      expect(kit.en.defaults, isEmpty);
      expect(kit.defaultSessionId, '');
    });

    test('the frame still applies when the server has no rows for a language', () {
      final kit = KitTemplates.fromShareTemplates(
        [rows.first],
        kit: const {'da': {'date': '28. JANUAR 2027', 'venue': 'THE HANGAR'}},
        base: base,
      );
      expect(kit.da.variants, isEmpty, reason: 'no Danish rows: the bundled copy stands in');
      expect(kit.da.date, '28. JANUAR 2027', reason: 'but the published frame is not thrown away with it');
      expect(kit.da.venue, 'THE HANGAR');
    });
  });
}
