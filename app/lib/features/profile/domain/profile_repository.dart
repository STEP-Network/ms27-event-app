import '../../../core/models/models.dart';

abstract class ProfileRepository {
  Stream<Profile> watch();
  Future<Profile> current();
  Future<void> save(Profile profile);
  Future<void> update(Profile Function(Profile) change);
}
