// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Programme filter state (prototype `st.filter`, `st.track`, `st.pq`). Kept alive
/// so it survives tab switches like the prototype's persisted state.

@ProviderFor(ProgramFilterController)
final programFilterControllerProvider = ProgramFilterControllerProvider._();

/// Programme filter state (prototype `st.filter`, `st.track`, `st.pq`). Kept alive
/// so it survives tab switches like the prototype's persisted state.
final class ProgramFilterControllerProvider
    extends $NotifierProvider<ProgramFilterController, ProgramFilter> {
  /// Programme filter state (prototype `st.filter`, `st.track`, `st.pq`). Kept alive
  /// so it survives tab switches like the prototype's persisted state.
  ProgramFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'programFilterControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$programFilterControllerHash();

  @$internal
  @override
  ProgramFilterController create() => ProgramFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProgramFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProgramFilter>(value),
    );
  }
}

String _$programFilterControllerHash() =>
    r'52329c209e9ab1d3069271d0701489ae60a98a29';

/// Programme filter state (prototype `st.filter`, `st.track`, `st.pq`). Kept alive
/// so it survives tab switches like the prototype's persisted state.

abstract class _$ProgramFilterController extends $Notifier<ProgramFilter> {
  ProgramFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ProgramFilter, ProgramFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProgramFilter, ProgramFilter>,
              ProgramFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Sessions after segment, track and search filters (prototype `vProgram` items).

@ProviderFor(filteredSessions)
final filteredSessionsProvider = FilteredSessionsProvider._();

/// Sessions after segment, track and search filters (prototype `vProgram` items).

final class FilteredSessionsProvider
    extends $FunctionalProvider<List<Session>, List<Session>, List<Session>>
    with $Provider<List<Session>> {
  /// Sessions after segment, track and search filters (prototype `vProgram` items).
  FilteredSessionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredSessionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredSessionsHash();

  @$internal
  @override
  $ProviderElement<List<Session>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Session> create(Ref ref) {
    return filteredSessions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Session> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Session>>(value),
    );
  }
}

String _$filteredSessionsHash() => r'2452403c6081caa54b926e85d3aa18c39bc1697c';

/// Sessions grouped by start instant, in programme order.

@ProviderFor(sessionsByStart)
final sessionsByStartProvider = SessionsByStartProvider._();

/// Sessions grouped by start instant, in programme order.

final class SessionsByStartProvider
    extends
        $FunctionalProvider<
          List<(DateTime, List<Session>)>,
          List<(DateTime, List<Session>)>,
          List<(DateTime, List<Session>)>
        >
    with $Provider<List<(DateTime, List<Session>)>> {
  /// Sessions grouped by start instant, in programme order.
  SessionsByStartProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionsByStartProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionsByStartHash();

  @$internal
  @override
  $ProviderElement<List<(DateTime, List<Session>)>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<(DateTime, List<Session>)> create(Ref ref) {
    return sessionsByStart(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<(DateTime, List<Session>)> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<(DateTime, List<Session>)>>(
        value,
      ),
    );
  }
}

String _$sessionsByStartHash() => r'1a368ae16cc41ed8260cedd357a27914defabff6';
