// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_dao.dart';

// ignore_for_file: type=lint
mixin _$SessionsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SessionsTable get sessions => attachedDatabase.sessions;
  $MasterclassAvailabilitiesTable get masterclassAvailabilities =>
      attachedDatabase.masterclassAvailabilities;
  $AttendeesTable get attendees => attachedDatabase.attendees;
  $MeetingsTable get meetings => attachedDatabase.meetings;
  $StagesTable get stages => attachedDatabase.stages;
  $SpeakersTable get speakers => attachedDatabase.speakers;
  SessionsDaoManager get managers => SessionsDaoManager(this);
}

class SessionsDaoManager {
  final _$SessionsDaoMixin _db;
  SessionsDaoManager(this._db);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db.attachedDatabase, _db.sessions);
  $$MasterclassAvailabilitiesTableTableManager get masterclassAvailabilities =>
      $$MasterclassAvailabilitiesTableTableManager(
        _db.attachedDatabase,
        _db.masterclassAvailabilities,
      );
  $$AttendeesTableTableManager get attendees =>
      $$AttendeesTableTableManager(_db.attachedDatabase, _db.attendees);
  $$MeetingsTableTableManager get meetings =>
      $$MeetingsTableTableManager(_db.attachedDatabase, _db.meetings);
  $$StagesTableTableManager get stages =>
      $$StagesTableTableManager(_db.attachedDatabase, _db.stages);
  $$SpeakersTableTableManager get speakers =>
      $$SpeakersTableTableManager(_db.attachedDatabase, _db.speakers);
}
