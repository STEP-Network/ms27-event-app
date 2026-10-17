import 'dart:typed_data';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/cached_profile_repository.dart';
import 'photo_pipeline.dart';

part 'profile_photo_controller.g.dart';

/// Busy / error state of a photo change. The screen picks and crops; this runs
/// the resize + upload (optimistic preview comes from the repository).
@riverpod
class ProfilePhotoController extends _$ProfilePhotoController {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<bool> useImage(Uint8List bytes) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final jpeg = await processProfilePhoto(bytes);
      await ref.read(profileRepositoryProvider).uploadPhoto(jpeg);
    });
    return !state.hasError;
  }

  Future<void> remove() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(profileRepositoryProvider).removePhoto());
  }
}
