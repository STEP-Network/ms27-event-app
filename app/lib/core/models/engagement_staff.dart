// Phase-4 staff-side shapes (`docs/attendee-api.openapi.json`): exhibitor
// leads, organiser check-in and the attendee's GDPR "shared with" list.

/// `LeadSharedFields`: the snapshot the sponsor lawfully received.
class LeadSharedFields {
  const LeadSharedFields({required this.name, this.title, this.company, required this.email});

  factory LeadSharedFields.fromJson(Map<String, Object?> j) => LeadSharedFields(
    name: (j['name'] as String?) ?? '',
    title: j['title'] as String?,
    company: j['company'] as String?,
    email: (j['email'] as String?) ?? '',
  );

  final String name;
  final String? title;
  final String? company;
  final String email;

  Map<String, Object?> toJson() => {'name': name, 'title': title, 'company': company, 'email': email};

  String get roleLine => [title, company].whereType<String>().where((s) => s.isNotEmpty).join(', ');
}

/// Where a scan stands with the attendee (2026-12-16).
///
/// Three values, not a boolean, because `pending` is the one the stand most
/// needs and the one `consentGranted: false` cannot express: she has not
/// refused, she has not answered yet. Telling the stand "no" there sends
/// them away when the right move is to ask her to look at her phone.
enum LeadDecision {
  pending,
  approved,
  declined;

  static LeadDecision parse(Object? raw) => switch (raw) {
    'approved' => LeadDecision.approved,
    'declined' => LeadDecision.declined,
    _ => LeadDecision.pending,
  };

  String get apiName => name;
}

/// `Lead`. [pending] is local (note / rating edit waiting in the outbox).
class Lead {
  const Lead({
    required this.id,
    required this.ticketId,
    this.attendeeId,
    this.decision = LeadDecision.pending,
    this.decidedAt,
    this.consentGranted = false,
    this.sharedFields,
    this.note,
    this.rating,
    required this.scannedAt,
    this.updatedAt,
    this.pending = false,
  });

  factory Lead.fromJson(Map<String, Object?> j) => Lead(
    id: j['id']! as String,
    ticketId: (j['ticketId'] as String?) ?? '',
    attendeeId: j['attendeeId'] as String?,
    decision: LeadDecision.parse(j['decision']),
    decidedAt: DateTime.tryParse((j['decidedAt'] as String?) ?? '')?.toLocal(),
    consentGranted: j['consentGranted'] == true,
    sharedFields: j['sharedFields'] is Map ? LeadSharedFields.fromJson((j['sharedFields']! as Map).cast<String, Object?>()) : null,
    note: j['note'] as String?,
    rating: j['rating'] as String?,
    scannedAt: DateTime.tryParse((j['scannedAt'] as String?) ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse((j['updatedAt'] as String?) ?? ''),
    pending: j['pending'] == true,
  );

  final String id;
  final String ticketId;
  final String? attendeeId;
  final LeadDecision decision;
  final DateTime? decidedAt;
  final bool consentGranted;
  final LeadSharedFields? sharedFields;
  final String? note;
  final String? rating;
  final DateTime scannedAt;
  final DateTime? updatedAt;
  final bool pending;

  /// `MS27-6F1A2B3C`: what the sponsor sees for a non-consented scan.
  String get ticketRef => 'MS27-${ticketId.replaceAll('-', '').substring(0, ticketId.replaceAll('-', '').length.clamp(0, 8)).toUpperCase()}';

  /// Name when shared, else the ticket reference.
  String get displayName => sharedFields?.name.isNotEmpty == true ? sharedFields!.name : ticketRef;

  Map<String, Object?> toJson() => {
    'id': id,
    'ticketId': ticketId,
    'attendeeId': attendeeId,
    'decision': decision.apiName,
    'decidedAt': decidedAt?.toUtc().toIso8601String(),
    'consentGranted': consentGranted,
    'sharedFields': sharedFields?.toJson(),
    'note': note,
    'rating': rating,
    'scannedAt': scannedAt.toUtc().toIso8601String(),
    'updatedAt': (updatedAt ?? scannedAt).toUtc().toIso8601String(),
    'pending': pending,
  };

  Lead copyWith({String? Function()? note, String? Function()? rating, bool? pending}) => Lead(
    id: id,
    ticketId: ticketId,
    attendeeId: attendeeId,
    decision: decision,
    decidedAt: decidedAt,
    consentGranted: consentGranted,
    sharedFields: sharedFields,
    note: note == null ? this.note : note(),
    rating: rating == null ? this.rating : rating(),
    scannedAt: scannedAt,
    updatedAt: updatedAt,
    pending: pending ?? this.pending,
  );

  /// Case-insensitive match on name, company, email, note or ticket ref.
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return [sharedFields?.name, sharedFields?.company, sharedFields?.email, note, ticketRef].whereType<String>().any((s) => s.toLowerCase().contains(q));
  }
}

