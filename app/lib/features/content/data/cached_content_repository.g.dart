// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_content_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(contentRepository)
final contentRepositoryProvider = ContentRepositoryProvider._();

final class ContentRepositoryProvider
    extends
        $FunctionalProvider<
          ContentRepository,
          ContentRepository,
          ContentRepository
        >
    with $Provider<ContentRepository> {
  ContentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contentRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contentRepositoryHash();

  @$internal
  @override
  $ProviderElement<ContentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ContentRepository create(Ref ref) {
    return contentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ContentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ContentRepository>(value),
    );
  }
}

String _$contentRepositoryHash() => r'f133f7fc0c34f4df543290a4b8936ce772e23bcf';

@ProviderFor(eventLists)
final eventListsProvider = EventListsProvider._();

final class EventListsProvider
    extends
        $FunctionalProvider<
          AsyncValue<EventLists>,
          EventLists,
          Stream<EventLists>
        >
    with $FutureModifier<EventLists>, $StreamProvider<EventLists> {
  EventListsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventListsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventListsHash();

  @$internal
  @override
  $StreamProviderElement<EventLists> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<EventLists> create(Ref ref) {
    return eventLists(ref);
  }
}

String _$eventListsHash() => r'7436ca73dd67bb7a6e8d2025d79f4842a61ba02f';

@ProviderFor(partnerSlides)
final partnerSlidesProvider = PartnerSlidesProvider._();

final class PartnerSlidesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PartnerSlide>>,
          List<PartnerSlide>,
          Stream<List<PartnerSlide>>
        >
    with
        $FutureModifier<List<PartnerSlide>>,
        $StreamProvider<List<PartnerSlide>> {
  PartnerSlidesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'partnerSlidesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$partnerSlidesHash();

  @$internal
  @override
  $StreamProviderElement<List<PartnerSlide>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PartnerSlide>> create(Ref ref) {
    return partnerSlides(ref);
  }
}

String _$partnerSlidesHash() => r'8c48d86aa41acae2d90615902464f521c200b7dd';

@ProviderFor(partnerCatalog)
final partnerCatalogProvider = PartnerCatalogProvider._();

final class PartnerCatalogProvider
    extends
        $FunctionalProvider<
          AsyncValue<PartnerCatalog>,
          PartnerCatalog,
          Stream<PartnerCatalog>
        >
    with $FutureModifier<PartnerCatalog>, $StreamProvider<PartnerCatalog> {
  PartnerCatalogProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'partnerCatalogProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$partnerCatalogHash();

  @$internal
  @override
  $StreamProviderElement<PartnerCatalog> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<PartnerCatalog> create(Ref ref) {
    return partnerCatalog(ref);
  }
}

String _$partnerCatalogHash() => r'0d130bef248bb1114fb95d3a61882c6c712105cf';

/// `content/venue_map` parsed; empty until synced or seeded.

@ProviderFor(venueMap)
final venueMapProvider = VenueMapProvider._();

/// `content/venue_map` parsed; empty until synced or seeded.

final class VenueMapProvider
    extends
        $FunctionalProvider<AsyncValue<VenueMap>, VenueMap, Stream<VenueMap>>
    with $FutureModifier<VenueMap>, $StreamProvider<VenueMap> {
  /// `content/venue_map` parsed; empty until synced or seeded.
  VenueMapProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'venueMapProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$venueMapHash();

  @$internal
  @override
  $StreamProviderElement<VenueMap> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<VenueMap> create(Ref ref) {
    return venueMap(ref);
  }
}

String _$venueMapHash() => r'324a5c10a8f61d4a7cd620596c8ff85f5081fc59';

/// `content/practical_info` parsed; empty until synced or seeded.

@ProviderFor(practicalInfo)
final practicalInfoProvider = PracticalInfoProvider._();

/// `content/practical_info` parsed; empty until synced or seeded.

final class PracticalInfoProvider
    extends
        $FunctionalProvider<
          AsyncValue<PracticalInfo>,
          PracticalInfo,
          Stream<PracticalInfo>
        >
    with $FutureModifier<PracticalInfo>, $StreamProvider<PracticalInfo> {
  /// `content/practical_info` parsed; empty until synced or seeded.
  PracticalInfoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'practicalInfoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$practicalInfoHash();

  @$internal
  @override
  $StreamProviderElement<PracticalInfo> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<PracticalInfo> create(Ref ref) {
    return practicalInfo(ref);
  }
}

String _$practicalInfoHash() => r'9f1037a8ef40d0a0ad97f67f5ae77e2713beaa33';

@ProviderFor(kitTemplates)
final kitTemplatesProvider = KitTemplatesProvider._();

final class KitTemplatesProvider
    extends
        $FunctionalProvider<
          AsyncValue<KitTemplates?>,
          KitTemplates?,
          Stream<KitTemplates?>
        >
    with $FutureModifier<KitTemplates?>, $StreamProvider<KitTemplates?> {
  KitTemplatesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kitTemplatesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kitTemplatesHash();

  @$internal
  @override
  $StreamProviderElement<KitTemplates?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<KitTemplates?> create(Ref ref) {
    return kitTemplates(ref);
  }
}

