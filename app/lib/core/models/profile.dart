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
    @Default(true) bool showTitle,
    @Default(true) bool showCompany,
    @Default(true) bool showPhoto,
    /// Her trade and her interests on the directory card (2026-12-17). The
    /// ticket text covers name, company and title and says "ikke andre
    /// oplysninger fra tilmeldingen" — these two are not from the
    /// registration, she typed them into the app, so they are hers to take
    /// back. Default shown: they are shown today, and the switch is there so
    /// she can choose, not so we choose for her.
    @Default(true) bool showWorkType,
    @Default(true) bool showInterests,
    @Default(true) bool remindersOn,
    @Default(false) bool onboarded,
    @Default('en') String kitLanguage,
    /// The consent screen's own answers (2026-12-14), kept apart from the
    /// profile fields because they are a record, not a setting: three-valued
    /// (null = nobody has asked), stamped with the device's own clock, and
    /// carrying the wording that was on screen.
    DateTime? consentAnsweredAt,
    String? consentVersion,
    /// When she asked to be left off the attendee list (art. 21), null when
    /// she has not (2026-12-17). A record like the two above, not a setting:
    /// one way, and the organisers still owe the sponsors who already hold
    /// the list a correction, which no switch can do.
    DateTime? directoryObjectionAt,
  }) = _Profile;

  factory Profile.fromJson(Map<String, Object?> json) => _$ProfileFromJson(json);

  /// Account fields of `GET /me` / `POST /auth/verify`, keeping local-only
  /// preferences at their defaults.
  factory Profile.fromAccount(Map<String, Object?> account, {Map<String, Object?>? prefs, bool onboarded = false}) {
    final display = (account['displayName'] as String?)?.trim() ?? '';
    final full = '${account['firstName'] ?? ''} ${account['lastName'] ?? ''}'.trim();
    // Per-field visibility (§4.7). A key the server has not sent counts as
    // shown, which is what a fresh account gets.
    final raw = account['fieldVisibility'];
    final fields = raw is Map ? raw.cast<String, Object?>() : const <String, Object?>{};
    return Profile(
      name: display.isNotEmpty ? display : full,
      title: (account['title'] as String?) ?? '',
      company: (account['company'] as String?) ?? '',
      photoUrl: account['photoUrl'] as String?,
      workType: (account['workType'] as String?) ?? '',
      interests: ((account['interests'] as List?) ?? const []).cast<String>(),
      visible: account['directoryVisible'] == true,
      showTitle: fields['title'] != false,
      showCompany: fields['company'] != false,
      showPhoto: fields['photo'] != false,
      showWorkType: fields['workType'] != false,
      showInterests: fields['interests'] != false,
      remindersOn: prefs == null || prefs['reminders'] != false,
      onboarded: onboarded,
      // `consentAnsweredAt` is the server's name for the directory stamp: the
      // answer every account is asked, and so the one that says whether the
      // consent screen has been through at all. Reading the wrong key here
      // meant a re-login asked again, which the stamp exists to prevent.
      consentAnsweredAt: DateTime.tryParse((account['consentAnsweredAt'] as String?) ?? ''),
      consentVersion: account['consentVersion'] as String?,
      directoryObjectionAt: DateTime.tryParse((account['directoryObjectionAt'] as String?) ?? ''),
      kitLanguage: (account['locale'] as String?) ?? 'en',
    );
  }

  String get firstName => name.split(' ').first;

  String get roleLine => [title, company].where((s) => s.isNotEmpty).join(', ');

  /// `PATCH /me` body (only the fields the API accepts). `fieldVisibility` is
  /// merged server-side, so leaving `email` out keeps whatever is stored.
  Map<String, Object?> toPatchBody() => {
    'displayName': name.isEmpty ? null : name,
    'title': title.isEmpty ? null : title,
    'company': company.isEmpty ? null : company,
    'workType': workType.isEmpty ? null : workType,
    'interests': interests,
    // `directoryVisible` is deliberately absent (2026-12-16). Being in the
    // attendee list is covered by the ticket terms and taking somebody out
    // is an organiser action, so the server ignores the field — sending it
    // anyway only kept a dead value travelling on every profile save.
    'fieldVisibility': {'title': showTitle, 'company': showCompany, 'photo': showPhoto, 'workType': showWorkType, 'interests': showInterests},
  };

  /// Fields that reach the server through `PATCH /me`; a change in any of them
  /// enqueues a patch.
  bool samePatchAs(Profile other) =>
      name == other.name &&
      title == other.title &&
      company == other.company &&
      workType == other.workType &&
      showTitle == other.showTitle &&
      showCompany == other.showCompany &&
      showPhoto == other.showPhoto &&
      showWorkType == other.showWorkType &&
      showInterests == other.showInterests &&
      interests.join(',') == other.interests.join(',');
}

/// A bound ticket session. The bearer token itself lives in secure storage, never in
/// this model or the database. [qrPayload] is the offline check-in QR
/// (`MS27|<shortId>|<mac>`) minted by the server and cached for the Ticket tab.
@freezed
abstract class AuthSession with _$AuthSession {
  const AuthSession._();

  const factory AuthSession({
    required String accountId,
    required String email,
    @Default('attendee') String role,
    String? qrPayload,
    String? ticketType,
    String? contactCode,
    String? companyName,
    String? standNo,
    /// Where the governing lead-sharing answer comes from: `ticket` when the
    /// purchase settled it, `app` when the consent screen did, `unanswered`
    /// when nobody has. Only the last means the app may ask (2026-12-14).
    @Default(<String, bool>{}) Map<String, bool> features,
  }) = _AuthSession;

  factory AuthSession.fromJson(Map<String, Object?> json) => _$AuthSessionFromJson(json);

  /// `POST /auth/verify` account (+ `GET /me`'s ticket, role, company and
  /// feature flags when [me] is the whole `/me` body).
  factory AuthSession.fromApi(Map<String, Object?> account, {Map<String, Object?>? ticket, Map<String, Object?>? me}) {
    final company = me?['company'] as Map?;
    final features = me?['features'] as Map?;
    return AuthSession(
      accountId: account['id']! as String,
      email: (account['email'] as String?) ?? '',
      role: (me?['role'] as String?) ?? (account['role'] as String?) ?? 'attendee',
      qrPayload: ticket?['qrPayload'] as String?,
      ticketType: ticket?['type'] as String?,
      contactCode: account['contactCode'] as String?,
      companyName: company?['name'] as String?,
      standNo: company?['standNo'] as String?,
      features: {for (final e in (features ?? const {}).entries) e.key as String: e.value == true},
    );
  }

  /// `features.leads` / `features.checkin` from `GET /me` (role-gated screens).
  bool feature(String key) => features[key] ?? false;

  /// Human-readable ticket number derived from the QR short id (`MS27-6F1A2B3C`).
  String get ticketNumber {
    final parts = (qrPayload ?? '').split('|');
    return parts.length == 3 && parts[0] == 'MS27' ? 'MS27-${parts[1].toUpperCase()}' : '';
  }
}
