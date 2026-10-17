// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engagement_dao.dart';

// ignore_for_file: type=lint
mixin _$EngagementDaoMixin on DatabaseAccessor<AppDatabase> {
  $RatingsTable get ratings => attachedDatabase.ratings;
  $LeadsTable get leads => attachedDatabase.leads;
  EngagementDaoManager get managers => EngagementDaoManager(this);
}

class EngagementDaoManager {
  final _$EngagementDaoMixin _db;
  EngagementDaoManager(this._db);
  $$RatingsTableTableManager get ratings =>
      $$RatingsTableTableManager(_db.attachedDatabase, _db.ratings);
  $$LeadsTableTableManager get leads =>
      $$LeadsTableTableManager(_db.attachedDatabase, _db.leads);
}
