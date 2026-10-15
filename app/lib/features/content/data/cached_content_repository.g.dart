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

@ProviderFor(promoGroups)
final promoGroupsProvider = PromoGroupsProvider._();

final class PromoGroupsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PromoGroup>>,
          List<PromoGroup>,
          Stream<List<PromoGroup>>
        >
    with $FutureModifier<List<PromoGroup>>, $StreamProvider<List<PromoGroup>> {
  PromoGroupsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'promoGroupsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$promoGroupsHash();

  @$internal
  @override
  $StreamProviderElement<List<PromoGroup>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PromoGroup>> create(Ref ref) {
    return promoGroups(ref);
  }
}

String _$promoGroupsHash() => r'634fd78a76f775da1d0d828d80abc14b2ef9e0d4';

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
