import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/clock/clock_providers.dart';
import '../../../core/logic/day_items.dart';
import '../../../core/logic/next_up.dart';
import '../../../core/models/models.dart';
import '../../meet/data/cached_directory_repository.dart';
import '../../meet/data/cached_meeting_repository.dart';
import '../../program/data/cached_program_repository.dart';
import '../data/cached_agenda_repository.dart';

part 'day_providers.g.dart';

/// My day entries with clash flags. Subtitles are localised by the widgets.
@riverpod
List<DayItem> dayItems(Ref ref) => buildDayItems(
  sessions: ref.watch(sessionsProvider).value ?? const [],
  mineSessionIds: ref.watch(mineSessionIdsProvider),
  meetings: ref.watch(meetingsProvider).value ?? const [],
  people: ref.watch(peopleByIdProvider),
  subtitleFor: (_) => '',
  meetingSubtitle: (_) => '',
);

/// Day items overlapping [sessionId]'s slot, excluding itself.
@riverpod
List<DayItem> overlapsForSession(Ref ref, String sessionId) {
  final session = ref.watch(sessionByIdProvider(sessionId));
  if (session == null) return const [];
  return dayOverlaps(ref.watch(dayItemsProvider), session.startMin, session.endMin, exceptId: sessionId);
}

@riverpod
Session? nextUpSession(Ref ref) => nextUp(
  ref.watch(sessionsProvider).value ?? const [],
  ref.watch(mineSessionIdsProvider),
  ref.watch(nowMinutesProvider),
);

@riverpod
List<Session> liveSessions(Ref ref) => liveNow(
  ref.watch(sessionsProvider).value ?? const [],
  ref.watch(mineSessionIdsProvider),
  ref.watch(nowMinutesProvider),
);
