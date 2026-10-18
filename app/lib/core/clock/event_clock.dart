import 'dart:async';

import 'package:timezone/timezone.dart' as tz;

import 'event_date.dart';

/// Source of "now" for everything time-dependent (live rows, next-up, reminders).
abstract class EventClock {
  DateTime now();

  /// Emits whenever consumers should re-evaluate time-dependent state.
  Stream<DateTime> ticks();

  /// Minutes of the event day for [now] (the meeting window is defined that way).
  int get nowMinutesOfDay => EventDate.minutesOfDay(now());
}

/// Wall clock, optionally corrected by a server offset (`serverTime` from the
/// manifest) so a wrong phone clock cannot break live states.
class RealEventClock implements EventClock {
  RealEventClock({this.tickEvery = const Duration(seconds: 30)});

  final Duration tickEvery;
  Duration _serverOffset = Duration.zero;

  void applyServerTime(DateTime serverNow) {
    _serverOffset = serverNow.difference(DateTime.now());
  }

  @override
  DateTime now() => DateTime.now().add(_serverOffset);

  @override
  Stream<DateTime> ticks() => Stream<DateTime>.periodic(tickEvery, (_) => now());

  @override
  int get nowMinutesOfDay => EventDate.minutesOfDay(now());
}

/// Dev clock: a full date-time override. Starts at [initial] (default 09:28 on
/// the event day) and can be moved to any instant; the prototype's clock chips
/// set `2027-01-28 HH:MM` Europe/Copenhagen through [setEventDayTime]. Emits
/// immediately on every change.
class OverridableEventClock implements EventClock {
  OverridableEventClock({DateTime? initial, this.tickEvery = const Duration(seconds: 30)})
    : _override = tz.TZDateTime.from(initial ?? EventDate.at(9 * 60 + 28), EventDate.location);

  final Duration tickEvery;
  tz.TZDateTime? _override;
  final _changes = StreamController<DateTime>.broadcast();

  /// `HH:MM` on the event day (`24:00` = midnight after the event).
  void setEventDayTime(int minutesOfDay) => setOverride(EventDate.at(minutesOfDay));

  /// Pins the clock to [instant]; null returns to the wall clock.
  void setOverride(DateTime? instant) {
    _override = instant == null ? null : tz.TZDateTime.from(instant, EventDate.location);
    _changes.add(now());
  }

  void clear() => setOverride(null);

  bool get isOverridden => _override != null;

  @override
  DateTime now() => _override ?? DateTime.now();

  @override
  Stream<DateTime> ticks() => StreamGroupLite.merge([
    _changes.stream,
    Stream<DateTime>.periodic(tickEvery, (_) => now()),
  ]);

  @override
  int get nowMinutesOfDay => EventDate.minutesOfDay(now());

  void dispose() => _changes.close();
}

/// Tiny stream merge so the clock has no extra dependency.
abstract final class StreamGroupLite {
  static Stream<T> merge<T>(List<Stream<T>> streams) {
    // ignore: close_sinks, closed when the last listener cancels
    late StreamController<T> ctl;
    final subs = <StreamSubscription<T>>[];
    ctl = StreamController<T>(
      onListen: () {
        for (final s in streams) {
          subs.add(s.listen(ctl.add, onError: ctl.addError));
        }
      },
      onCancel: () async {
        for (final s in subs) {
          await s.cancel();
        }
        await ctl.close();
      },
    );
    return ctl.stream;
  }
}
