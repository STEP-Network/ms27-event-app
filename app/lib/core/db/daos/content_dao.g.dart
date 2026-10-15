// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_dao.dart';

// ignore_for_file: type=lint
mixin _$ContentDaoMixin on DatabaseAccessor<AppDatabase> {
  $ContentDocsTable get contentDocs => attachedDatabase.contentDocs;
  $SyncStateTable get syncState => attachedDatabase.syncState;
  ContentDaoManager get managers => ContentDaoManager(this);
}

class ContentDaoManager {
  final _$ContentDaoMixin _db;
  ContentDaoManager(this._db);
  $$ContentDocsTableTableManager get contentDocs =>
      $$ContentDocsTableTableManager(_db.attachedDatabase, _db.contentDocs);
  $$SyncStateTableTableManager get syncState =>
      $$SyncStateTableTableManager(_db.attachedDatabase, _db.syncState);
}
