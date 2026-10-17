import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../app/router.dart';
import '../../features/auth/data/auth_repository_impl.dart';
import '../../features/inbox/data/cached_inbox_repository.dart';
import '../../features/meet/data/cached_meeting_repository.dart';
import '../../features/meet/data/chat_repository_impl.dart';
import '../../features/nps/presentation/nps_sheet.dart';
import '../../features/profile/data/cached_profile_repository.dart';
import '../../features/ratings/presentation/rate_sheet.dart';
import '../clock/clock_providers.dart';
import '../deeplinks/payload_router.dart';
import '../mock/mock_server.dart';
import '../models/models.dart';
import '../sync/sync_engine.dart';
import '../widgets/ms_overlays.dart';

part 'push_service.g.dart';

/// A push as the app sees it, whatever carried it (FCM later, the mock now).
class IncomingPush {
  const IncomingPush({required this.item, this.banner = true, this.source = 'MS27', this.titleOverride, this.bodyOverride});

  final InboxItem item;
  final bool banner;
  final String source;
  final String? titleOverride;
  final String? bodyOverride;

  String get title => titleOverride ?? item.title;
  String get body => bodyOverride ?? item.body;
}

/// Foreground push handling (plan C6, app side): store the inbox row, refresh
/// what the push is about (meetings, chat, inbox), then a banner whose tap
/// follows the deep link — meeting accepted → person, chat → chat, critical /
/// sponsored → inbox. A chat push for the conversation on screen refreshes
/// silently and is marked read. The FCM token registration arrives with the
/// Firebase project; the mock server feeds this today.
class PushService {
  PushService(this._ref);

  final Ref _ref;

  Future<void> handle(IncomingPush push) async {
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
  // Keep the profile stream warm so `leadsAllowed` is current for the lead note.
  ref.listen(profileProvider, (_, _) {});
  // End of the day on the dev clock: the NPS prompt the server would push.
  ref.listen(isAfterEventProvider, (_, after) {
    if (after && ref.read(appGateProvider)?.inApp == true) server.sendNpsPrompt();
  });
}
