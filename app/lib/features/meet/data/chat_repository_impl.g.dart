// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_repository_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(chatRepository)
final chatRepositoryProvider = ChatRepositoryProvider._();

final class ChatRepositoryProvider
    extends $FunctionalProvider<ChatRepository, ChatRepository, ChatRepository>
    with $Provider<ChatRepository> {
  ChatRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatRepositoryHash();

  @$internal
  @override
  $ProviderElement<ChatRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChatRepository create(Ref ref) {
    return chatRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatRepository>(value),
    );
  }
}

String _$chatRepositoryHash() => r'e5a13ea708273f2f1d7e52731ed5490ec2bcdf78';

@ProviderFor(chatMessages)
final chatMessagesProvider = ChatMessagesFamily._();

final class ChatMessagesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ChatMessage>>,
          List<ChatMessage>,
          Stream<List<ChatMessage>>
        >
    with
        $FutureModifier<List<ChatMessage>>,
        $StreamProvider<List<ChatMessage>> {
  ChatMessagesProvider._({
    required ChatMessagesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chatMessagesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatMessagesHash();

  @override
  String toString() {
    return r'chatMessagesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<ChatMessage>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<ChatMessage>> create(Ref ref) {
    final argument = this.argument as String;
    return chatMessages(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatMessagesHash() => r'21a6d7a6025f5992b1c0991a7380c9c7ce039bdc';

final class ChatMessagesFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<ChatMessage>>, String> {
  ChatMessagesFamily._()
    : super(
        retry: null,
        name: r'chatMessagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ChatMessagesProvider call(String meetingId) =>
      ChatMessagesProvider._(argument: meetingId, from: this);

  @override
  String toString() => r'chatMessagesProvider';
}

/// Polls the meeting's messages every 5 s while something watches it (the
/// chat screen); the first pull is immediate.

@ProviderFor(chatPoller)
final chatPollerProvider = ChatPollerFamily._();

/// Polls the meeting's messages every 5 s while something watches it (the
/// chat screen); the first pull is immediate.

final class ChatPollerProvider
    extends $FunctionalProvider<AsyncValue<void>, void, Stream<void>>
    with $FutureModifier<void>, $StreamProvider<void> {
  /// Polls the meeting's messages every 5 s while something watches it (the
  /// chat screen); the first pull is immediate.
  ChatPollerProvider._({
    required ChatPollerFamily super.from,
    required (String, {Duration every}) super.argument,
  }) : super(
         retry: null,
         name: r'chatPollerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatPollerHash();

  @override
  String toString() {
    return r'chatPollerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<void> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<void> create(Ref ref) {
    final argument = this.argument as (String, {Duration every});
    return chatPoller(ref, argument.$1, every: argument.every);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatPollerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatPollerHash() => r'a51ab24dd774af3d54dc1cffc5a0510ce72dde05';

/// Polls the meeting's messages every 5 s while something watches it (the
/// chat screen); the first pull is immediate.

final class ChatPollerFamily extends $Family
    with $FunctionalFamilyOverride<Stream<void>, (String, {Duration every})> {
  ChatPollerFamily._()
    : super(
        retry: null,
        name: r'chatPollerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Polls the meeting's messages every 5 s while something watches it (the
  /// chat screen); the first pull is immediate.

  ChatPollerProvider call(
    String meetingId, {
    Duration every = const Duration(seconds: 5),
  }) => ChatPollerProvider._(argument: (meetingId, every: every), from: this);

  @override
  String toString() => r'chatPollerProvider';
}

/// The meeting whose chat is on screen (its pushes refresh silently instead of a banner).

@ProviderFor(ActiveChat)
final activeChatProvider = ActiveChatProvider._();

/// The meeting whose chat is on screen (its pushes refresh silently instead of a banner).
final class ActiveChatProvider extends $NotifierProvider<ActiveChat, String?> {
  /// The meeting whose chat is on screen (its pushes refresh silently instead of a banner).
  ActiveChatProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeChatProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeChatHash();

  @$internal
  @override
  ActiveChat create() => ActiveChat();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$activeChatHash() => r'f35bff99457f275c47bde0914a4cebe16ef632cc';

/// The meeting whose chat is on screen (its pushes refresh silently instead of a banner).

abstract class _$ActiveChat extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
