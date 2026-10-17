import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../clock/event_date.dart';
import '../data/apis.dart';
import '../models/models.dart';
import 'dio_client.dart';
import 'http_program_api.dart';

/// `/directory`, `/directory/:id`, `/recommendations/people`.
class HttpDirectoryApi implements DirectoryApi {
  HttpDirectoryApi(this.dio);
  final Dio dio;

  @override
  Future<DirectoryPage> fetchDirectory({String? q, String? group, String? cursor}) => guard(() async {
    final res = await dio.get<Object?>(
      '/directory',
      queryParameters: {
        if (q != null && q.trim().isNotEmpty) 'q': q.trim(),
        if (group != null && group.isNotEmpty && group != 'all') 'group': group,
        'cursor': ?cursor,
        'limit': 100,
      },
    );
    return DirectoryPage.fromJson(bodyOf(res));
  });

  @override
  Future<PersonDetail> fetchPerson(String id) =>
      guard(() async => PersonDetail.fromJson(bodyOf(await dio.get<Object?>('/directory/${Uri.encodeComponent(id)}'))));

  @override
  Future<List<Recommendation>> fetchRecommendations() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/recommendations/people'));
    return [for (final j in (body['people'] as List?) ?? const []) Recommendation.fromApiJson((j! as Map).cast<String, Object?>())];
  });
}

/// `/meetings*` and `/meeting-locations*` reads. Writes travel through the
/// outbox (`POST /meetings`, `/:id/accept|decline|propose|cancel`, messages).
class HttpMeetingApi implements MeetingApi {
  HttpMeetingApi(this.dio, {this.locale = const FixedLocale('en'), required this.accountId});

  final Dio dio;
  final LocaleSource locale;
  final Future<String?> Function() accountId;

  @override
  Future<List<Meeting>> fetchMeetings() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/meetings'));
    return [for (final j in (body['meetings'] as List?) ?? const []) Meeting.fromApiJson((j! as Map).cast<String, Object?>(), locale: locale.code)];
  });

  @override
  Future<MeetingAvailability> fetchAvailability({required String withId}) => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/meetings/availability', queryParameters: {'with': withId}));
    return MeetingAvailability.fromJson(body, minutesOf: (iso) => EventDate.minutesOfDay(DateTime.parse(iso)));
  });

  @override
  Future<List<MeetingLocation>> fetchLocations() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/meeting-locations'));
    return [for (final j in (body['locations'] as List?) ?? const []) MeetingLocation.fromApiJson((j! as Map).cast<String, Object?>(), locale: locale.code)];
  });

  @override
  Future<LocationAvailability> fetchLocationAvailability({required int startMin, int durationMin = meetingDurationMinutes}) => guard(() async {
    final body = bodyOf(
      await dio.get<Object?>('/meeting-locations/availability', queryParameters: {'startsAt': Meeting.startsAtIsoFor(startMin), 'durationMin': durationMin}),
    );
    return LocationAvailability.fromJson(body, startMin: startMin);
  });

  @override
  Future<List<ChatMessage>> fetchMessages(String meetingId, {DateTime? after}) => guard(() async {
    final me = await accountId() ?? '';
    final body = bodyOf(
      await dio.get<Object?>('/meetings/${Uri.encodeComponent(meetingId)}/messages', queryParameters: {'after': ?after?.toUtc().toIso8601String(), 'limit': 200}),
    );
    return [for (final j in (body['messages'] as List?) ?? const []) ChatMessage.fromApiJson((j! as Map).cast<String, Object?>(), myAccountId: me)];
  });
}

/// `/contacts*`. Removal and notes go through the outbox; the scan needs its
/// answer right away (the toast names the person), so it is a direct call.
class HttpContactApi implements ContactApi {
  HttpContactApi(this.dio);
  final Dio dio;

  @override
  Future<List<Contact>> fetchContacts() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/contacts'));
    return [for (final j in (body['contacts'] as List?) ?? const []) Contact.fromApiJson((j! as Map).cast<String, Object?>())];
  });

  @override
  Future<Contact> scan(String contactCode) => guard(() async {
    final res = await dio.post<Object?>('/contacts/scan', data: {'contactCode': contactCode}, options: Options(headers: {'Idempotency-Key': 'scan-${DateTime.now().microsecondsSinceEpoch}'}));
    return Contact.fromApiJson(bodyOf(res));
  });

  @override
  Future<Uint8List> fetchVcf() => guard(() async {
    final res = await dio.get<List<int>>('/contacts.vcf', options: Options(responseType: ResponseType.bytes, headers: {'Accept': 'text/vcard'}));
    return Uint8List.fromList(res.data ?? const []);
  });
}

/// `GET /inbox?cursor`. Read marks and push-opened pings go through the outbox.
class HttpInboxApi implements InboxApi {
  HttpInboxApi(this.dio);
  final Dio dio;

  @override
  Future<InboxPage> fetchInbox({String? cursor}) => guard(() async {
    final res = await dio.get<Object?>('/inbox', queryParameters: {'cursor': ?cursor, 'limit': 100});
    return InboxPage.fromJson(bodyOf(res));
  });
}
