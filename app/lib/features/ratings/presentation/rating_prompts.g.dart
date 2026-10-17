// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_prompts.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ratingPromptService)
final ratingPromptServiceProvider = RatingPromptServiceProvider._();

final class RatingPromptServiceProvider
    extends
        $FunctionalProvider<
          RatingPromptService,
          RatingPromptService,
          RatingPromptService
        >
    with $Provider<RatingPromptService> {
  RatingPromptServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ratingPromptServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ratingPromptServiceHash();

  @$internal
  @override
  $ProviderElement<RatingPromptService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RatingPromptService create(Ref ref) {
    return ratingPromptService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RatingPromptService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RatingPromptService>(value),
    );
  }
}

String _$ratingPromptServiceHash() =>
    r'4629d798aa644c603cc0933f452b73c663d17fda';
