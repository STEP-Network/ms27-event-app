import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/outbox/outbox_worker.dart';
import 'package:ms27_app/features/profile/data/cached_profile_repository.dart';

class _Api extends Mock implements ProfileApi {}

class _Outbox extends Mock implements OutboxWorker {}

/// What a `GET /me` response is allowed to do to the local cache.
void main() {
  late AppDatabase db;
  late _Outbox outbox;

  const me = MeSnapshot(
    session: AuthSession(accountId: 'a1', email: 'ulrik@stepnetwork.dk'),
    profile: Profile(name: 'Ulrik Kristensen', onboarded: true),
    prefs: {},
  );

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    outbox = _Outbox();
  });

  tearDown(() => db.close());

  CachedProfileRepository repoWith(Future<String?> Function()? token) => CachedProfileRepository(db, _Api(), outbox, token: token);

  test('a response that lands after a sign-out does not put the session back', () async {
    final repo = repoWith(() async => null);

    await repo.applyServer(me);

    // The flicker this prevents: the router sees a session again, lets the
    // app back in, and every call 401s until the session is torn down a
    // second time. On a shared phone the next person sees the last one's name.
    expect(await db.kvGet(sessionKvKey), isNull);
    expect((await repo.current()).name, isEmpty);
  });

  test('with a token, it applies as usual', () async {
    final repo = repoWith(() async => 'ms27_token');

    await repo.applyServer(me);

    expect(jsonDecode((await db.kvGet(sessionKvKey))!)['accountId'], 'a1');
    expect((await repo.current()).name, 'Ulrik Kristensen');
  });

  test('without a token source at all, it applies — the seam is optional', () async {
    final repo = repoWith(null);

    await repo.applyServer(me);

    expect(await db.kvGet(sessionKvKey), isNotNull);
  });
}