/// `CheckinScan`: only name, company, ticket type and photo leave the server.
class CheckinResult {
  const CheckinResult({
    required this.firstName,
    required this.lastName,
    this.company,
    this.ticketType,
    this.photoUrl,
    this.alreadyCheckedIn = false,
    this.checkedInAt,
    this.queued = false,
  });

  factory CheckinResult.fromJson(Map<String, Object?> j) {
    final t = (j['ticket'] as Map?)?.cast<String, Object?>() ?? const {};
    return CheckinResult(
      firstName: (t['firstName'] as String?) ?? '',
      lastName: (t['lastName'] as String?) ?? '',
      company: t['company'] as String?,
      ticketType: t['ticketType'] as String?,
      photoUrl: t['photoUrl'] as String?,
      alreadyCheckedIn: j['alreadyCheckedIn'] == true,
      checkedInAt: DateTime.tryParse((j['checkedInAt'] as String?) ?? ''),
    );
  }

  /// Offline: the scan is queued in the outbox and replays idempotently.
  const CheckinResult.queued() : this(firstName: '', lastName: '', queued: true);

  final String firstName;
  final String lastName;
  final String? company;
  final String? ticketType;
  final String? photoUrl;
  final bool alreadyCheckedIn;
  final DateTime? checkedInAt;
  final bool queued;

  String get name => '$firstName $lastName'.trim();
}

class CheckinStats {
  const CheckinStats({this.tickets = 0, this.checkedIn = 0, this.bound = 0});

  factory CheckinStats.fromJson(Map<String, Object?> j) => CheckinStats(
    tickets: (j['tickets'] as num?)?.toInt() ?? 0,
    checkedIn: (j['checkedIn'] as num?)?.toInt() ?? 0,
    bound: (j['bound'] as num?)?.toInt() ?? 0,
  );

  final int tickets;
  final int checkedIn;
  final int bound;

  CheckinStats bump() => CheckinStats(tickets: tickets, checkedIn: checkedIn + 1, bound: bound);
}

/// One row of `GET /me/shared-with`.
class SharedCompany {
  const SharedCompany({required this.id, required this.name, required this.sharedAt, this.leadId = '', this.standNo});

  factory SharedCompany.fromJson(Map<String, Object?> j) => SharedCompany(
    id: (j['id'] as String?) ?? '',
    leadId: (j['leadId'] as String?) ?? '',
    name: (j['name'] as String?) ?? '',
    sharedAt: DateTime.tryParse((j['sharedAt'] as String?) ?? '') ?? DateTime.now(),
    standNo: j['standNo'] as String?,
  );

  final String id;

  /// The lead row behind the share — what a withdrawal addresses (2026-12-22).
  final String leadId;
  final String name;
  final DateTime sharedAt;
  final String? standNo;

  Map<String, Object?> toJson() => {'id': id, 'leadId': leadId, 'name': name, 'sharedAt': sharedAt.toUtc().toIso8601String(), 'standNo': ?standNo};
}

/// A stand that has scanned her badge and is waiting for an answer
/// (2026-12-16).
///
/// The scan shares nothing. This is the request, and [willShare] is exactly
/// what approving would release — computed by the server from her profile as
/// it stands right now, so what the sheet promises is what the stand gets.
class LeadRequest {
  const LeadRequest({
    required this.id,
    required this.companyId,
    required this.companyName,
    required this.scannedAt,
    required this.willShare,
  });

  factory LeadRequest.fromJson(Map<String, Object?> j) => LeadRequest(
    id: (j['id'] as String?) ?? '',
    companyId: (j['companyId'] as String?) ?? '',
    companyName: (j['companyName'] as String?) ?? '',
    scannedAt: DateTime.tryParse((j['scannedAt'] as String?) ?? '')?.toLocal() ?? DateTime.now(),
    willShare: LeadSharedFields.fromJson(((j['willShare'] as Map?) ?? const {}).cast<String, Object?>()),
  );

  final String id;
  final String companyId;
  final String companyName;
  final DateTime scannedAt;
  final LeadSharedFields willShare;

  Map<String, Object?> toJson() => {
    'id': id,
    'companyId': companyId,
    'companyName': companyName,
    'scannedAt': scannedAt.toUtc().toIso8601String(),
    'willShare': willShare.toJson(),
  };
}
