import 'dart:typed_data';

import '../models/models.dart';

export 'social_apis.dart';

/// Read/write seams over the portal API (plan C4). `Http*Api` talks to `/api/v1`
/// with Dio; `Mock*Api` serves the prototype data from the in-memory server with
/// the same shapes, so repositories never know which one they got.

/// Per-install device record sent with every auth call and echoed as
/// `X-Device-Id` on everything else.
class DeviceInfo {
  const DeviceInfo({required this.id, required this.platform, this.appVersion, this.locale = 'en'});

  final String id;
  final String platform;
  final String? appVersion;
  final String locale;

  Map<String, Object?> toJson() => {
    'id': id,
    'platform': platform,
    if (appVersion != null) 'appVersion': appVersion,
    'locale': locale == 'da' ? 'da' : 'en',
  };
}

/// `201 {token, account, onboardingRequired}` from verify / bind-qr.
class BindResult {
  const BindResult({required this.token, required this.session, required this.profile, required this.onboardingRequired});

  factory BindResult.fromJson(Map<String, Object?> body) {
    final account = body['account']! as Map<String, Object?>;
    final required = body['onboardingRequired'] == true;
    return BindResult(
      token: body['token']! as String,
      session: AuthSession.fromApi(account, ticket: body['ticket'] as Map<String, Object?>?),
      profile: Profile.fromAccount(account, onboarded: !required),
      onboardingRequired: required,
    );
  }

  final String token;
  final AuthSession session;
  final Profile profile;
  final bool onboardingRequired;
}

abstract class AuthApi {
  /// `POST /auth/start` — always 202, never reveals whether the email has a ticket.
  Future<void> start({required String email, required DeviceInfo device});

  /// `POST /auth/verify` — 201, or 400 `invalid_code` / 429 `rate_limited`.
  Future<BindResult> verify({required String email, required String code, required DeviceInfo device});

  /// `POST /auth/bind-qr` — 201, 404 `ticket_not_found`, or 409
  /// `rebind_verification_required` (details may carry the ticket email).
  Future<BindResult> bindQr({required String qr, required DeviceInfo device});

  /// `POST /auth/staff/request-code` — ticket-less exhibitor / organiser accounts
  /// created by admin; always 202 like `start`.
  Future<void> staffRequestCode({required String email, required DeviceInfo device});

  /// `POST /auth/staff/verify` — 201 like `verify`.
  Future<BindResult> staffVerify({required String email, required String code, required DeviceInfo device});

  Future<void> logout();
}

/// `GET /me`: account, ticket summary, notification prefs and onboarding state.
class MeSnapshot {
  const MeSnapshot({required this.session, required this.profile, required this.prefs});

  factory MeSnapshot.fromJson(Map<String, Object?> body) {
    final account = body['account']! as Map<String, Object?>;
    final prefs = (body['prefs'] as Map?)?.cast<String, Object?>();
    return MeSnapshot(
      session: AuthSession.fromApi(account, ticket: body['ticket'] as Map<String, Object?>?, me: body),
      profile: Profile.fromAccount(account, prefs: prefs, onboarded: body['onboardingCompleted'] == true),
      prefs: {for (final e in (prefs ?? const {}).entries) e.key: e.value == true},
    );
  }

  final AuthSession session;
  final Profile profile;
  final Map<String, bool> prefs;
}

abstract class ProfileApi {
  Future<MeSnapshot> fetchMe();
  Future<void> patchMe(Map<String, Object?> body);
  Future<void> completeOnboarding();
  Future<Map<String, bool>> fetchPrefs();
  Future<void> putPrefs(Map<String, bool> prefs);
  Future<void> putDevice({required String pushToken, required String provider, required String platform, String locale = 'en', String? appVersion, String reminderMode = 'local'});
  Future<void> deleteDevice(String token);

  /// `DELETE /me` — account deletion (immediate scrub, 30-day anonymise).
  Future<void> deleteAccount();

  /// `GET /me/export` — everything the app holds about her, as JSON bytes
  /// (art. 15 access and art. 20 portability). The route has existed since
  /// the account service was written; nothing called it until 2026-12-17,
  /// so the right she was promised lived at an address she could not reach.
  Future<Uint8List> exportMyData();

