/// `1.2.3` → `[1, 2, 3]`; missing parts read as 0, build / pre-release
/// suffixes (`+4`, `-beta`) are ignored. Null for anything else.
List<int>? parseSemver(String? v) {
  if (v == null) return null;
  final core = v.trim().split(RegExp(r'[+-]')).first;
  if (!RegExp(r'^\d+(\.\d+){0,2}$').hasMatch(core)) return null;
  final parts = core.split('.').map(int.parse).toList();
  while (parts.length < 3) {
    parts.add(0);
  }
  return parts;
}

/// Negative when [a] < [b], zero when equal, positive when newer. Unparseable
/// values compare as equal (never force an update on a typo).
int compareSemver(String? a, String? b) {
  final pa = parseSemver(a);
  final pb = parseSemver(b);
  if (pa == null || pb == null) return 0;
  for (var i = 0; i < 3; i++) {
    if (pa[i] != pb[i]) return pa[i].compareTo(pb[i]);
  }
  return 0;
}

/// True when the installed [current] is older than the published [minimum].
bool needsForcedUpdate({required String? current, required String? minimum}) => compareSemver(current, minimum) < 0;
