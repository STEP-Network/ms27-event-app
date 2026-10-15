import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../logic/time.dart';
import 'event_clock.dart';
import 'event_date.dart';

part 'clock_providers.g.dart';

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

/// Minutes of the event day for the current time (prototype `nowM()`).
@riverpod
int nowMinutes(Ref ref) {
  final now = ref.watch(nowProvider).value;
  final clock = ref.watch(eventClockProvider);
  return EventDate.minutesOfDay(now ?? clock.now());
}

/// `"09:28"` for the current event time, or `"24:00"` once the day is over.
@riverpod
String nowLabel(Ref ref) {
  final m = ref.watch(nowMinutesProvider);
  if (m >= minutesPerDay) return '24:00';
  if (m < 0) return '00:00';
  return hhmm(m);
}

@riverpod
bool isAfterEvent(Ref ref) => ref.watch(nowMinutesProvider) >= minutesPerDay;
