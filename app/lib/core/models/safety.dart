/// Reporting and blocking another attendee (2026-12-14).
///
/// Deliberately short lists and plain data: everything the app knows about a
/// block is who and when, and everything it knows about a report is that it
/// was filed. There is no state to read back — the organisers' queue is not
/// visible here, and nothing ever tells the person who was reported.
library;

/// Why somebody is being reported. Kept to five, because a longer list asks
/// the reporter to classify what happened to her before she can ask for help;
/// `other` plus the note covers the rest. Mirrors `app.abuse_reason`.
enum ReportReason {
  harassment('harassment'),
  spam('spam'),
  impersonation('impersonation'),
  inappropriateContent('inappropriate_content'),
  other('other');

  const ReportReason(this.apiName);

  final String apiName;
}

/// One person I have blocked. Never anybody who blocked me: listing those
/// would be exactly the disclosure the server's identical 404 avoids.
class BlockedPerson {
  const BlockedPerson({required this.accountId, required this.name, required this.blockedAt, this.company});

  factory BlockedPerson.fromJson(Map<String, Object?> j) => BlockedPerson(
    accountId: (j['accountId'] as String?) ?? '',
    name: (j['displayName'] as String?) ?? '',
    company: j['company'] as String?,
    blockedAt: DateTime.tryParse((j['blockedAt'] as String?) ?? '') ?? DateTime.now(),
  );

  final String accountId;
  final String name;
  final String? company;
  final DateTime blockedAt;

  Map<String, Object?> toJson() => {
    'accountId': accountId,
    'displayName': name,
    'company': ?company,
    'blockedAt': blockedAt.toUtc().toIso8601String(),
  };
}
