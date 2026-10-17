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
  'slides': false,
  'recordings': false,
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
