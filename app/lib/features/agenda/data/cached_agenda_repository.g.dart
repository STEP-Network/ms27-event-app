// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_agenda_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cachedAgendaRepository)
final cachedAgendaRepositoryProvider = CachedAgendaRepositoryProvider._();

final class CachedAgendaRepositoryProvider
    extends
        $FunctionalProvider<
          CachedAgendaRepository,
          CachedAgendaRepository,
          CachedAgendaRepository
        >
    with $Provider<CachedAgendaRepository> {
  CachedAgendaRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cachedAgendaRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cachedAgendaRepositoryHash();

  @$internal
  @override
  $ProviderElement<CachedAgendaRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CachedAgendaRepository create(Ref ref) {
    return cachedAgendaRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CachedAgendaRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CachedAgendaRepository>(value),
    );
  }
}

String _$cachedAgendaRepositoryHash() =>
    r'b9478e09b051504b2e5c115a741e65cdf051f239';

@ProviderFor(agendaRepository)
final agendaRepositoryProvider = AgendaRepositoryProvider._();

final class AgendaRepositoryProvider
    extends
        $FunctionalProvider<
          AgendaRepository,
          AgendaRepository,
          AgendaRepository
        >
    with $Provider<AgendaRepository> {
  AgendaRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaRepositoryHash();

  @$internal
  @override
  $ProviderElement<AgendaRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AgendaRepository create(Ref ref) {
    return agendaRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AgendaRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AgendaRepository>(value),
    );
  }
}

String _$agendaRepositoryHash() => r'27abfd8cac2b27cebf7a904619d58f747ec1cdf6';

@ProviderFor(masterclassRepository)
final masterclassRepositoryProvider = MasterclassRepositoryProvider._();

final class MasterclassRepositoryProvider
    extends
        $FunctionalProvider<
          MasterclassRepository,
          MasterclassRepository,
          MasterclassRepository
        >
    with $Provider<MasterclassRepository> {
  MasterclassRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'masterclassRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$masterclassRepositoryHash();

  @$internal
  @override
  $ProviderElement<MasterclassRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MasterclassRepository create(Ref ref) {
    return masterclassRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MasterclassRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MasterclassRepository>(value),
    );
  }
}

String _$masterclassRepositoryHash() =>
    r'b7a4107afcfec8f432690773d9e9d96288cddf20';

@ProviderFor(agendaItems)
final agendaItemsProvider = AgendaItemsProvider._();

final class AgendaItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AgendaItem>>,
          List<AgendaItem>,
          Stream<List<AgendaItem>>
        >
    with $FutureModifier<List<AgendaItem>>, $StreamProvider<List<AgendaItem>> {
  AgendaItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaItemsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaItemsHash();

  @$internal
  @override
  $StreamProviderElement<List<AgendaItem>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<AgendaItem>> create(Ref ref) {
    return agendaItems(ref);
  }
}

String _$agendaItemsHash() => r'52724d6993a8ffccabe674b7c94d953272ed0448';

/// Session ids that count as "mine" (added or booked, not waitlisted).

@ProviderFor(mineSessionIds)
final mineSessionIdsProvider = MineSessionIdsProvider._();

/// Session ids that count as "mine" (added or booked, not waitlisted).

final class MineSessionIdsProvider
    extends $FunctionalProvider<Set<String>, Set<String>, Set<String>>
    with $Provider<Set<String>> {
  /// Session ids that count as "mine" (added or booked, not waitlisted).
  MineSessionIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mineSessionIdsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mineSessionIdsHash();

  @$internal
  @override
  $ProviderElement<Set<String>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Set<String> create(Ref ref) {
    return mineSessionIds(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$mineSessionIdsHash() => r'fcc8f2fd55cdbc0581dc44d19eb1a982e20f5857';

@ProviderFor(agendaBySession)
final agendaBySessionProvider = AgendaBySessionProvider._();

final class AgendaBySessionProvider
    extends
        $FunctionalProvider<
          Map<String, AgendaItem>,
          Map<String, AgendaItem>,
          Map<String, AgendaItem>
        >
    with $Provider<Map<String, AgendaItem>> {
  AgendaBySessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaBySessionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaBySessionHash();

  @$internal
  @override
  $ProviderElement<Map<String, AgendaItem>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<String, AgendaItem> create(Ref ref) {
    return agendaBySession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, AgendaItem> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, AgendaItem>>(value),
    );
  }
}

String _$agendaBySessionHash() => r'4e4d69694d5f6984c2cdee0b0726cad74dfe7a9e';

@ProviderFor(agendaFailures)
final agendaFailuresProvider = AgendaFailuresProvider._();

final class AgendaFailuresProvider
    extends
        $FunctionalProvider<
          AsyncValue<AgendaFailure>,
          AgendaFailure,
          Stream<AgendaFailure>
        >
    with $FutureModifier<AgendaFailure>, $StreamProvider<AgendaFailure> {
  AgendaFailuresProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaFailuresProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaFailuresHash();

  @$internal
  @override
  $StreamProviderElement<AgendaFailure> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<AgendaFailure> create(Ref ref) {
    return agendaFailures(ref);
  }
}

String _$agendaFailuresHash() => r'9f5e7f33827b01b65a64bb0b8fb283207e40904d';
