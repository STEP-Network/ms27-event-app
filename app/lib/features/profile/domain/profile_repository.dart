import 'dart:typed_data';

import '../../../core/models/models.dart';

abstract class ProfileRepository {
  Stream<Profile> watch();
  Future<Profile> current();

  /// Persists locally and queues the matching API writes (`PATCH /me`,
  /// `PUT /me/prefs`, `POST /me/onboarding/complete`) for what changed.
  Future<void> save(Profile profile);
  Future<void> update(Profile Function(Profile) change);

  /// Records that she was shown the data notice, stamped with this device's
  /// clock and the wording that was on screen. No answers: since
  /// 2026-12-16 the ticket terms settle the attendee list, and an address is
  /// released when a stand asks or a meeting is accepted.
  Future<void> answerConsent({DateTime? at});

  /// Records that she asked to be left off the attendee list (art. 21) and
  /// queues `POST /me/directory-objection`. One way: the organisers still
  /// owe the sponsors who already hold the list a correction, and a request
  /// that could be taken back would leave that correction chasing nothing.
  Future<void> objectToDirectory({DateTime? at});

  /// Pulls `GET /me`; local edits still in the outbox win over the server copy.
  Future<void> refresh();

  /// Uploads a 512 px JPEG (`POST /me/photo`). The local copy shows at once; on
  /// failure the previous photo comes back and the error is rethrown.
  Future<void> uploadPhoto(Uint8List jpegBytes);

  /// Clears the photo locally and queues `DELETE /me/photo`.
  Future<void> removePhoto();
}
