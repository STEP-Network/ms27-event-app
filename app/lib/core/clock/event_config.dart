import 'package:timezone/timezone.dart' as tz;

/// `event_config.meetingHours`: the meeting window in minutes of the event day.
class MeetingHours {
  const MeetingHours({required this.from, required this.to, required this.stepMin});

  /// The plan's defaults when the document is unpublished: 08:00–18:30 / 5 min.
  static const fallback = MeetingHours(from: 8 * 60, to: 18 * 60 + 30, stepMin: 5);

  final int from;
  final int to;
  final int stepMin;

  factory MeetingHours.fromJson(Object? raw) {
    if (raw is! Map) return fallback;
    final j = raw.cast<String, Object?>();
    return MeetingHours(
      from: _minutes(j['from']) ?? fallback.from,
      to: _minutes(j['to']) ?? fallback.to,
      stepMin: _int(j['stepMin']) ?? fallback.stepMin,
    );
  }

  @override
  bool operator ==(Object other) => other is MeetingHours && other.from == from && other.to == to && other.stepMin == stepMin;

  @override
  int get hashCode => Object.hash(from, to, stepMin);

  @override
  String toString() => 'MeetingHours($from–$to/$stepMin)';
}

/// A whole number, or null when the value is absent or not a number at all.
int? _int(Object? value) => value is num ? value.toInt() : null;

/// `HH:MM` → minutes of day, or null when absent or malformed (`24:00` → 1440).
int? _minutes(Object? value) {
  final m = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch((value is String ? value : '').trim());
  if (m == null) return null;
  final h = int.parse(m[1]!);
  final min = int.parse(m[2]!);
  if (h > 24 || min > 59) return null;
  return h * 60 + min;
}

/// The editable `content/event_config` document: the event's calendar day, zone,
/// doors, meeting window, rating window and reminder lead.
///
/// Every field is parsed on its own and falls back to [fallback] when the
/// document is missing the key, has not been published yet, or carries a value
/// the app cannot read — the app must never fail to render because an admin
/// typed something odd. [EventDate] reads the live value through
/// [EventConfigScope]; widgets watch `eventConfigProvider`.
class EventConfig {
  const EventConfig({
    required this.isoDate,
    required this.timezoneName,
    required this.doorsOpenAt,
    required this.meetingHours,
    required this.reminderLeadMin,
    this.privacyPolicyUrl = defaultPrivacyPolicyUrl,
    this.syncInterval = defaultSyncInterval,
    this.suggestedSlots = const <int>[],
    this.ratingWindowClosesAt,
  });

  /// Thursday 28 January 2027, The Hangar, Copenhagen — the offline and
  /// first-launch default, used until the document has synced once.
  static const fallback = EventConfig(
    isoDate: '2027-01-28',
    timezoneName: 'Europe/Copenhagen',
    doorsOpenAt: '08:00',
    meetingHours: MeetingHours.fallback,
    reminderLeadMin: 10,
  );

  final String isoDate;
  final String timezoneName;
  final String doorsOpenAt;
  final MeetingHours meetingHours;
  final int reminderLeadMin;

  /// Where "Privacy policy" goes, from `event_config.privacyPolicyUrl`.
  ///
  /// Editable in the portal because the policy may move, and read on the very
  /// first screen a new attendee sees — which is also why there is a compiled
  /// default: a cold first launch may not have synced anything yet, and a
  /// policy link that is missing exactly when someone is deciding whether to
  /// sign up is the one moment it has to be there.
  final String privacyPolicyUrl;

  /// How often the app asks `/content/manifest` whether anything changed,
  /// from `pollIntervalSec.sync`. Organisers can tighten it for the event day
  /// and relax it afterwards without a release; [SyncEngine] picks a new value
  /// up on the tick after the document arrives.
  final Duration syncInterval;

  final List<int> suggestedSlots;
  final DateTime? ratingWindowClosesAt;

  /// The published policy on mediasummit.io, used until `event_config` says
  /// otherwise. Kept in sync with the seed in the portal's `lib/app/seed`.
  static const defaultPrivacyPolicyUrl = 'https://www.mediasummit.io/privatlivs-og-cookiepolitik';

  /// Shipped default, and the value used until `event_config` has synced once.
  static const defaultSyncInterval = Duration(seconds: 60);

  /// A published interval is clamped into this range. Below the floor a device
  /// would hammer the API and drain its battery for no benefit (the CDN caches
  /// the manifest for 20 s anyway); above the ceiling a typo — or a hostile
  /// value — could park a device for hours and look exactly like the content
  /// having stopped updating.
  static const minSyncInterval = Duration(seconds: 15);
  static const maxSyncInterval = Duration(minutes: 15);

  factory EventConfig.fromJson(Map<String, Object?>? json) {
    if (json == null) return fallback;
    final slots = json['suggestedSlots'];
    return EventConfig(
      isoDate: _iso(json['eventDate']) ?? fallback.isoDate,
      timezoneName: _zone(json['timezone']) ?? fallback.timezoneName,
      doorsOpenAt: _minutes(json['doorsOpenAt']) == null ? fallback.doorsOpenAt : (json['doorsOpenAt']! as String).trim(),
      meetingHours: MeetingHours.fromJson(json['meetingHours']),
      reminderLeadMin: _int(json['reminderLeadMin']) ?? fallback.reminderLeadMin,
      privacyPolicyUrl: _httpUrl(json['privacyPolicyUrl']) ?? defaultPrivacyPolicyUrl,
      syncInterval: _syncInterval(json['pollIntervalSec']),
      suggestedSlots: slots is! List ? const <int>[] : [for (final s in slots) ?_minutes(s)],
      ratingWindowClosesAt: DateTime.tryParse(json['ratingWindowClosesAt'] is String ? json['ratingWindowClosesAt']! as String : ''),
    );
  }

