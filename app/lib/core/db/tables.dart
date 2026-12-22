import 'package:drift/drift.dart';

/// Programme sessions (`GET /program`). Times are absolute instants (stored as
/// unix seconds by Drift, read back as UTC).
@DataClassName('SessionRow')
class Sessions extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()();
  TextColumn get title => text()();
  TextColumn get who => text()();
  DateTimeColumn get startsAt => dateTime()();
  DateTimeColumn get endsAt => dateTime()();
  TextColumn get loc => text()();
  TextColumn get interestsJson => text().withDefault(const Constant('[]'))();
  /// Programme speaker ids (2026-12-22): the reverse index behind the
  /// speaker view on the person screen — "which sessions is she on?".
  TextColumn get speakerIdsJson => text().withDefault(const Constant('[]'))();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get track => text().nullable()();
  TextColumn get room => text().nullable()();

  /// The published stage's own name, so the UI never has to fall back to the
  /// compiled-in "Main Stage, Hall A". Empty when the programme has no stage
  /// record for the session (the bundled fixtures).
  TextColumn get stageName => text().withDefault(const Constant(''))();
  IntColumn get capacity => integer().nullable()();
  IntColumn get baseBooked => integer().nullable()();
  TextColumn get pollJson => text().nullable()();
  BoolColumn get qaEnabled => boolean().withDefault(const Constant(false))();
  TextColumn get slidesUrl => text().nullable()();
  TextColumn get recordingUrl => text().nullable()();
  DateTimeColumn get materialsReleasedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SpeakerRow')
class Speakers extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get company => text().withDefault(const Constant(''))();
  TextColumn get photoUrl => text().nullable()();
  TextColumn get bio => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TrackRow')
