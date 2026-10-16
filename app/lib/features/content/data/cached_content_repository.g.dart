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

/// `content/feature_flags` (plan cut order): missing keys read as off, except
/// the never-cut core (`strip`) which defaults on.

@ProviderFor(featureFlagsDoc)
final featureFlagsDocProvider = FeatureFlagsDocProvider._();

/// `content/feature_flags` (plan cut order): missing keys read as off, except
/// the never-cut core (`strip`) which defaults on.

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
  /// `content/feature_flags` (plan cut order): missing keys read as off, except
  /// the never-cut core (`strip`) which defaults on.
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

@ProviderFor(featureFlag)
final featureFlagProvider = FeatureFlagFamily._();

final class FeatureFlagProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  FeatureFlagProvider._({
    required FeatureFlagFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'featureFlagProvider',
         isAutoDispose: true,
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

String _$featureFlagHash() => r'c899f0e76671f0e6af35ca0c5ebc93b721212d02';

final class FeatureFlagFamily extends $Family
    with $FunctionalFamilyOverride<bool, String> {
  FeatureFlagFamily._()
    : super(
        retry: null,
        name: r'featureFlagProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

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
