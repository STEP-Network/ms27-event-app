import '../../../core/models/models.dart';

/// Placeholder values for the share-kit templates: `{int}`, `{intLower}`,
/// `{sess}`, `{sessWhere}`, `{name}`, `{company}` (prototype `kitVars`).
class KitVars {
  const KitVars(this.values, {this.session});

  final Map<String, String> values;

  /// The session behind `{sess}` (null when the programme is empty).
  final Session? session;

  String fill(String template) => fillTemplate(template, values);

  String operator [](String key) => values[key] ?? '';
}

/// Replaces `{key}` tokens; unknown keys stay as written.
String fillTemplate(String template, Map<String, String> values) =>
    template.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) => values[m.group(1)!] ?? m.group(0)!);

/// Prototype `kitSess`: the first booked masterclass, else the first added
/// session that is not a main-stage or info item (programme order), else the
/// template's default session, else the first session.
Session? kitSession({required List<Session> sessions, required List<AgendaItem> agenda, String defaultSessionId = ''}) {
  Session? byId(String id) => sessions.where((s) => s.id == id).firstOrNull;
  for (final a in agenda) {
    if (a.kind == AgendaKind.booked) {
      final s = byId(a.sessionId);
      if (s != null) return s;
    }
  }
  final added = {for (final a in agenda) if (a.kind == AgendaKind.added) a.sessionId};
  for (final s in sessions) {
    if (added.contains(s.id) && s.kind != SessionKind.main && s.kind != SessionKind.info) return s;
  }
  return byId(defaultSessionId) ?? sessions.firstOrNull;
}

KitVars resolveKitVars({
  required KitLanguage copy,
  required Profile profile,
  required EventLists lists,
  required List<Session> sessions,
  required List<AgendaItem> agenda,
  String defaultSessionId = '',
}) {
  final s = kitSession(sessions: sessions, agenda: agenda, defaultSessionId: defaultSessionId);
  final ints = [for (final id in profile.interests.take(2)) lists.interestName(id)];
  // Every phrase comes from the server's `defaults` for THIS language, and from
  // nothing when it has none. The English strings that used to stand in here
  // ("THE BIG DEBATE", "Main Stage, Hall A", "{track} stage") were painted into
  // Danish posts and onto public LinkedIn images; `and` falls back to
  // punctuation, which belongs to no language.
  // The published stage name wins over the kit's own place phrases, the same
  // way it does on the programme screens.
  final where = s == null
      ? ''
      : switch (s.kind) {
          SessionKind.masterclass => fillTemplate(copy.fallback('masterclass', ''), {'room': s.room ?? ''}),
          SessionKind.main => s.stageName.isNotEmpty ? s.stageName : copy.fallback('mainStage', ''),
          SessionKind.breakout when s.stageName.isNotEmpty => s.stageName,
          SessionKind.breakout => fillTemplate(copy.fallback('trackStage', ''), {'track': lists.trackName(s.track)}),
          SessionKind.info => s.who,
        };
  return KitVars({
    'int': ints.isEmpty ? copy.fallback('int', '') : ints.join(' + ').toUpperCase(),
    'intLower': ints.isEmpty ? copy.fallback('intLower', '') : ints.join(copy.fallback('and', ', ')),
    'sess': s?.title ?? '',
    'sessWhere': s == null ? '' : [where, s.startLabel].where((p) => p.isNotEmpty).join(', '),
    'name': profile.name,
    'company': profile.company,
  }, session: s);
}
