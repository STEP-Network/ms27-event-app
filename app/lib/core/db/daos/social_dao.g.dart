// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_dao.dart';

// ignore_for_file: type=lint
mixin _$SocialDaoMixin on DatabaseAccessor<AppDatabase> {
  $AttendeesTable get attendees => attachedDatabase.attendees;
  $MeetingsTable get meetings => attachedDatabase.meetings;
  $ChatMessagesTable get chatMessages => attachedDatabase.chatMessages;
  $ContactsTable get contacts => attachedDatabase.contacts;
  $RecommendationsTable get recommendations => attachedDatabase.recommendations;
  SocialDaoManager get managers => SocialDaoManager(this);
}

class SocialDaoManager {
  final _$SocialDaoMixin _db;
  SocialDaoManager(this._db);
  $$AttendeesTableTableManager get attendees =>
      $$AttendeesTableTableManager(_db.attachedDatabase, _db.attendees);
  $$MeetingsTableTableManager get meetings =>
      $$MeetingsTableTableManager(_db.attachedDatabase, _db.meetings);
  $$ChatMessagesTableTableManager get chatMessages =>
      $$ChatMessagesTableTableManager(_db.attachedDatabase, _db.chatMessages);
  $$ContactsTableTableManager get contacts =>
      $$ContactsTableTableManager(_db.attachedDatabase, _db.contacts);
  $$RecommendationsTableTableManager get recommendations =>
      $$RecommendationsTableTableManager(
        _db.attachedDatabase,
        _db.recommendations,
      );
}
