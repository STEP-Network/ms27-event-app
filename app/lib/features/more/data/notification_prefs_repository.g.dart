// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_prefs_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notificationPrefsRepository)
final notificationPrefsRepositoryProvider =
    NotificationPrefsRepositoryProvider._();

final class NotificationPrefsRepositoryProvider
    extends
        $FunctionalProvider<
          NotificationPrefsRepository,
          NotificationPrefsRepository,
          NotificationPrefsRepository
        >
    with $Provider<NotificationPrefsRepository> {
  NotificationPrefsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationPrefsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationPrefsRepositoryHash();

  @$internal
  @override
  $ProviderElement<NotificationPrefsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationPrefsRepository create(Ref ref) {
    return notificationPrefsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationPrefsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationPrefsRepository>(value),
    );
  }
}

String _$notificationPrefsRepositoryHash() =>
    r'd86a782ad65f941af926c5516b12b224994d3b4c';

@ProviderFor(notificationPrefs)
final notificationPrefsProvider = NotificationPrefsProvider._();

final class NotificationPrefsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, bool>>,
          Map<String, bool>,
          Stream<Map<String, bool>>
        >
    with
        $FutureModifier<Map<String, bool>>,
        $StreamProvider<Map<String, bool>> {
  NotificationPrefsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationPrefsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationPrefsHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, bool>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, bool>> create(Ref ref) {
    return notificationPrefs(ref);
  }
}

String _$notificationPrefsHash() => r'445ed82a57e78e75a9d8b39d8b1e6df9c905840b';

@ProviderFor(sharedWith)
final sharedWithProvider = SharedWithProvider._();

final class SharedWithProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SharedCompany>>,
          List<SharedCompany>,
          Stream<List<SharedCompany>>
        >
    with
        $FutureModifier<List<SharedCompany>>,
        $StreamProvider<List<SharedCompany>> {
  SharedWithProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedWithProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedWithHash();

  @$internal
  @override
  $StreamProviderElement<List<SharedCompany>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<SharedCompany>> create(Ref ref) {
    return sharedWith(ref);
  }
}

String _$sharedWithHash() => r'025076baffa1ebc365da5e818b1c327c970e2ccf';
