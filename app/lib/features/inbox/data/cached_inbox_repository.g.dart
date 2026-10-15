// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_inbox_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(inboxRepository)
final inboxRepositoryProvider = InboxRepositoryProvider._();

final class InboxRepositoryProvider
    extends
        $FunctionalProvider<InboxRepository, InboxRepository, InboxRepository>
    with $Provider<InboxRepository> {
  InboxRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inboxRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inboxRepositoryHash();

  @$internal
  @override
  $ProviderElement<InboxRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  InboxRepository create(Ref ref) {
    return inboxRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InboxRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InboxRepository>(value),
    );
  }
}

String _$inboxRepositoryHash() => r'4953f7c68ecad05ebbf0ee2686a9370ec4d58a81';

@ProviderFor(inboxItems)
final inboxItemsProvider = InboxItemsProvider._();

final class InboxItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<InboxItem>>,
          List<InboxItem>,
          Stream<List<InboxItem>>
        >
    with $FutureModifier<List<InboxItem>>, $StreamProvider<List<InboxItem>> {
  InboxItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inboxItemsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inboxItemsHash();

  @$internal
  @override
  $StreamProviderElement<List<InboxItem>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<InboxItem>> create(Ref ref) {
    return inboxItems(ref);
  }
}

String _$inboxItemsHash() => r'3d4a887a9eb714a88734411dfb7dd5ce4a0aa758';

@ProviderFor(inboxUnread)
final inboxUnreadProvider = InboxUnreadProvider._();

final class InboxUnreadProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  InboxUnreadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inboxUnreadProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inboxUnreadHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return inboxUnread(ref);
  }
}

String _$inboxUnreadHash() => r'454f7aec6d3b4e9996d0d50f87fbdb0707491075';
