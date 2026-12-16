import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../features/content/data/cached_content_repository.dart';
import '../logic/event_format.dart';
import 'event_clock.dart';
import 'event_config.dart';

part 'clock_providers.g.dart';

/// The editable `content/event_config` document as a model: the event day, zone,
/// doors, meeting window, rating window and reminder lead, each falling back to
/// [EventConfig.fallback] until the document has synced (or if an admin typed
/// something the app cannot read).
///
/// Watching this rebuilds the UI when the document changes. Seeding
/// [EventConfigScope] here keeps the synchronous accessor behind [EventDate] —
/// used by model `fromJson`, pure logic and the mock server — on the same value.
@Riverpod(keepAlive: true)
EventConfig eventConfig(Ref ref) {
  final config = EventConfig.fromJson(ref.watch(eventConfigDocProvider).value);
  EventConfigScope.seed(config);
  return config;
}

/// The app's clock. Overridable in dev (prototype clock chips), real in prod.
@Riverpod(keepAlive: true)
EventClock eventClock(Ref ref) {
  if (Env.eventClockOverride && Env.showDevTools) {
    final clock = OverridableEventClock();
    ref.onDispose(clock.dispose);
    return clock;
  }
  return RealEventClock();
}

/// Current time: emits now, then every clock tick, and again when the app resumes.
@Riverpod(keepAlive: true)
Stream<DateTime> now(Ref ref) {
  final clock = ref.watch(eventClockProvider);
  final ctl = StreamController<DateTime>();
  ctl.add(clock.now());
  final sub = clock.ticks().listen(ctl.add);
  final lifecycle = AppLifecycleListener(onResume: () => ctl.add(clock.now()));
  ref.onDispose(() async {
    lifecycle.dispose();
    await sub.cancel();
    await ctl.close();
  });
  return ctl.stream;
}

/// The current instant as a plain value (the stream's latest tick, else the
/// clock itself), for live / past / next-up state.
@riverpod
DateTime eventNow(Ref ref) {
  final now = ref.watch(nowProvider).value;
  return now ?? ref.watch(eventClockProvider).now();
}

/// `"09:28"` on the event clock, or `"24:00"` once the event day is over.
@riverpod
String nowLabel(Ref ref) {
  final now = ref.watch(eventNowProvider);
  if (!now.isBefore(ref.watch(eventConfigProvider).endOfDay)) return '24:00';
  return EventFormat.hhmm(now);
}

/// True from midnight after the event day (post-event states: NPS prompt,
/// recordings, "after the event" copy). Moves with `event_config.eventDate`.
///
/// Deliberately NOT `keepAlive`: it watches `eventNow`, which watches the
/// ticking `now` stream, and an immortal provider here would keep that timer
/// running for the life of the process. The one keepAlive caller takes the
/// lint exemption at its own call site instead (`push_service.dart`).
@riverpod
bool isAfterEvent(Ref ref) => !ref.watch(eventNowProvider).isBefore(ref.watch(eventConfigProvider).endOfDay);