  /// An editable URL is only honoured when it is an absolute http(s) address
  /// with a host. The shared `isSafeExternalUrl` also allows `tel:` and
  /// `mailto:`, which would be nonsense here and, since this value arrives
  /// from the server, is a scheme nobody should be able to hand the launcher
  /// through a content document.
  static String? _httpUrl(Object? value) {
    final raw = (value is String ? value : '').trim();
    if (raw.isEmpty) return null;
    final uri = Uri.tryParse(raw);
    if (uri == null || !uri.isAbsolute || uri.host.isEmpty) return null;
    return uri.scheme == 'http' || uri.scheme == 'https' ? raw : null;
  }

  /// `pollIntervalSec.sync` in seconds, clamped; the default for anything
  /// missing, non-numeric or not finite.
  static Duration _syncInterval(Object? value) {
    final seconds = value is Map ? _int(value['sync']) : null;
    if (seconds == null || seconds <= 0) return defaultSyncInterval;
    final d = Duration(seconds: seconds);
    if (d < minSyncInterval) return minSyncInterval;
    if (d > maxSyncInterval) return maxSyncInterval;
    return d;
  }

  static String? _iso(Object? value) {
    final s = (value is String ? value : '').trim();
    return RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(s) ? s : null;
  }

  /// Only a zone the bundled tz database knows; anything else keeps the default.
  static String? _zone(Object? value) {
    final s = (value is String ? value : '').trim();
    if (s.isEmpty) return null;
    try {
      tz.getLocation(s);
      return s;
    } on Object {
      return null;
    }
  }

  int get year => int.parse(isoDate.substring(0, 4));
  int get month => int.parse(isoDate.substring(5, 7));
  int get day => int.parse(isoDate.substring(8, 10));

  tz.Location get location {
    try {
      return tz.getLocation(timezoneName);
    } on Object {
      return tz.getLocation(fallback.timezoneName);
    }
  }

  /// Midnight at the start of the event day.
  tz.TZDateTime get midnight => tz.TZDateTime(location, year, month, day);

  /// Midnight after the event day: from here on the app is "after the event".
  tz.TZDateTime get endOfDay => tz.TZDateTime(location, year, month, day + 1);

  /// Absolute instant for a minutes-of-day value on the event day.
  tz.TZDateTime at(int minutesOfDay) => midnight.add(Duration(minutes: minutesOfDay));

  /// Minutes of the event day for an instant (negative before, > 1440 after).
  int minutesOfDay(DateTime instant) => tz.TZDateTime.from(instant, location).difference(midnight).inMinutes;

  /// Midnight (event zone) of the calendar day a `YYYY-MM-DD` string names;
  /// the event day when the string is missing or malformed.
  tz.TZDateTime dayFromIso(String? iso) {
    final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch((iso ?? '').trim());
    if (m == null) return midnight;
    return tz.TZDateTime(location, int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
  }

  /// `HH:MM` on a given day (event zone) as a UTC instant. `24:00` is the
  /// following midnight.
  DateTime onDay(tz.TZDateTime dayMidnight, String hhmm) {
    final parts = hhmm.split(':');
    if (parts.length != 2) throw FormatException('Expected HH:MM', hhmm);
    return dayMidnight.add(Duration(hours: int.parse(parts[0]), minutes: int.parse(parts[1]))).toUtc();
  }

  /// Midnight (event zone) of the calendar day [instant] falls on there.
  tz.TZDateTime dayOf(DateTime instant) {
    final local = tz.TZDateTime.from(instant, location);
    return tz.TZDateTime(location, local.year, local.month, local.day);
  }

  /// True when [instant] falls on the event day in the event zone.
  bool isOnEventDay(DateTime instant) {
    final local = tz.TZDateTime.from(instant, location);
    return local.year == year && local.month == month && local.day == day;
  }

  @override
  bool operator ==(Object other) =>
      other is EventConfig &&
      other.isoDate == isoDate &&
      other.timezoneName == timezoneName &&
      other.doorsOpenAt == doorsOpenAt &&
      other.meetingHours == meetingHours &&
      other.reminderLeadMin == reminderLeadMin &&
      other.ratingWindowClosesAt == ratingWindowClosesAt &&
      other.suggestedSlots.join(',') == suggestedSlots.join(',');

  @override
  int get hashCode =>
      Object.hash(isoDate, timezoneName, doorsOpenAt, meetingHours, reminderLeadMin, ratingWindowClosesAt, suggestedSlots.join(','));

  @override
  String toString() => 'EventConfig($isoDate, $timezoneName, doors $doorsOpenAt)';
}

/// The synchronous view of [EventConfig] for code that cannot watch a provider
/// (model `fromJson`, pure logic, the mock server). Seeded from the cached
/// document in `bootstrap()` before the first frame and kept in step with
/// `eventConfigProvider` afterwards; [EventConfig.fallback] until then.
abstract final class EventConfigScope {
  static EventConfig _current = EventConfig.fallback;

  static EventConfig get current => _current;

  static void seed(EventConfig config) => _current = config;

  /// Back to the compiled-in default (tests, sign-out).
  static void reset() => _current = EventConfig.fallback;
}
