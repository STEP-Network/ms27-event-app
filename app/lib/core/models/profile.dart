import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

/// The attendee's own profile and preferences (prototype `st.profile` + `work`,
/// `interests`, `visible`, `remind`, `onboarded`).
@freezed
abstract class Profile with _$Profile {
  const Profile._();

  const factory Profile({
    @Default('') String name,
    @Default('') String title,
    @Default('') String company,
    String? photoUrl,
    @Default('') String workType,
    @Default(<String>[]) List<String> interests,
    @Default(true) bool visible,
    @Default(true) bool remindersOn,
    @Default(true) bool leadsAllowed,
    @Default(false) bool onboarded,
    @Default('en') String kitLanguage,
  }) = _Profile;

  factory Profile.fromJson(Map<String, Object?> json) => _$ProfileFromJson(json);

  String get firstName => name.split(' ').first;

  String get roleLine => [title, company].where((s) => s.isNotEmpty).join(', ');
}

/// A bound ticket session. The bearer token itself lives in secure storage, never in
/// this model or the database.
@freezed
abstract class AuthSession with _$AuthSession {
  const factory AuthSession({
    required String accountId,
    required String email,
    required String ticketNumber,
    @Default('attendee') String role,
  }) = _AuthSession;

  factory AuthSession.fromJson(Map<String, Object?> json) => _$AuthSessionFromJson(json);
}
