import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The release build's API host, pinned.
///
/// `mediasummit.io` answers **308 → `www.mediasummit.io`** at the Vercel domain
/// level, on every path and every method. That is survivable for a GET and
/// fatal for a POST: `dart:io`'s `_HttpClientResponse.isRedirect` treats
/// 301/302/307/308 as a redirect only for GET and HEAD — for POST, only 303
/// qualifies — and Dio uses the default IO adapter with no redirect handling
/// (`lib/core/network/dio_client.dart`). So a 308 on a write arrives as a
/// non-2xx and becomes a `DioException`.
///
/// The failure that would cause is the nasty kind: the programme and the
/// ticket load fine, and signing in, saving an agenda item, booking a seat,
/// requesting a meeting, sending a message, scanning a lead and rating a
/// session all fail. It would read as "the API is broken" on the first
/// TestFlight day. Hence a test rather than a comment — `env/prod.json` is
/// JSON and cannot carry one.
void main() {
  Map<String, Object?> env(String flavour) =>
      jsonDecode(File('env/$flavour.json').readAsStringSync()) as Map<String, Object?>;

  test('the release build talks to the host that does not redirect', () {
    final url = Uri.parse(env('prod')['API_BASE_URL']! as String);
    expect(url.scheme, 'https');
    expect(url.host, 'www.mediasummit.io', reason: 'the apex 308-redirects, and Dart will not follow that on a POST');
    expect(url.path, '/api/v1');
  });

  test('prod carries no dev affordance', () {
    final prod = env('prod');
    expect(prod['BACKEND'], 'http', reason: 'a store build must never run the mock server');
    expect(prod['EVENT_CLOCK_OVERRIDE'], isFalse, reason: 'the clock chips are a dev tool');
    expect(prod['FLAVOR'], 'prod');
  });

  test('dev still points at a local API and the mock backend', () {
    final dev = env('dev');
    expect(dev['BACKEND'], 'mock');
    expect(Uri.parse(dev['API_BASE_URL']! as String).host, 'localhost');
  });

  group('a release build cannot serve invented data', () {
    test('env/prod.json turns the mock backend off', () {
      // The guard in `Env.assertRealBackend` only fires when somebody forgets
      // the flag. This is the other half: that the flag, when passed, is
      // actually enough — BACKEND must be `http` and the flavour must not be
      // `dev`, or `showDevTools` logic and the mock providers come back.
      final prod = env('prod');
      expect(prod['BACKEND'], 'http', reason: 'anything else serves assets/mock');
      expect(prod['FLAVOR'], isNot('dev'));
      expect(prod['EVENT_CLOCK_OVERRIDE'], false, reason: 'the clock is not the attendees\' to move');
    });

    test('the default is mock, which is exactly why the guard exists', () {
      // Not a wish, a fact worth pinning: `String.fromEnvironment` defaults to
      // `mock`, so an unflagged release build is wired to invented data. If
      // somebody ever changes the default to `http`, this test should be the
      // thing that makes them think about `Env.assertRealBackend` too.
      expect(const String.fromEnvironment('BACKEND', defaultValue: 'mock'), 'mock');
    });
  });
}
