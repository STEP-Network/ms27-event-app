import 'package:flutter/painting.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../logic/time.dart';

part 'person.freezed.dart';
part 'person.g.dart';

Color colorFromHex(String hex) {
  final h = hex.replaceFirst('#', '');
  final v = int.parse(h.length == 6 ? 'FF$h' : h, radix: 16);
  return Color(v);
}

/// Avatar colours the directory cycles through for accounts without a photo
/// (the prototype's `c` values).
const avatarPalette = ['#1E5AC8', '#A069B4', '#3E7F72', '#6C4796', '#2D6A8C'];

/// Deterministic palette pick so the same person always gets the same colour.
String avatarColorFor(String id) => avatarPalette[id.codeUnits.fold<int>(0, (a, b) => (a * 31 + b) & 0x7fffffff) % avatarPalette.length];

/// Another attendee as the directory shows them (`DirectoryPerson`, plus
/// `email` on contact cards). [role] is the one-line "title, company".
@freezed
abstract class Person with _$Person {
  const Person._();

  const factory Person({
    required String id,
    required String name,
    required String role,
    required String group,
    required String colorHex,
    @Default(<String>[]) List<String> interests,
    @Default(<int>[]) List<int> busyMinutes,

    /// Programme sessions THIS PERSON AND I both have in our day.
    ///
    /// The overlap, not their agenda: the server deliberately sends only the
    /// intersection with my own day, because publishing every visible
    /// attendee's whereabouts to a thousand people is not something the
    /// directory is for. Empty when we share nothing, and empty from an older
    /// server — the offline recommender then scores the other two factors.
    @Default(<String>[]) List<String> sharedSessionIds,

    /// False only for someone who switched themselves out of the attendee list
    /// but is still cached (never recommend them).
    @Default(true) bool directoryVisible,
    String? photoUrl,
    String? title,
    String? speakerId,
    String? company,
    String? email,
  }) = _Person;

  factory Person.fromJson(Map<String, Object?> json) => _$PersonFromJson(json);

  /// Prototype shape: `{id,n,r,g,c,int,busy}`.
  factory Person.fromPrototypeJson(Map<String, Object?> j) {
    final role = j['r']! as String;
    final parts = role.split(', ');
    return Person(
      id: j['id']! as String,
      name: j['n']! as String,
      role: role,
      group: j['g']! as String,
      colorHex: j['c']! as String,
      interests: ((j['int'] as List?) ?? const []).cast<String>(),
      busyMinutes: [for (final b in (j['busy'] as List?) ?? const []) mins(b as String)],
      title: parts.length > 1 ? parts.sublist(0, parts.length - 1).join(', ') : null,
      company: parts.isNotEmpty ? parts.last : null,
    );
  }

  /// API `DirectoryPerson` / `ContactPerson`: `{id, displayName, firstName,
  /// lastName, title, company, photoUrl, workType, interests, isSpeaker,
  /// speakerId, email?}`. Speakers land in the `speaker` group; everyone else in
  /// their work-type group.
  factory Person.fromApiJson(Map<String, Object?> j) {
    final id = j['id']! as String;
    final display = (j['displayName'] as String?)?.trim() ?? '';
    final full = '${j['firstName'] ?? ''} ${j['lastName'] ?? ''}'.trim();
    final title = j['title'] as String?;
    final company = j['company'] as String?;
    return Person(
      id: id,
      name: display.isNotEmpty ? display : full,
      role: [title, company].whereType<String>().where((s) => s.isNotEmpty).join(', '),
      group: j['isSpeaker'] == true ? 'speaker' : (j['workType'] as String?) ?? '',
      speakerId: j['speakerId'] as String?,
      colorHex: avatarColorFor(id),
      interests: ((j['interests'] as List?) ?? const []).cast<String>(),
      // `sessionIds` is the older key, still what the bundled mock fixtures
      // carry (a whole invented agenda). Scoring intersects with my own day
      // either way, so one path reads both shapes and the richer one cannot
      // widen what gets scored.
      sharedSessionIds: ((j['sharedSessionIds'] ?? j['sessionIds']) as List? ?? const []).cast<String>(),
      directoryVisible: j['directoryVisible'] != false,
      photoUrl: j['photoUrl'] as String?,
      title: title,
      company: company,
      email: j['email'] as String?,
    );
  }

  /// The `DirectoryPerson` shape (what the mock server serves).
  Map<String, Object?> toApiJson({bool withEmail = false}) {
    final parts = name.split(' ');
    return {
      'id': id,
      'displayName': name,
      'firstName': parts.first,
      'lastName': parts.length > 1 ? parts.sublist(1).join(' ') : '',
      'title': title,
      'company': company,
      'photoUrl': photoUrl,
      'workType': isSpeaker ? null : group,
      'interests': interests,
      'isSpeaker': isSpeaker,
      'speakerId': speakerId ?? (isSpeaker ? 'spk-$id' : null),
      if (sharedSessionIds.isNotEmpty) 'sharedSessionIds': sharedSessionIds,
      if (!directoryVisible) 'directoryVisible': false,
      if (withEmail) 'email': email,
    };
  }

  Color get color => colorFromHex(colorHex);
  String get firstName => name.split(' ').first;

  /// "Head of Media, Carat" → "Carat".
  String get companyLabel => company ?? role.split(', ').last;
  bool get isSpeaker => group == 'speaker';

  /// The programme speaker row behind this person, when linked — the person
  /// screen's speaker view (bio + sessions) hangs off it (2026-12-22). A
  /// directory-only `spk_…` person carries it in the id itself.
  String? get programmeSpeakerId => speakerId ?? (id.startsWith('spk_') ? id.substring(4) : null);

  /// Name or company contains [query] (case-insensitive).
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    return q.isEmpty || '$name $role'.toLowerCase().contains(q);
  }
}