String _$kitTemplatesHash() => r'4c9fb2c169be4a6423655e6793aa54e175141410';

/// `content/feature_flags` (plan cut order): missing keys fall back to
/// [featureFlagDefaults].

@ProviderFor(featureFlagsDoc)
final featureFlagsDocProvider = FeatureFlagsDocProvider._();

/// `content/feature_flags` (plan cut order): missing keys fall back to
/// [featureFlagDefaults].

final class FeatureFlagsDocProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, Object?>?>,
          Map<String, Object?>?,
          Stream<Map<String, Object?>?>
        >
    with
        $FutureModifier<Map<String, Object?>?>,
        $StreamProvider<Map<String, Object?>?> {
  /// `content/feature_flags` (plan cut order): missing keys fall back to
  /// [featureFlagDefaults].
  FeatureFlagsDocProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'featureFlagsDocProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$featureFlagsDocHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, Object?>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, Object?>?> create(Ref ref) {
    return featureFlagsDoc(ref);
  }
}

String _$featureFlagsDocHash() => r'2e4610b1f56d6c791b3b29d9207ae2e97e85b58e';

/// `keepAlive`, because the router's redirect reads it on every navigation
/// and the router itself is kept alive (2026-12-16). An autoDispose provider
/// read from a keepAlive one is what `only_use_keep_alive_inside_keep_alive`
/// warns about, and the warning is right: a flag that decides whether a route
/// exists should not be rebuilt from scratch on each read. It is a map lookup
/// over a document that is already cached.

@ProviderFor(featureFlag)
final featureFlagProvider = FeatureFlagFamily._();

/// `keepAlive`, because the router's redirect reads it on every navigation
/// and the router itself is kept alive (2026-12-16). An autoDispose provider
/// read from a keepAlive one is what `only_use_keep_alive_inside_keep_alive`
/// warns about, and the warning is right: a flag that decides whether a route
/// exists should not be rebuilt from scratch on each read. It is a map lookup
/// over a document that is already cached.

final class FeatureFlagProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// `keepAlive`, because the router's redirect reads it on every navigation
  /// and the router itself is kept alive (2026-12-16). An autoDispose provider
  /// read from a keepAlive one is what `only_use_keep_alive_inside_keep_alive`
  /// warns about, and the warning is right: a flag that decides whether a route
  /// exists should not be rebuilt from scratch on each read. It is a map lookup
  /// over a document that is already cached.
  FeatureFlagProvider._({
    required FeatureFlagFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'featureFlagProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$featureFlagHash();

  @override
  String toString() {
    return r'featureFlagProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as String;
    return featureFlag(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FeatureFlagProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$featureFlagHash() => r'bb42e8424c4f87f3292011efd66d438d8d087853';

/// `keepAlive`, because the router's redirect reads it on every navigation
/// and the router itself is kept alive (2026-12-16). An autoDispose provider
/// read from a keepAlive one is what `only_use_keep_alive_inside_keep_alive`
/// warns about, and the warning is right: a flag that decides whether a route
/// exists should not be rebuilt from scratch on each read. It is a map lookup
/// over a document that is already cached.

final class FeatureFlagFamily extends $Family
    with $FunctionalFamilyOverride<bool, String> {
  FeatureFlagFamily._()
    : super(
        retry: null,
        name: r'featureFlagProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// `keepAlive`, because the router's redirect reads it on every navigation
  /// and the router itself is kept alive (2026-12-16). An autoDispose provider
  /// read from a keepAlive one is what `only_use_keep_alive_inside_keep_alive`
  /// warns about, and the warning is right: a flag that decides whether a route
  /// exists should not be rebuilt from scratch on each read. It is a map lookup
  /// over a document that is already cached.

  FeatureFlagProvider call(String key) =>
      FeatureFlagProvider._(argument: key, from: this);

  @override
  String toString() => r'featureFlagProvider';
}

/// `content/event_config` (reminder lead, meeting hours…).

@ProviderFor(eventConfigDoc)
final eventConfigDocProvider = EventConfigDocProvider._();

/// `content/event_config` (reminder lead, meeting hours…).

final class EventConfigDocProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, Object?>?>,
          Map<String, Object?>?,
          Stream<Map<String, Object?>?>
        >
    with
        $FutureModifier<Map<String, Object?>?>,
        $StreamProvider<Map<String, Object?>?> {
  /// `content/event_config` (reminder lead, meeting hours…).
  EventConfigDocProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventConfigDocProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventConfigDocHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, Object?>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, Object?>?> create(Ref ref) {
    return eventConfigDoc(ref);
  }
}

String _$eventConfigDocHash() => r'0b6a6b28c8bed550e35c465edd5d8e17b22e272a';
