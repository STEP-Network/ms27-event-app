import 'dart:typed_data';

import '../../../core/models/models.dart';

abstract class ProfileRepository {
  Stream<Profile> watch();
  Future<Profile> current();

  /// Persists locally and queues the matching API writes (`PATCH /me`,
  /// `PUT /me/prefs`, `POST /me/onboarding/complete`) for what changed.
  Future<void> save(Profile profile);
  Future<void> update(Profile Function(Profile) change);

  /// Records the consent screen's answers (2026-12-14) and queues the one
  /// `PATCH /me` that carries them, stamped with this device's clock and the
  /// wording that was on screen. [leadSharing] is null when the question was
  /// not put — the purchase had already answered it — and a null must not be
  /// read as a refusal.
  /// Records that she was shown the data notice. No answers: since
  /// 2026-12-16 the ticket terms settle the attendee list, and an address is
  /// released when a stand asks or a meeting is accepted.
  Future<void> answerConsent({DateTime? at});

  /// Pulls `GET /me`; local edits still in the outbox win over the server copy.
  Future<void> refresh();

  /// Uploads a 512 px JPEG (`POST /me/photo`). The local copy shows at once; on
  /// failure the previous photo comes back and the error is rethrown.
  Future<void> uploadPhoto(Uint8List jpegBytes);

  /// Clears the photo locally and queues `DELETE /me/photo`.
  Future<void> removePhoto();
}
