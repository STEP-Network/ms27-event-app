/// Which manifest collections need pulling: every key whose server version is
/// newer than the one recorded in `sync_state` (missing local = never synced).
/// Pure, so the sync engine's diffing is unit-testable.
List<String> planSync(Map<String, int> remote, Map<String, int> local, {List<String> tracked = const []}) => [
  for (final key in tracked.isEmpty ? remote.keys : tracked)
    if (remote.containsKey(key) && (local[key] ?? -1) < remote[key]!) key,
];
