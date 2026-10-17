import 'dart:typed_data';

import '../../../core/models/models.dart';

/// "People I met": scanned or saved contacts, vCard export.
abstract class ContactRepository {
  Stream<List<Contact>> watchContacts();

  /// `POST /contacts/scan` with a bare code or `ms27://c/<code>` link.
  Future<Contact> scan(String contactCode);

  /// Saves a directory person (`PUT /contacts/:id`), optimistic.
  Future<void> save(Person person);

  /// `DELETE /contacts/:id`, optimistic.
  Future<void> remove(String personId);

  /// vCard bytes for the share sheet.
  Future<Uint8List> exportVcf();

  Future<void> refresh();
}
