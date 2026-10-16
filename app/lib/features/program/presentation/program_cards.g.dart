// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_cards.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Prototype `st.kitDismissed`, persisted.

@ProviderFor(KitCardDismissed)
final kitCardDismissedProvider = KitCardDismissedProvider._();

/// Prototype `st.kitDismissed`, persisted.
final class KitCardDismissedProvider
    extends $NotifierProvider<KitCardDismissed, bool> {
  /// Prototype `st.kitDismissed`, persisted.
  KitCardDismissedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kitCardDismissedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kitCardDismissedHash();

  @$internal
  @override
  KitCardDismissed create() => KitCardDismissed();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$kitCardDismissedHash() => r'c9168a199b48063bab5c88b1e2c066fd56c9fc37';

/// Prototype `st.kitDismissed`, persisted.

abstract class _$KitCardDismissed extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Sessions in My day that have ended and can be rated (prototype `toRate`).

@ProviderFor(sessionsToRate)
final sessionsToRateProvider = SessionsToRateProvider._();

/// Sessions in My day that have ended and can be rated (prototype `toRate`).

final class SessionsToRateProvider
    extends $FunctionalProvider<List<Session>, List<Session>, List<Session>>
    with $Provider<List<Session>> {
  /// Sessions in My day that have ended and can be rated (prototype `toRate`).
  SessionsToRateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionsToRateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionsToRateHash();

  @$internal
  @override
  $ProviderElement<List<Session>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Session> create(Ref ref) {
    return sessionsToRate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Session> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Session>>(value),
    );
  }
}

String _$sessionsToRateHash() => r'cacfd6eac04088a5df23d8119356b2c622916240';
