// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_server.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mockServer)
final mockServerProvider = MockServerProvider._();

final class MockServerProvider
    extends $FunctionalProvider<MockServer, MockServer, MockServer>
    with $Provider<MockServer> {
  MockServerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockServerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockServerHash();

  @$internal
  @override
  $ProviderElement<MockServer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MockServer create(Ref ref) {
    return mockServer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockServer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockServer>(value),
    );
  }
}

String _$mockServerHash() => r'84d2564bab9f762562397c622cb85950e7a11712';