  /// `POST /me/photo` (multipart `file`, JPEG ≤ 1 MB) → the stored photo URL.
  Future<String> uploadPhoto(Uint8List jpegBytes);

  /// `DELETE /me/photo`.
  Future<void> deletePhoto();
}

/// Result of `GET /program`: nothing new, the whole programme, or a delta.
sealed class ProgramFetch {
  const ProgramFetch();
}

class ProgramNotModified extends ProgramFetch {
  const ProgramNotModified();
}

class ProgramFull extends ProgramFetch {
  const ProgramFull({required this.version, required this.sessions, required this.stages, required this.speakers, this.etag});
  final int version;
  final String? etag;
  final List<Session> sessions;
  final List<StageInfo> stages;
  final List<SpeakerInfo> speakers;
}

class ProgramDelta extends ProgramFetch {
  const ProgramDelta({required this.version, required this.changed, required this.deletedIds, this.etag});
  final int version;
  final String? etag;
  final List<Session> changed;
  final List<String> deletedIds;
}

abstract class ProgramApi {
  /// With [updatedSince] (and the cached [stages]/[speakers] needed to map a
  /// delta) asks for changes only; [etag] turns an unchanged programme into
  /// [ProgramNotModified].
  Future<ProgramFetch> fetchProgram({
    String? etag,
    DateTime? updatedSince,
    List<StageInfo> stages = const [],
    List<SpeakerInfo> speakers = const [],
  });
}

/// `201 {kind: booked, seatsLeft}` or `202 {kind: waitlisted, position}`.
class BookOutcome {
  const BookOutcome.booked(this.seatsLeft) : waitlisted = false, position = null;
  const BookOutcome.waitlisted(this.position) : waitlisted = true, seatsLeft = null;

  factory BookOutcome.fromJson(Map<String, Object?> body) => body['kind'] == 'waitlisted'
      ? BookOutcome.waitlisted((body['position'] as num?)?.toInt() ?? 0)
      : BookOutcome.booked((body['seatsLeft'] as num?)?.toInt() ?? 0);

  final bool waitlisted;
  final int? seatsLeft;
  final int? position;
}

abstract class MasterclassApi {
  Future<MasterclassAvailability> fetchAvailability(String sessionId);
  Future<BookOutcome> book(String sessionId);
  Future<void> cancel(String sessionId);
}

class ContentManifest {
  const ContentManifest({required this.versions, required this.serverTime});
  final Map<String, int> versions;
  final DateTime serverTime;
}

/// One ETag-guarded document fetch.
class DocFetch<T> {
  const DocFetch.notModified() : value = null, etag = null, version = 0, modified = false;
  const DocFetch.value(T this.value, {this.etag, this.version = 0}) : modified = true;

  final T? value;
  final String? etag;
  final int version;
  final bool modified;
}

abstract class ContentApi {
  Future<ContentManifest> fetchManifest();
  Future<DocFetch<EventLists>> fetchLists({String? etag, EventLists base = const EventLists()});
  Future<DocFetch<KitTemplates>> fetchShareTemplates({String? etag, KitTemplates? base});

  /// `GET /content/:key` (practical_info, app_texts, venue_map, feature_flags,
  /// event_config) → the document's `data`.
  Future<DocFetch<Map<String, Object?>>> fetchDoc(String key, {String? etag});

  /// `GET /partners` raw body (parsed once by [PartnerCatalog.fromApi]); null
  /// when the server has nothing published.
  Future<Map<String, Object?>?> fetchPartnersDoc();

  /// `GET /partner-slots` raw body (parsed once by [PartnerSlide.listFromApi]).
  Future<Map<String, Object?>?> fetchPartnerSlotsDoc();
}

abstract class AnalyticsApi {
  /// `POST /analytics/batch` (202). [idempotencyKey] makes a retried batch count once.
  Future<void> postBatch(Map<String, Object?> body, {required String idempotencyKey});
}

abstract class AgendaApi {
  Future<List<AgendaItem>> fetchAgenda();
}
