import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/l10n/locale_setting.dart';
import '../../features/profile/data/cached_profile_repository.dart';
import '../db/app_database.dart';
import '../mock/mock_apis.dart';
import '../mock/mock_engagement_apis.dart';
import '../mock/mock_server.dart';
import '../network/dio_client.dart';
import '../network/http_apis.dart';
import '../network/http_engagement_apis.dart';
import '../outbox/outbox_worker.dart';
import 'apis.dart';
import 'engagement_apis.dart';

part 'api_providers.g.dart';

@Riverpod(keepAlive: true)
ProgramApi programApi(Ref ref) => HttpProgramApi(ref.watch(dioProvider), locale: ProviderLocale(ref));

@Riverpod(keepAlive: true)
MasterclassApi masterclassApi(Ref ref) => HttpMasterclassApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
ContentApi contentApi(Ref ref) => HttpContentApi(ref.watch(dioProvider), locale: ProviderLocale(ref));

@Riverpod(keepAlive: true)
AgendaApi agendaApi(Ref ref) => HttpAgendaApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
InboxApi inboxApi(Ref ref) => HttpInboxApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
MeetingApi meetingApi(Ref ref) => HttpMeetingApi(
  ref.watch(dioProvider),
  locale: ProviderLocale(ref),
  accountId: () => _accountId(ref),
);

/// The bound account id from the cached session (chat needs it to tell my
/// messages from theirs).
Future<String?> _accountId(Ref ref) async {
  final raw = await ref.read(appDatabaseProvider).kvGet(sessionKvKey);
  return raw == null ? null : (jsonDecode(raw) as Map)['accountId'] as String?;
}

@Riverpod(keepAlive: true)
DirectoryApi directoryApi(Ref ref) => HttpDirectoryApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
ContactApi contactApi(Ref ref) => HttpContactApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
ProfileApi profileApi(Ref ref) => HttpProfileApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
AuthApi authApi(Ref ref) => HttpAuthApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
AnalyticsApi analyticsApi(Ref ref) => HttpAnalyticsApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
RatingApi ratingApi(Ref ref) => HttpRatingApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
QaApi qaApi(Ref ref) => HttpQaApi(ref.watch(dioProvider), locale: ProviderLocale(ref));

@Riverpod(keepAlive: true)
NpsApi npsApi(Ref ref) => HttpNpsApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
LeadApi leadApi(Ref ref) => HttpLeadApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
CheckinApi checkinApi(Ref ref) => HttpCheckinApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
SharedWithApi sharedWithApi(Ref ref) => HttpSharedWithApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
SafetyApi safetyApi(Ref ref) => HttpSafetyApi(ref.watch(dioProvider));

/// Provider overrides that swap the HTTP seam for the in-memory mock server.
/// `BACKEND=http` returns an empty list, so the defaults above apply.
List<Override> backendOverrides(String backend) {
  if (backend != 'mock') return const [];
  return [
    programApiProvider.overrideWith((ref) => MockProgramApi(ref.watch(mockServerProvider))),
    masterclassApiProvider.overrideWith((ref) => MockMasterclassApi(ref.watch(mockServerProvider))),
    contentApiProvider.overrideWith((ref) => MockContentApi(ref.watch(mockServerProvider))),
    agendaApiProvider.overrideWith((ref) => MockAgendaApi(ref.watch(mockServerProvider))),
    inboxApiProvider.overrideWith((ref) => MockInboxApi(ref.watch(mockServerProvider))),
    meetingApiProvider.overrideWith((ref) => MockMeetingApi(ref.watch(mockServerProvider))),
    directoryApiProvider.overrideWith((ref) => MockDirectoryApi(ref.watch(mockServerProvider))),
    contactApiProvider.overrideWith((ref) => MockContactApi(ref.watch(mockServerProvider))),
    profileApiProvider.overrideWith((ref) => MockProfileApi(ref.watch(mockServerProvider))),
    authApiProvider.overrideWith((ref) => MockAuthApi(ref.watch(mockServerProvider))),
    analyticsApiProvider.overrideWith((ref) => MockAnalyticsApi(ref.watch(mockServerProvider))),
    outboxTransportProvider.overrideWith((ref) => MockOutboxTransport(ref.watch(mockServerProvider))),
    ratingApiProvider.overrideWith((ref) => MockRatingApi(ref.watch(mockServerProvider))),
    qaApiProvider.overrideWith((ref) => MockQaApi(ref.watch(mockServerProvider))),
    npsApiProvider.overrideWith((ref) => MockNpsApi(ref.watch(mockServerProvider))),
    leadApiProvider.overrideWith((ref) => MockLeadApi(ref.watch(mockServerProvider))),
    checkinApiProvider.overrideWith((ref) => MockCheckinApi(ref.watch(mockServerProvider))),
    sharedWithApiProvider.overrideWith((ref) => MockSharedWithApi(ref.watch(mockServerProvider))),
    safetyApiProvider.overrideWith((ref) => MockSafetyApi(ref.watch(mockServerProvider))),
  ];
}
