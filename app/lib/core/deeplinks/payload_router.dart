/// Maps `ms27://` links (push payloads, notification taps, Safari) to in-app
/// routes. Only a fixed set of shapes is accepted, so a payload can never steer
/// the app to an arbitrary place:
///
/// - `ms27://program/session/<id>` → `/program/session/<id>`
/// - `ms27://meet/person/<id>` → `/meet/person/<id>`
/// - `ms27://more/map?loc=<loc>` → `/more/map?loc=<loc>`
/// - `ms27://more/inbox` → `/more/inbox`
/// - `ms27://<tab>` → `/<tab>` for the five tab roots
abstract final class PayloadRouter {
  static const scheme = 'ms27';

  static final _id = RegExp(r'^[A-Za-z0-9_-]{1,64}$');
  static final _loc = RegExp(r'^[A-Za-z0-9 _.-]{1,64}$');
  static const _tabs = {'program', 'day', 'ticket', 'meet', 'more'};

  /// The in-app location for [link], or null when it is not one we know.
  static String? resolveLink(String link) {
    final uri = Uri.tryParse(link.trim());
    return uri == null ? null : resolve(uri);
  }

  static String? resolve(Uri uri) {
    if (uri.scheme != scheme) return null;
    // `ms27://more/map` parses as host `more`, path `/map`; `ms27:///more/map`
    // (empty host) as path `/more/map`. Treat both the same.
    final segments = [if (uri.host.isNotEmpty) uri.host, ...uri.pathSegments].where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty || !_tabs.contains(segments.first)) return null;
    final tab = segments.first;
    switch (segments.length) {
      case 1:
        return '/$tab';
      case 2 when tab == 'more' && segments[1] == 'inbox':
        return '/more/inbox';
      case 2 when tab == 'more' && segments[1] == 'map':
        final loc = uri.queryParameters['loc'];
        if (loc == null || loc.isEmpty) return '/more/map';
        return _loc.hasMatch(loc) ? '/more/map?loc=${Uri.encodeQueryComponent(loc)}' : '/more/map';
      case 3 when (tab == 'program' || tab == 'day') && segments[1] == 'session' && _id.hasMatch(segments[2]):
        return '/$tab/session/${segments[2]}';
      case 3 when (tab == 'meet' || tab == 'day') && segments[1] == 'person' && _id.hasMatch(segments[2]):
        return '/$tab/person/${segments[2]}';
    }
    return null;
  }

  /// `ms27://more/map?loc=<loc>` for a session location (reminder payloads).
  static String mapLink(String loc) => '$scheme://more/map?loc=${Uri.encodeQueryComponent(loc)}';

  static String sessionLink(String id) => '$scheme://program/session/$id';
}