class Tracks extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StageRow')
class Stages extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get kind => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RoomRow')
class Rooms extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get capacity => integer()();
  TextColumn get floor => text().withDefault(const Constant('1st floor'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MasterclassAvailabilityRow')
class MasterclassAvailabilities extends Table {
  TextColumn get sessionId => text()();
  IntColumn get capacity => integer()();
  IntColumn get bookedByOthers => integer()();
  IntColumn get waitlistCount => integer().withDefault(const Constant(0))();
  BoolColumn get waitlistEnabled => boolean().withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {sessionId};
}

/// The attendee's agenda; `pending` while the write sits in the outbox.
@DataClassName('AgendaItemRow')
class AgendaItems extends Table {
  TextColumn get sessionId => text()();
  TextColumn get kind => text()();
  BoolColumn get pending => boolean().withDefault(const Constant(false))();
  IntColumn get waitlistPosition => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {sessionId};
}

/// Directory people (`GET /directory`), plus contacts' cards and meeting
/// counterparts so a hidden profile still renders where it is referenced.
@DataClassName('AttendeeRow')
class Attendees extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get role => text()();
  TextColumn get groupId => text()();
  TextColumn get colorHex => text()();
  TextColumn get interestsJson => text().withDefault(const Constant('[]'))();
  /// Programme speaker ids (2026-12-22): the reverse index behind the
  /// speaker view on the person screen — "which sessions is she on?".
  TextColumn get speakerIdsJson => text().withDefault(const Constant('[]'))();
  TextColumn get busyJson => text().withDefault(const Constant('[]'))();
  TextColumn get photoUrl => text().nullable()();
  TextColumn get title => text().nullable()();
  TextColumn get company => text().nullable()();
  TextColumn get email => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// `GET /recommendations/people`, ranked; `reasonJson` = shared interest slugs.
@DataClassName('RecommendationRow')
class Recommendations extends Table {
  TextColumn get personId => text()();
  TextColumn get reasonJson => text().withDefault(const Constant('[]'))();
  IntColumn get score => integer().withDefault(const Constant(0))();
  IntColumn get rank => integer()();

  @override
  Set<Column> get primaryKey => {personId};
}

/// Meetings in both directions; `pending` while a write sits in the outbox.
@DataClassName('MeetingRow')
class Meetings extends Table {
  TextColumn get id => text()();
  TextColumn get personId => text()();
  TextColumn get direction => text()();
  TextColumn get status => text()();
  IntColumn get startMin => integer()();
  TextColumn get location => text()();
  TextColumn get locationId => text().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  IntColumn get tableNo => integer().nullable()();
  IntColumn get durationMin => integer().withDefault(const Constant(30))();
  IntColumn get unreadCount => integer().withDefault(const Constant(0))();
  BoolColumn get pending => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// `GET /meetings/:id/messages`; `pending` until the send is confirmed.
@DataClassName('ChatMessageRow')
class ChatMessages extends Table {
  TextColumn get id => text()();
  TextColumn get meetingId => text()();
  BoolColumn get fromMe => boolean()();
  TextColumn get kind => text().withDefault(const Constant('text'))();
  TextColumn get body => text()();
  DateTimeColumn get sentAt => dateTime()();
  DateTimeColumn get readAt => dateTime().nullable()();
  BoolColumn get pending => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('InboxItemRow')
class InboxItems extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get atLabel => text()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get read => boolean().withDefault(const Constant(false))();
  TextColumn get sessionId => text().nullable()();
  TextColumn get personId => text().nullable()();
  TextColumn get sponsor => text().nullable()();
  TextColumn get deepLink => text().nullable()();
  TextColumn get pushId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RatingRow')
class Ratings extends Table {
  TextColumn get sessionId => text()();
  IntColumn get stars => integer()();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get feedback => text().withDefault(const Constant(''))();
  BoolColumn get anonymous => boolean().withDefault(const Constant(true))();
  BoolColumn get pending => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {sessionId};
}

/// "People I met": the card lives in [Attendees]; this is when/how it was saved.
@DataClassName('ContactRow')
class Contacts extends Table {
  TextColumn get personId => text()();
  DateTimeColumn get metAt => dateTime()();
  TextColumn get source => text().withDefault(const Constant('scan'))();
  TextColumn get note => text().nullable()();
  BoolColumn get pending => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {personId};
}

/// Exhibitor leads (`GET /leads`) cached as the API row; `pending` while a
/// note / rating edit waits in the outbox. Wiped on sign-out.
@DataClassName('LeadRow')
class Leads extends Table {
  TextColumn get id => text()();
  TextColumn get json => text()();
  DateTimeColumn get scannedAt => dateTime()();
  BoolColumn get pending => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Content documents (lists, promo, kit, practical info…) as JSON with ETag + version.
@DataClassName('ContentDocRow')
class ContentDocs extends Table {
  TextColumn get key => text()();
  TextColumn get json => text()();
  TextColumn get etag => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {key};
}

/// Small key/value store for profile, flags and misc state. Never tokens.
@DataClassName('KvRow')
class Kv extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

/// Queued writes replayed in order with `Idempotency-Key` = [id].
@DataClassName('OutboxRow')
class Outbox extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get method => text()();
  TextColumn get path => text()();
  TextColumn get bodyJson => text().nullable()();
  TextColumn get tag => text().nullable()();
  IntColumn get priority => integer().withDefault(const Constant(0))();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextAttemptAt => dateTime()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get lastError => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SyncStateData')
class SyncState extends Table {
  TextColumn get collection => text()();
  TextColumn get etag => text().nullable()();
  DateTimeColumn get updatedSince => dateTime().nullable()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {collection};
}

/// Analytics waiting for `POST /analytics/batch`. Counters (`minute` set) are
/// bumped in place per kind/refId/minute; events (`minute` null) are appended.
/// Rows are deleted once a batch is accepted, so nothing here is ever PII.
@DataClassName('AnalyticsEventRow')
class AnalyticsEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get kind => text()();
  TextColumn get refId => text().nullable()();
  IntColumn get n => integer().withDefault(const Constant(1))();
  DateTimeColumn get minute => dateTime().nullable()();
  TextColumn get metaJson => text().nullable()();
  DateTimeColumn get occurredAt => dateTime()();
}
