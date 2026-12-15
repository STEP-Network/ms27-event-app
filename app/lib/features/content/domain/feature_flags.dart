/// `content/feature_flags` defaults (plan cut order): the never-cut core is
/// on, everything that depends on a backend feature or a later decision is
/// off until the organiser publishes the document.
const featureFlagDefaults = <String, bool>{
  'strip': true,
  'ratings': true,
  'nps': true,
  'kit': true,
  'chat': true,
  'qa': true,
  'polls': true,
  'leads': true,
  'kitAi': false,
  // Published `true` by the seed, and the release time is enforced on the
  // server — `serialize.ts` sends `slidesUrl`/`recordingUrl` as null until the
  // session has ended. Defaulting these to false therefore hid material the
  // organiser HAD published, on any device that could not reach the document.
  // The flag is the organiser's kill switch, not the release gate.
  'slides': true,
  'recordings': true,
  'wallet': false,
};

/// The flag value from the published document, else the default, else off.
bool featureFlagValue(Map<String, Object?>? doc, String key) {
  final v = doc?[key];
  return v is bool ? v : (featureFlagDefaults[key] ?? false);
}

/// `minAppVersion` may be a string or `{ios, android}`.
String? minAppVersionOf(Map<String, Object?>? doc, {required String platform}) {
  final v = doc?['minAppVersion'];
  if (v is String) return v;
  if (v is Map) return v[platform] as String?;
  return null;
}
