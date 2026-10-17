// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qa_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(qaRepository)
final qaRepositoryProvider = QaRepositoryProvider._();

final class QaRepositoryProvider
    extends $FunctionalProvider<QaRepository, QaRepository, QaRepository>
    with $Provider<QaRepository> {
  QaRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'qaRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$qaRepositoryHash();

  @$internal
  @override
  $ProviderElement<QaRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  QaRepository create(Ref ref) {
    return qaRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QaRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QaRepository>(value),
    );
  }
}

String _$qaRepositoryHash() => r'bb1b11b0529233d3e32d1da7bd331a95838ca292';

/// Live state for a session; polls only while a widget watches it.

@ProviderFor(liveState)
final liveStateProvider = LiveStateFamily._();

/// Live state for a session; polls only while a widget watches it.

final class LiveStateProvider
    extends
        $FunctionalProvider<
          AsyncValue<SessionLive>,
          SessionLive,
          Stream<SessionLive>
        >
    with $FutureModifier<SessionLive>, $StreamProvider<SessionLive> {
  /// Live state for a session; polls only while a widget watches it.
  LiveStateProvider._({
    required LiveStateFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'liveStateProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$liveStateHash();

  @override
  String toString() {
    return r'liveStateProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<SessionLive> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<SessionLive> create(Ref ref) {
    final argument = this.argument as String;
    return liveState(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LiveStateProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$liveStateHash() => r'5de8270ae594d7bc87fc6e61e593dd41bcc3254e';

/// Live state for a session; polls only while a widget watches it.

final class LiveStateFamily extends $Family
    with $FunctionalFamilyOverride<Stream<SessionLive>, String> {
  LiveStateFamily._()
    : super(
        retry: null,
        name: r'liveStateProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Live state for a session; polls only while a widget watches it.

  LiveStateProvider call(String sessionId) =>
      LiveStateProvider._(argument: sessionId, from: this);

  @override
  String toString() => r'liveStateProvider';
}
