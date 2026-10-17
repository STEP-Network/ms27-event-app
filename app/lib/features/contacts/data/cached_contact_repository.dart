import 'dart:typed_data';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/logic/vcard.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../domain/contact_repository.dart';

part 'cached_contact_repository.g.dart';

class CachedContactRepository implements ContactRepository {
  CachedContactRepository(this._db, this._api, this._outbox) {
    _outbox.onComplete('contact', _onComplete);
  }

  final AppDatabase _db;
  final ContactApi _api;
  final OutboxWorker _outbox;

  @override
  Stream<List<Contact>> watchContacts() => _db.socialDao.watchContacts();

  @override
  Future<Contact> scan(String contactCode) async {
    final c = await _api.scan(contactCode.trim());
    await _db.socialDao.upsertContact(c);
    return c;
  }

  @override
  Future<void> save(Person person) async {
    await _db.socialDao.upsertContact(Contact(person: person, metAt: DateTime.now(), source: 'profile', pending: true));
    await _outbox.enqueue(method: 'PUT', path: '/contacts/${person.id}', body: const {}, tag: 'contact:save:${person.id}');
  }

  @override
  Future<void> remove(String personId) async {
    await _db.socialDao.deleteContact(personId);
    await _outbox.enqueue(method: 'DELETE', path: '/contacts/$personId', tag: 'contact:remove:$personId');
  }

  /// The server's vCard when reachable; else built here from the cache (same
  /// fields, same escaping) so export works offline too.
  @override
  Future<Uint8List> exportVcf() async {
    try {
      final bytes = await _api.fetchVcf();
      if (bytes.isNotEmpty) return bytes;
    } catch (_) {}
    final contacts = await watchContacts().first;
    return Uint8List.fromList(
      buildVcf([
        for (final c in contacts) VcardContact(name: c.person.name, title: c.person.title, company: c.person.company, email: c.person.email, photoUrl: c.person.photoUrl, note: c.note),
      ]).codeUnits,
    );
  }

  @override
  Future<void> refresh() async => _db.socialDao.replaceContacts(await _api.fetchContacts());

  Future<void> _onComplete(OutboxRow row, OutboxResult result) async {
    final parts = row.tag!.split(':');
    if (parts.length < 3) return;
    final personId = parts[2];
    if (result.isOk) {
      if (parts[1] == 'save' && result.body != null && result.body!['person'] != null) {
        await _db.socialDao.upsertContact(Contact.fromApiJson(result.body!));
      } else {
        await _db.socialDao.setContactPending(personId, pending: false);
      }
      return;
    }
    if (parts[1] == 'save') await _db.socialDao.deleteContact(personId);
  }
}

@Riverpod(keepAlive: true)
ContactRepository contactRepository(Ref ref) =>
    CachedContactRepository(ref.watch(appDatabaseProvider), ref.watch(contactApiProvider), ref.watch(outboxWorkerProvider));

@Riverpod(keepAlive: true)
Stream<List<Contact>> contacts(Ref ref) => ref.watch(contactRepositoryProvider).watchContacts();

@riverpod
Map<String, Contact> contactsById(Ref ref) => {
  for (final c in ref.watch(contactsProvider).value ?? const <Contact>[]) c.personId: c,
};
