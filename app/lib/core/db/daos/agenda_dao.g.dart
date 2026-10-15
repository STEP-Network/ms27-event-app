// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agenda_dao.dart';

// ignore_for_file: type=lint
mixin _$AgendaDaoMixin on DatabaseAccessor<AppDatabase> {
  $AgendaItemsTable get agendaItems => attachedDatabase.agendaItems;
  $RatingsTable get ratings => attachedDatabase.ratings;
  AgendaDaoManager get managers => AgendaDaoManager(this);
}

class AgendaDaoManager {
  final _$AgendaDaoMixin _db;
  AgendaDaoManager(this._db);
  $$AgendaItemsTableTableManager get agendaItems =>
      $$AgendaItemsTableTableManager(_db.attachedDatabase, _db.agendaItems);
  $$RatingsTableTableManager get ratings =>
      $$RatingsTableTableManager(_db.attachedDatabase, _db.ratings);
}
