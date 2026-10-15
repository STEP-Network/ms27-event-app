import '../models/models.dart';

/// Read-side seams. Writes go through the outbox (`OutboxTransport`), so each API only
/// fetches. `Http*Api` implementations arrive when the portal endpoints exist; the
/// `Mock*Api` ones serve the prototype data.
abstract class ProgramApi {
  Future<List<Session>> fetchSessions();
  Future<List<MasterclassAvailability>> fetchAvailability();
  Future<List<Person>> fetchDirectory();
}

class ContentManifest {
  const ContentManifest({required this.versions, required this.serverTime});
  final Map<String, int> versions;
  final DateTime serverTime;
}

abstract class ContentApi {
  Future<ContentManifest> fetchManifest();
  Future<EventLists> fetchLists();
  Future<List<PromoGroup>> fetchPromo();
  Future<KitTemplates> fetchKit();
}

abstract class AgendaApi {
  Future<List<AgendaItem>> fetchAgenda();
}

abstract class InboxApi {
  Future<List<InboxItem>> fetchInbox();
}

abstract class MeetingApi {
  Future<List<Meeting>> fetchMeetings();
}

abstract class ProfileApi {
  Future<Profile> fetchMe();
}

class BindResult {
  const BindResult({required this.token, required this.session, required this.profile, required this.onboardingRequired});
  final String token;
  final AuthSession session;
  final Profile profile;
  final bool onboardingRequired;
}

abstract class AuthApi {
  /// Phase 1: mock binds any syntactically valid email. The real flow (scan QR, or
  /// email + 6-digit code, plan C3) replaces this in phase 2.
  Future<BindResult> bindByEmail({required String email, required String deviceId});
  Future<void> logout();
}
