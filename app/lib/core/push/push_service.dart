// ignore_for_file: only_use_keep_alive_inside_keep_alive
//
// `mockPushBridge` is keepAlive and listens to `isAfterEvent`, which is
// autoDispose because it watches the ticking clock — making THAT immortal
// would hold a timer open for the life of the process, which is worse than
// the lint it would silence. The bridge exists only in the mock backend
// (`if (!Env.isMock) return`), has no state of its own to lose, and the
// listener is what the scripted demo hangs on. A line-level `// ignore:`
// is not honoured here: riverpod_lint reports this diagnostic twice, and
// only one of the two paths respects it.
import 'dart:async';
import 'dart:ui' show Locale;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../app/l10n/app_localizations.dart';
import '../../app/l10n/locale_setting.dart';
import '../../app/router.dart';
import '../../features/auth/data/auth_repository_impl.dart';
import '../../features/inbox/data/cached_inbox_repository.dart';
import '../../features/meet/data/cached_meeting_repository.dart';
import '../../features/meet/data/chat_repository_impl.dart';
import '../../features/nps/presentation/nps_sheet.dart';
import '../../features/ratings/presentation/rate_sheet.dart';
import '../clock/clock_providers.dart';
import '../deeplinks/payload_router.dart';
import '../mock/mock_server.dart';
import '../models/models.dart';
import '../sync/sync_engine.dart';
import '../widgets/ms_overlays.dart';
import 'device_registration.dart';
import 'incoming_push.dart';

export 'incoming_push.dart';

part 'push_service.g.dart';

/// Push handling (plan C6, app side). Silent types first: `content_changed`
/// is a sync tick (Android only; iOS polls the manifest instead) and
/// `session_revoked` signs the device out locally with a toast — the server
/// has already dropped its token row. Everything else: store the inbox row,
/// refresh what the push is about (meetings, chat, inbox), then a banner whose
/// tap follows the deep link — meeting accepted → person, chat → chat,
/// critical / sponsored → inbox. A chat push for the conversation on screen
/// refreshes silently and is marked read.
class PushService {
  PushService(this._ref);

  final Ref _ref;

  Future<void> handle(IncomingPush push) async {
    switch (push.silentType) {
      case 'content_changed':
        await _ref.read(syncEngineProvider).tick();
        return;
      case 'session_revoked':
        await _sessionRevoked();
        return;
    }
    final item = push.item;
    await _ref.read(inboxRepositoryProvider).addLocal(item);
    final activeChat = _ref.read(activeChatProvider);
    if (item.kind == InboxKind.chat || item.kind.isMeeting) {
      await _ref.read(meetingRepositoryProvider).refresh();
    }
    if (item.kind == InboxKind.chat) {
      final meeting = (_ref.read(meetingsProvider).value ?? const <Meeting>[]).where((m) => m.personId == item.personId).firstOrNull;
      if (meeting != null) {
        await _ref.read(chatRepositoryProvider).refresh(meeting.id);
        if (activeChat == meeting.id) {
          await _ref.read(chatRepositoryProvider).markRead(meeting.id);
          await _ref.read(inboxRepositoryProvider).markRead(item.id);
          return;
        }
      }
    }
    unawaited(_ref.read(syncEngineProvider).tick(personalOnly: true));
    if (!push.banner) return;
    _ref.read(bannerControllerProvider.notifier).show(push.title, push.body, source: push.source, onTap: () => open(item));
  }

  /// The ticket was bound on another phone: local sign-out only (the bearer
  /// is dead and the device row is gone), then "Signed in on another device".
  Future<void> _sessionRevoked() async {
    _ref.read(deviceRegistrationProvider).forgetLocally();
    await _ref.read(authRepositoryProvider).forceSignOut();
    final l10n = lookupAppLocalizations(Locale(_ref.read(uiLanguageCodeProvider)));
    _ref.read(toastControllerProvider.notifier).show(l10n.signedInElsewhere);
  }

  /// A tapped remote notification: the tap may be the first time this process
  /// sees the push, so store + refresh first, then follow the deep link.
  Future<void> opened(IncomingPush push) async {
    await handle(IncomingPush(item: push.item, banner: false, source: push.source, type: push.type, pushId: push.pushId));
    if (push.silentType == null) open(push.item);
  }

  /// Follows an inbox row's deep link (banner tap / notification tap).
  void open(InboxItem item) {
    unawaited(_ref.read(inboxRepositoryProvider).markRead(item.id));
    if (item.pushId != null) unawaited(_ref.read(inboxRepositoryProvider).pushOpened(item.pushId!));
    final ctx = rootNavigatorKey.currentContext;
    if (item.kind == InboxKind.nps && ctx != null) {
      unawaited(showNpsSheet(ctx));
      return;
    }
    if (item.kind == InboxKind.rate && item.sessionId != null && ctx != null) {
      unawaited(showRateSheet(ctx, item.sessionId!));
      return;
    }
    final link = item.deepLink == null ? null : PayloadRouter.resolveLink(item.deepLink!);
    _ref.read(routerProvider).go(link ?? Routes.inbox);
  }
}

@Riverpod(keepAlive: true)
PushService pushService(Ref ref) => PushService(ref);

/// Mock builds: the server's scripted events arrive here; they start once the
/// account is bound and onboarded (prototype `startTimers`).
@Riverpod(keepAlive: true)
void mockPushBridge(Ref ref) {
  if (!Env.isMock) return;
  final server = ref.watch(mockServerProvider);
  final sub = server.pushes.listen((p) {
    unawaited(ref.read(pushServiceProvider).handle(IncomingPush(item: p.item, banner: p.banner, source: p.source, titleOverride: p.title, bodyOverride: p.body)));
  });
  ref.onDispose(sub.cancel);
  ref.listen(appGateProvider, (_, gate) {
    if (gate?.inApp == true) server.startScripted();
  }, fireImmediately: true);
  // End of the day on the dev clock: the NPS prompt the server would push.
  //
  // `isAfterEvent` stays autoDispose on purpose — it watches the ticking
  // clock, and an immortal one would hold that timer open for the life of
  // the process. Listening to it from here is the exception the lint cannot
  // see: this bridge exists only in the mock backend, it has no state of its
  // own to lose, and the listener is what the scripted demo hangs on.
  ref.listen(isAfterEventProvider, (_, after) {
    if (after && ref.read(appGateProvider)?.inApp == true) server.sendNpsPrompt();
  });
}
