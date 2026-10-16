import 'dart:typed_data';

import '../../../core/models/models.dart';

abstract class ProfileRepository {
  Stream<Profile> watch();
  Future<Profile> current();

  /// Persists locally and queues the matching API writes (`PATCH /me`,
  /// `PUT /me/prefs`, `POST /me/onboarding/complete`) for what changed.
  Future<void> save(Profile profile);
  Future<void> update(Profile Function(Profile) change);

  /// Pulls `GET /me`; local edits still in the outbox win over the server copy.
  Future<void> refresh();

  /// Uploads a 512 px JPEG (`POST /me/photo`). The local copy shows at once; on
  /// failure the previous photo comes back and the error is rethrown.
  Future<void> uploadPhoto(Uint8List jpegBytes);

  /// Clears the photo locally and queues `DELETE /me/photo`.
  Future<void> removePhoto();
}
