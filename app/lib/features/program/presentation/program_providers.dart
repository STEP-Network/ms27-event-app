import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/logic/for_you.dart';
import '../../../core/models/models.dart';
import '../../content/data/cached_content_repository.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../data/cached_program_repository.dart';

part 'program_providers.g.dart';

enum ProgramSegment { all, forYou, main, breakouts, masterclass }

class ProgramFilter {
  const ProgramFilter({this.segment = ProgramSegment.all, this.track, this.query = ''});

  final ProgramSegment segment;
  final String? track;
  final String query;

  bool get isDefault => segment == ProgramSegment.all && query.trim().isEmpty;

  ProgramFilter copyWith({ProgramSegment? segment, String? Function()? track, String? query}) => ProgramFilter(
    segment: segment ?? this.segment,
    track: track == null ? this.track : track(),
    query: query ?? this.query,
  );
}

/// Programme filter state (prototype `st.filter`, `st.track`, `st.pq`). Kept alive
/// so it survives tab switches like the prototype's persisted state.
@Riverpod(keepAlive: true)
class ProgramFilterController extends _$ProgramFilterController {
  @override
  ProgramFilter build() => const ProgramFilter();

  void setSegment(ProgramSegment s) =>
      state = state.copyWith(segment: s, track: s == ProgramSegment.breakouts ? null : () => null);

  void toggleTrack(String id) => state = state.copyWith(track: () => state.track == id ? null : id);

  void setQuery(String q) => state = state.copyWith(query: q);

  void clearQuery() => state = state.copyWith(query: '');
}

/// Sessions after segment, track and search filters (prototype `vProgram` items).
@riverpod
List<Session> filteredSessions(Ref ref) {
  final all = ref.watch(sessionsProvider).value ?? const <Session>[];
  final f = ref.watch(programFilterControllerProvider);
  final interests = ref.watch(myInterestsProvider);
  final lists = ref.watch(eventListsProvider).value ?? const EventLists();
  final q = f.query.trim().toLowerCase();
  return [
    for (final s in all)
      if (_matchesSegment(s, f.segment, interests) &&
          (f.track == null || s.kind != SessionKind.breakout || s.track == f.track) &&
          (q.isEmpty || '${s.title} ${s.who} ${s.room ?? ''} ${lists.trackName(s.track)}'.toLowerCase().contains(q)))
        s,
  ];
}

bool _matchesSegment(Session s, ProgramSegment seg, Set<String> interests) => switch (seg) {
  ProgramSegment.all => true,
  ProgramSegment.forYou => isForYou(s.interests, interests),
  ProgramSegment.main => s.kind == SessionKind.main,
  ProgramSegment.breakouts => s.kind == SessionKind.breakout,
  ProgramSegment.masterclass => s.kind == SessionKind.masterclass,
};

/// Sessions grouped by start instant, in programme order.
@riverpod
List<(DateTime, List<Session>)> sessionsByStart(Ref ref) {
  final groups = <int, (DateTime, List<Session>)>{};
  for (final s in ref.watch(filteredSessionsProvider)) {
    groups.putIfAbsent(s.startsAt.millisecondsSinceEpoch, () => (s.startsAt, <Session>[])).$2.add(s);
  }
  return groups.values.toList();
}
