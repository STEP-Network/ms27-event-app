// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_photo_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Busy / error state of a photo change. The screen picks and crops; this runs
/// the resize + upload (optimistic preview comes from the repository).

@ProviderFor(ProfilePhotoController)
final profilePhotoControllerProvider = ProfilePhotoControllerProvider._();

/// Busy / error state of a photo change. The screen picks and crops; this runs
/// the resize + upload (optimistic preview comes from the repository).
final class ProfilePhotoControllerProvider
    extends $NotifierProvider<ProfilePhotoController, AsyncValue<void>> {
  /// Busy / error state of a photo change. The screen picks and crops; this runs
  /// the resize + upload (optimistic preview comes from the repository).
  ProfilePhotoControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profilePhotoControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profilePhotoControllerHash();

  @$internal
  @override
  ProfilePhotoController create() => ProfilePhotoController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<void> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<void>>(value),
    );
  }
}

String _$profilePhotoControllerHash() =>
    r'b07af85820e638ca437fbceb8b78cacff2532bcc';

/// Busy / error state of a photo change. The screen picks and crops; this runs
/// the resize + upload (optimistic preview comes from the repository).

abstract class _$ProfilePhotoController extends $Notifier<AsyncValue<void>> {
  AsyncValue<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, AsyncValue<void>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, AsyncValue<void>>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
