// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_expiry.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Raised by the HTTP layer on any 401: the auth repository clears the session
/// (so the router sends the user to onboarding) and the app shows a toast. The
/// value is the API error code (`invalid_session` when re-bound elsewhere).

@ProviderFor(SessionExpiry)
final sessionExpiryProvider = SessionExpiryProvider._();

/// Raised by the HTTP layer on any 401: the auth repository clears the session
/// (so the router sends the user to onboarding) and the app shows a toast. The
/// value is the API error code (`invalid_session` when re-bound elsewhere).
final class SessionExpiryProvider
    extends $NotifierProvider<SessionExpiry, String?> {
  /// Raised by the HTTP layer on any 401: the auth repository clears the session
  /// (so the router sends the user to onboarding) and the app shows a toast. The
  /// value is the API error code (`invalid_session` when re-bound elsewhere).
  SessionExpiryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionExpiryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionExpiryHash();

  @$internal
  @override
  SessionExpiry create() => SessionExpiry();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$sessionExpiryHash() => r'0a46c067615ba8695d7013dc408a4d0f52695f5b';

/// Raised by the HTTP layer on any 401: the auth repository clears the session
/// (so the router sends the user to onboarding) and the app shows a toast. The
/// value is the API error code (`invalid_session` when re-bound elsewhere).

abstract class _$SessionExpiry extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
