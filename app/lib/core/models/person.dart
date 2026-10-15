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
    String? photoUrl,
  }) = _Person;

  factory Person.fromJson(Map<String, Object?> json) => _$PersonFromJson(json);

  /// Prototype shape: `{id,n,r,g,c,int,busy}`.
  factory Person.fromPrototypeJson(Map<String, Object?> j) => Person(
    id: j['id']! as String,
    name: j['n']! as String,
    role: j['r']! as String,
    group: j['g']! as String,
    colorHex: j['c']! as String,
    interests: ((j['int'] as List?) ?? const []).cast<String>(),
    busyMinutes: [for (final b in (j['busy'] as List?) ?? const []) mins(b as String)],
  );

  Color get color => colorFromHex(colorHex);
  String get firstName => name.split(' ').first;

  /// "Head of Media, Carat" → "Carat".
  String get companyLabel => role.split(', ').last;
  bool get isSpeaker => group == 'speaker';
}
