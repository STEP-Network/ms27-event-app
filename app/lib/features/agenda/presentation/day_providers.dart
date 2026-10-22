import 'dart:ui' show Locale;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/logic/day_items.dart';
import '../../../core/logic/next_up.dart';
import '../../../core/models/models.dart';
import '../../content/data/cached_content_repository.dart';
import '../../meet/data/cached_directory_repository.dart';
import '../../meet/data/cached_meeting_repository.dart';
import '../../program/data/cached_program_repository.dart';
import '../../program/presentation/session_labels.dart';
import '../data/cached_agenda_repository.dart';

part 'day_providers.g.dart';

/// My day entries with clash flags.
///
/// The subtitles are built here, in the UI language, because they are what a
/// reminder reads out ("Viper, 1st floor", "Meeting, lounge A") — leaving
/// them empty made every reminder body fall back to the time range.
@riverpod
List<DayItem> dayItems(Ref ref) {
  final l10n = lookupAppLocalizations(Locale(ref.watch(uiLanguageCodeProvider)));
  final lists = ref.watch(eventListsProvider).value ?? const EventLists();
  return buildDayItems(
    sessions: ref.watch(sessionsProvider).value ?? const [],
    mineSessionIds: ref.watch(mineSessionIdsProvider),
    meetings: ref.watch(meetingsProvider).value ?? const [],
    people: ref.watch(peopleByIdProvider),
    subtitleFor: (s) => s.placeLabel(l10n, lists),
    meetingSubtitle: (m) => l10n.meetingWith(m.shortLocation),
  );
}

/// Day items overlapping [sessionId]'s slot, excluding itself.
@riverpod
List<DayItem> overlapsForSession(Ref ref, String sessionId) {
  final session = ref.watch(sessionByIdProvider(sessionId));
  if (session == null) return const [];
  return dayOverlaps(ref.watch(dayItemsProvider), session.startsAt, session.endsAt, exceptId: sessionId);
}

@riverpod
Session? nextUpSession(Ref ref) => nextUp(
  ref.watch(sessionsProvider).value ?? const [],
  ref.watch(mineSessionIdsProvider),
  ref.watch(eventNowProvider),
);

@riverpod
List<Session> liveSessions(Ref ref) => liveNow(
  ref.watch(sessionsProvider).value ?? const [],
  ref.watch(mineSessionIdsProvider),
  ref.watch(eventNowProvider),
);
