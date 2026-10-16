import 'package:flutter/foundation.dart';

import '../db/app_database.dart';
import '../db/daos/content_dao.dart';
import '../mock/mock_server.dart';
import '../models/models.dart';

/// Writes the bundled prototype fixtures (`assets/mock`) into Drift so a first
/// launch without a reachable API is never blank. Versions stay 0 so the next
/// successful manifest poll replaces everything.
class SeedLoader {
  const SeedLoader(this._db);

  final AppDatabase _db;

  Future<void> load() async {
    final seed = MockServer(minLatency: Duration.zero, maxLatency: const Duration(milliseconds: 1));
    await seed.ensureLoaded();
    await _db.sessionsDao.replaceAll(seed.sessions);
    await _db.sessionsDao.replaceStages([
      for (final (i, t) in seed.lists.tracks.indexed) StageInfo(id: t.id, slug: t.id, name: t.label, kind: 'breakout', sortOrder: i),
    ]);
    await _db.sessionsDao.upsertAvailability(seed.availability());
    await _db.sessionsDao.upsertPeople(seed.people);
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
