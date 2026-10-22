// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ratingRepository)
final ratingRepositoryProvider = RatingRepositoryProvider._();

final class RatingRepositoryProvider
    extends
        $FunctionalProvider<
          CachedRatingRepository,
          CachedRatingRepository,
          CachedRatingRepository
        >
    with $Provider<CachedRatingRepository> {
  RatingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ratingRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ratingRepositoryHash();

  @$internal
  @override
  $ProviderElement<CachedRatingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CachedRatingRepository create(Ref ref) {
    return ratingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CachedRatingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CachedRatingRepository>(value),
    );
  }
}

String _$ratingRepositoryHash() => r'79f4ebbbe6888d858d8c426edf4778eb3528acfe';

@ProviderFor(ratings)
final ratingsProvider = RatingsProvider._();

final class RatingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Rating>>,
          List<Rating>,
          Stream<List<Rating>>
        >
    with $FutureModifier<List<Rating>>, $StreamProvider<List<Rating>> {
  RatingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ratingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ratingsHash();

  @$internal
  @override
  $StreamProviderElement<List<Rating>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Rating>> create(Ref ref) {
    return ratings(ref);
  }
}

String _$ratingsHash() => r'0e4d3eb728c7954ac141b5530387461ed6822a04';

@ProviderFor(ratingFailures)
final ratingFailuresProvider = RatingFailuresProvider._();

final class RatingFailuresProvider
    extends
        $FunctionalProvider<
          AsyncValue<RatingFailure>,
          RatingFailure,
          Stream<RatingFailure>
        >
    with $FutureModifier<RatingFailure>, $StreamProvider<RatingFailure> {
  RatingFailuresProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ratingFailuresProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ratingFailuresHash();

  @$internal
  @override
  $StreamProviderElement<RatingFailure> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<RatingFailure> create(Ref ref) {
    return ratingFailures(ref);
  }
}

String _$ratingFailuresHash() => r'2469620f31b5f02d1225bfd2f750cbfe87a7715f';

@ProviderFor(ratingBySession)
final ratingBySessionProvider = RatingBySessionProvider._();

final class RatingBySessionProvider
    extends
        $FunctionalProvider<
          Map<String, Rating>,
          Map<String, Rating>,
          Map<String, Rating>
        >
    with $Provider<Map<String, Rating>> {
  RatingBySessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ratingBySessionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ratingBySessionHash();

  @$internal
  @override
  $ProviderElement<Map<String, Rating>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<String, Rating> create(Ref ref) {
    return ratingBySession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, Rating> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, Rating>>(value),
    );
  }
}

String _$ratingBySessionHash() => r'44d43940f304c36b3e251c2f215e2674d3ddf495';

/// Prototype `canRate(s)` for one session.

@ProviderFor(canRate)
final canRateProvider = CanRateFamily._();

/// Prototype `canRate(s)` for one session.

final class CanRateProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Prototype `canRate(s)` for one session.
  CanRateProvider._({
    required CanRateFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'canRateProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$canRateHash();

  @override
  String toString() {
    return r'canRateProvider'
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
    return canRate(ref, argument);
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
    return other is CanRateProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$canRateHash() => r'ad501dddf394fc8bdb916e20a921ae4989108507';

/// Prototype `canRate(s)` for one session.

final class CanRateFamily extends $Family
    with $FunctionalFamilyOverride<bool, String> {
  CanRateFamily._()
    : super(
        retry: null,
        name: r'canRateProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Prototype `canRate(s)` for one session.

  CanRateProvider call(String sessionId) =>
      CanRateProvider._(argument: sessionId, from: this);

  @override
  String toString() => r'canRateProvider';
}

/// Prototype `toRate()`: rateable sessions still without a rating.

@ProviderFor(sessionsToRate)
final sessionsToRateProvider = SessionsToRateProvider._();

/// Prototype `toRate()`: rateable sessions still without a rating.

final class SessionsToRateProvider
    extends $FunctionalProvider<List<Session>, List<Session>, List<Session>>
    with $Provider<List<Session>> {
  /// Prototype `toRate()`: rateable sessions still without a rating.
  SessionsToRateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionsToRateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionsToRateHash();

  @$internal
  @override
  $ProviderElement<List<Session>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Session> create(Ref ref) {
    return sessionsToRate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Session> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Session>>(value),
    );
  }
}

String _$sessionsToRateHash() => r'842f6023783747be157866f3c25a1fb73f83a19f';
