import 'dart:typed_data';

import '../models/models.dart';

/// Phase-3 seams: directory, recommendations, meetings + chat, contacts, inbox.
/// Shapes follow `docs/attendee-api.openapi.json` (1.0.0-phase3).

/// One page of `GET /directory`.
class DirectoryPage {
  const DirectoryPage({required this.people, this.nextCursor});

  factory DirectoryPage.fromJson(Map<String, Object?> body) => DirectoryPage(
    people: [for (final j in (body['people'] as List?) ?? const []) Person.fromApiJson((j! as Map).cast<String, Object?>())],
    nextCursor: body['nextCursor'] as String?,
  );

  final List<Person> people;
  final String? nextCursor;
}

/// `GET /directory/:id`: the person, my open meeting with them, whether saved.
class PersonDetail {
  const PersonDetail({required this.person, this.meetingId, this.meetingStatus, required this.isContact});

  factory PersonDetail.fromJson(Map<String, Object?> body) {
    final m = body['meeting'] as Map?;
    return PersonDetail(
      person: Person.fromApiJson((body['person']! as Map).cast<String, Object?>()),
      meetingId: m?['id'] as String?,
      meetingStatus: m == null ? null : MeetingStatus.fromApi(m['status'] as String?),
      isContact: body['isContact'] == true,
    );
  }

  final Person person;
  final String? meetingId;
  final MeetingStatus? meetingStatus;
  final bool isContact;
}

abstract class DirectoryApi {
  /// `GET /directory?q&group&cursor` (visible accounts + published speakers).
  Future<DirectoryPage> fetchDirectory({String? q, String? group, String? cursor});

  /// `GET /directory/:id` → 404 `not_found` for hidden or unknown ids.
  Future<PersonDetail> fetchPerson(String id);

  /// `GET /recommendations/people` (max 3, with reasons).
  Future<List<Recommendation>> fetchRecommendations();
}

/// One suggested slot of `GET /meetings/availability?with=`.
class SlotAvailability {
  const SlotAvailability({required this.startMin, required this.busyForMe, required this.busyForThem});
  final int startMin;
  final bool busyForMe;
  final bool busyForThem;

  bool get free => !busyForMe && !busyForThem;
}

/// `GET /meetings/availability?with=`: the window plus the suggested slots.
class MeetingAvailability {
  const MeetingAvailability({required this.fromMin, required this.toMin, required this.stepMin, required this.durationMin, required this.slots});

  factory MeetingAvailability.fromJson(Map<String, Object?> body, {required int Function(String iso) minutesOf}) {
    final w = (body['window'] as Map?)?.cast<String, Object?>() ?? const {};
    return MeetingAvailability(
      fromMin: _hm(w['from'] as String?, 8 * 60),
      toMin: _hm(w['to'] as String?, 18 * 60 + 30),
      stepMin: (w['stepMin'] as num?)?.toInt() ?? 5,
      durationMin: (body['durationMin'] as num?)?.toInt() ?? meetingDurationMinutes,
      slots: [
        for (final j in (body['slots'] as List?) ?? const [])
          SlotAvailability(
            startMin: minutesOf((j as Map)['startsAt'] as String),
            busyForMe: j['busyForMe'] == true,
            busyForThem: j['busyForThem'] == true,
          ),
      ],
    );
  }

  static int _hm(String? s, int fallback) {
    if (s == null) return fallback;
    final p = s.split(':');
    return p.length == 2 ? int.parse(p[0]) * 60 + int.parse(p[1]) : fallback;
  }

  final int fromMin;
  final int toMin;
  final int stepMin;
  final int durationMin;
  final List<SlotAvailability> slots;
}

/// `GET /meeting-locations/availability`: free tables per location id.
class LocationAvailability {
  const LocationAvailability({required this.startMin, required this.freeTables, required this.tableCount});

  factory LocationAvailability.fromJson(Map<String, Object?> body, {required int startMin}) => LocationAvailability(
    startMin: startMin,
    freeTables: {for (final j in (body['locations'] as List?) ?? const []) (j as Map)['id'] as String: ((j['freeTables'] as num?)?.toInt() ?? 0)},
    tableCount: {for (final j in (body['locations'] as List?) ?? const []) (j as Map)['id'] as String: ((j['tableCount'] as num?)?.toInt() ?? 0)},
  );

  final int startMin;
  final Map<String, int> freeTables;
  final Map<String, int> tableCount;
}

abstract class MeetingApi {
  Future<List<Meeting>> fetchMeetings();
  Future<MeetingAvailability> fetchAvailability({required String withId});
  Future<List<MeetingLocation>> fetchLocations();
  Future<LocationAvailability> fetchLocationAvailability({required int startMin, int durationMin = meetingDurationMinutes});

  /// `GET /meetings/:id/messages?after=`.
  Future<List<ChatMessage>> fetchMessages(String meetingId, {DateTime? after});
}

abstract class ContactApi {
  Future<List<Contact>> fetchContacts();

  /// `POST /contacts/scan {contactCode}` → 201 new / 200 existing; 404 unknown
  /// code, 409 `conflict` for your own code.
  Future<Contact> scan(String contactCode);

  /// `GET /contacts.vcf` as bytes (vCard 3.0, `text/vcard`).
  Future<Uint8List> fetchVcf();
}

/// One page of `GET /inbox`.
class InboxPage {
  const InboxPage({required this.items, required this.unreadCount, this.nextCursor});

  factory InboxPage.fromJson(Map<String, Object?> body) => InboxPage(
    items: [for (final j in (body['items'] as List?) ?? const []) InboxItem.fromApiJson((j! as Map).cast<String, Object?>())],
    unreadCount: (body['unreadCount'] as num?)?.toInt() ?? 0,
    nextCursor: body['nextCursor'] as String?,
  );

  final List<InboxItem> items;
  final int unreadCount;
  final String? nextCursor;
}

abstract class InboxApi {
  Future<InboxPage> fetchInbox({String? cursor});
}
