import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/features/content/domain/feature_flags.dart';
import 'package:ms27_app/features/content/domain/semver.dart';
import 'package:ms27_app/features/more/domain/prefs_diff.dart';

void main() {
  group('semver', () {
    test('parse tolerates short forms and build suffixes', () {
      expect(parseSemver('1.2.3'), [1, 2, 3]);
      expect(parseSemver('1.2'), [1, 2, 0]);
      expect(parseSemver('2'), [2, 0, 0]);
      expect(parseSemver('1.2.3+45'), [1, 2, 3]);
      expect(parseSemver('1.2.3-beta.1'), [1, 2, 3]);
      expect(parseSemver('abc'), isNull);
      expect(parseSemver(null), isNull);
    });

    test('compare is numeric per part', () {
      expect(compareSemver('0.1.0', '0.1.0'), 0);
      expect(compareSemver('0.9.9', '0.10.0'), lessThan(0));
      expect(compareSemver('1.0.0', '0.99.99'), greaterThan(0));
      expect(compareSemver('1.2', '1.2.0'), 0);
      expect(compareSemver('garbage', '1.0.0'), 0, reason: 'unparseable never forces');
    });

    test('forced update only when installed < minimum', () {
      expect(needsForcedUpdate(current: '0.1.0', minimum: '0.1.0'), isFalse);
      expect(needsForcedUpdate(current: '0.1.0', minimum: '0.2.0'), isTrue);
      expect(needsForcedUpdate(current: '1.0.0', minimum: null), isFalse);
      expect(needsForcedUpdate(current: '1.0.0+7', minimum: '1.0.0'), isFalse);
    });

    test('minAppVersion reads a string or a per-platform map', () {
      expect(minAppVersionOf(const {'minAppVersion': '1.2.0'}, platform: 'ios'), '1.2.0');
      expect(minAppVersionOf(const {'minAppVersion': {'ios': '1.0.0', 'android': '1.1.0'}}, platform: 'android'), '1.1.0');
      expect(minAppVersionOf(const {}, platform: 'ios'), isNull);
    });
  });

  group('feature flags', () {
    test('published value wins, then defaults, then off', () {
      expect(featureFlagValue(const {'chat': false}, 'chat'), isFalse);
      expect(featureFlagValue(null, 'ratings'), isTrue);
      expect(featureFlagValue(const {}, 'kitAi'), isFalse);
      expect(featureFlagValue(const {}, 'unknown'), isFalse);
      expect(featureFlagValue(const {'strip': 'yes'}, 'strip'), isTrue, reason: 'non-bool ignored');
    });
  });

  group('prefs diff', () {
    test('only changed known keys are sent', () {
      const before = defaultNotificationPrefs;
      expect(prefsDiff(before, {...before, 'sponsored': false}), {'sponsored': false});
      expect(prefsDiff(before, {...before, 'sponsored': false, 'chat': false}), {'sponsored': false, 'chat': false});
      expect(prefsDiff(before, before), isEmpty);
      expect(prefsDiff(before, {...before, 'bogus': false}), isEmpty);
      expect(prefsDiff(const {}, const {'meetings': true}), {'meetings': true}, reason: 'unknown before → send');
    });
  });
}
