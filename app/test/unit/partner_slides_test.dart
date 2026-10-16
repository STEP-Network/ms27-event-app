import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/shell/partner_strip.dart' show stripSequence;
import 'package:ms27_app/core/models/models.dart';

void main() {
  group('weightedRotation', () {
    test('spreads heavier slides evenly and covers every slide', () {
      expect(weightedRotation([3, 1, 1]), [0, 1, 0, 2, 0]);
      expect(weightedRotation([1, 1]), [0, 1]);
      expect(weightedRotation([]), isEmpty);
      expect(weightedRotation([2, 2, 1]).where((i) => i == 2).length, 1);
    });
  });

  group('PartnerSlide.listFromApi', () {
    test('parses the plan shape with items, weights, windows and targets', () {
      final slides = PartnerSlide.listFromApi({
        'slides': [
          {
            'id': 'a',
            'label': {'en': 'Presented by', 'da': 'Præsenteret af'},
            'weight': 2,
            'activeFrom': '2027-01-01T00:00:00Z',
            'activeTo': '2027-02-01T00:00:00Z',
            'items': [
              {'partnerId': 'step', 'logoDarkUrl': 'assets/partners/step-dark.png', 'logoWhiteUrl': 'assets/partners/step-white.png', 'width': 86},
              {'text': 'CONCEPT X'},
            ],
            'target': {'type': 'partner', 'value': 'step'},
          },
        ],
      });
      final s = slides.single;
      expect(s.weight, 2);
      expect(s.label.pick('da'), 'Præsenteret af');
      expect(s.items.first.logoFor(dark: true), 'assets/partners/step-white.png');
      expect(s.items.last.isText, isTrue);
      expect(s.target.type, 'partner');
      expect(s.isActive(DateTime.utc(2027, 1, 15)), isTrue);
      expect(s.isActive(DateTime.utc(2026, 12, 31)), isFalse);
      expect(s.isActive(DateTime.utc(2027, 2)), isFalse);
      expect(s.accessibilityLabel('en'), 'Presented by: step, CONCEPT X');
    });

    test('parses the flat OpenAPI slots into one-item slides, sorted', () {
      final slides = PartnerSlide.listFromApi({
        'serverTime': '2027-01-28T08:00:00Z',
        'slots': [
          {'id': 's2', 'slideGroup': 'main_sponsors', 'companyId': 'c-adform', 'label': null, 'textLabel': 'ADFORM', 'logoDarkUrl': null, 'logoLightUrl': null, 'targetType': 'partner', 'targetRef': 'c-adform', 'weight': 1, 'sortOrder': 2, 'activeFrom': null, 'activeTo': null},
          {'id': 's1', 'slideGroup': 'presented_by', 'companyId': 'c-step', 'label': 'Presented by', 'textLabel': null, 'logoDarkUrl': 'https://x/d.png', 'logoLightUrl': 'https://x/l.png', 'targetType': 'partners', 'targetRef': null, 'weight': 3, 'sortOrder': 1, 'activeFrom': null, 'activeTo': null},
        ],
      });
      expect(slides.map((s) => s.id), ['s1', 's2']);
      expect(slides[0].weight, 3);
      expect(slides[0].items.single.logoFor(dark: true), 'https://x/l.png');
      expect(slides[1].items.single.text, 'ADFORM');
      expect(slides[1].label.pick('en'), 'Main sponsor');
      expect(slides[1].target.value, 'c-adform');
    });
  });

  test('stripSequence drops inactive slides and repeats by weight', () {
    final now = DateTime.utc(2027, 1, 28, 9);
    final slides = [
      const PartnerSlide(id: 'heavy', label: {'en': 'A'}, items: [], weight: 2),
      const PartnerSlide(id: 'light', label: {'en': 'B'}, items: []),
      PartnerSlide(id: 'old', label: const {'en': 'C'}, items: const [], activeTo: DateTime.utc(2026)),
    ];
    expect(stripSequence(slides, now).map((s) => s.id), ['heavy', 'light', 'heavy']);
  });

  group('PartnerCatalog.fromApi', () {
    test('plan shape keeps tiers, layout and placeholder', () {
      final cat = PartnerCatalog.fromApi({
        'tiers': [
          {
            'id': 'main',
            'label': {'en': 'Main sponsors'},
            'layout': 'list',
            'partners': [
              {'id': 'adform', 'name': 'Adform', 'blurb': {'en': 'Main sponsor'}, 'url': 'https://adform.com', 'standNumber': 'B4', 'mapLocationId': 'expo'},
            ],
            'placeholder': {'title': {'en': 'More main sponsors'}, 'sub': {'en': 'Added as contracts sign'}},
          },
        ],
      });
      final tier = cat.tiers.single;
      expect(tier.layout, 'list');
      expect(tier.placeholderTitle.pick('en'), 'More main sponsors');
      expect(cat.byId('adform')?.standNumber, 'B4');
      expect(cat.byId('adform')?.hasLogo, isFalse);
    });

    test('flat OpenAPI rows are grouped in presenting → main → premium → small order', () {
      final cat = PartnerCatalog.fromApi({
        'partners': [
          {'id': '1', 'name': 'Kreakom', 'group': 'small', 'tier': null, 'blurb': null, 'websiteUrl': null, 'standNo': null, 'mapAreaId': null, 'logoDarkUrl': null, 'logoLightUrl': null, 'sortOrder': 1},
          {'id': '2', 'name': 'STEP', 'group': 'presenting', 'tier': 1, 'blurb': {'en': 'Host', 'da': 'Vært'}, 'websiteUrl': 'https://stepnetwork.dk', 'standNo': 'A1', 'mapAreaId': 'area-1', 'logoDarkUrl': 'https://x/d.png', 'logoLightUrl': 'https://x/l.png', 'sortOrder': 1},
        ],
      });
      expect(cat.tiers.map((t) => t.id), ['presenting', 'small']);
      expect(cat.tiers.first.label.pick('da'), 'Præsenteret af');
      final step = cat.tiers.first.partners.single;
      expect(step.url, 'https://stepnetwork.dk');
      expect(step.mapLocationId, 'area-1');
      expect(step.logoFor(dark: false), 'https://x/d.png');
      expect(step.blurb.pick('da'), 'Vært');
    });
  });
}
