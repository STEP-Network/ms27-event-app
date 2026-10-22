import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show AssetBundle;

import '../../app/env.dart';
import '../db/app_database.dart';
import '../db/daos/content_dao.dart';
import '../mock/mock_server.dart';
import '../models/models.dart';

/// Writes the bundled prototype fixtures (`assets/mock`) into Drift so a first
/// launch of a mock build is never blank. Versions stay 0 so the next
/// successful manifest poll replaces everything.
///
/// The fixtures are invented demo content (sample sessions, made-up attendees
/// and partners) and nothing marks them as such once they are in Drift, so
/// [load] refuses outside a mock build — an http build shows the offline
/// affordance and empty states instead (audit item 5, 2026-10-22).
class SeedLoader {
  SeedLoader(this._db, {bool? allowed, this.bundle}) : _allowed = allowed ?? Env.isMock;

  final AppDatabase _db;
  final bool _allowed;

  /// Tests read the fixtures from disk; the app reads them from `rootBundle`.
  final AssetBundle? bundle;

  Future<void> load() async {
    if (!_allowed) {
      debugPrint('bundled demo fixtures refused: mock builds only');
      return;
    }
    final seed = MockServer(bundle: bundle, minLatency: Duration.zero, maxLatency: const Duration(milliseconds: 1));
    await seed.ensureLoaded();
    await _db.sessionsDao.replaceAll(seed.sessions);
    await _db.sessionsDao.replaceStages([
      for (final (i, t) in seed.lists.tracks.indexed) StageInfo(id: t.id, slug: t.id, name: t.label, kind: 'breakout', sortOrder: i),
    ]);
    await _db.sessionsDao.upsertAvailability(seed.availability());
    await _db.socialDao.upsertPeople(seed.people);
    await _db.contentDao.putDoc(ContentKeys.lists, seed.lists.toJson());
    await _db.contentDao.putDoc(ContentKeys.kit, seed.kit.toJson());
    await _db.contentDao.putDoc(ContentKeys.partnerSlots, seed.partnerSlots);
    await _db.contentDao.putDoc(ContentKeys.partners, seed.partners);
    for (final e in seed.docs.entries) {
      if (await _db.contentDao.getDoc(e.key) == null) await _db.contentDao.putDoc(e.key, e.value);
    }
    debugPrint('seeded programme + content from bundled fixtures');
  }
}
