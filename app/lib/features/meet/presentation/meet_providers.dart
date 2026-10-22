import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/clock/clock_providers.dart';
import '../../../core/models/models.dart';
import '../../content/data/cached_content_repository.dart';
import '../data/cached_directory_repository.dart';

part 'meet_providers.g.dart';

/// Search + group filter of the Meet tab (prototype `st.q`, `st.group`).
class MeetFilter {
  const MeetFilter({this.query = '', this.group = 'all'});
  final String query;
  final String group;

  bool get isDefault => query.trim().isEmpty && group == 'all';
  MeetFilter copyWith({String? query, String? group}) => MeetFilter(query: query ?? this.query, group: group ?? this.group);
}

@Riverpod(keepAlive: true)
class MeetFilterController extends _$MeetFilterController {
  Timer? _debounce;

  @override
  MeetFilter build() {
    ref.onDispose(() => _debounce?.cancel());
    return const MeetFilter();
  }

  void setQuery(String q) {
    state = state.copyWith(query: q);
    _searchLater();
  }

  void setGroup(String g) {
    state = state.copyWith(group: g);
    _searchLater();
  }

  void clear() => setQuery('');

  /// The cache answers immediately; the server is asked a moment later so a
  /// name not yet cached (or a fresh signup) still turns up.
  void _searchLater() {
    _debounce?.cancel();
    final f = state;
    if (f.isDefault) return;
    _debounce = Timer(const Duration(milliseconds: 400), () => ref.read(directoryRepositoryProvider).search(query: f.query, group: f.group));
  }
}

/// Directory rows for the current filter: group first, then name/company.
@riverpod
List<Person> filteredPeople(Ref ref) {
  final f = ref.watch(meetFilterControllerProvider);
  final people = ref.watch(peopleProvider).value ?? const <Person>[];
  return [
    for (final p in people)
      if ((f.group == 'all' || p.group == f.group) && p.matches(f.query)) p,
  ];
}

/// `event_config.meetingHours` → (from, to, step) in minutes; the plan's
/// defaults 08:00–18:30 / 5 min when unpublished.
@riverpod
({int from, int to, int step}) meetingWindow(Ref ref) {
  final h = ref.watch(eventConfigProvider).meetingHours;
  return (from: h.from, to: h.to, step: h.stepMin);
}

/// `event_config.suggestedSlots`, else the lists document's slots.
@riverpod
List<int> suggestedSlots(Ref ref) {
  final slots = ref.watch(eventConfigProvider).suggestedSlots;
  if (slots.isNotEmpty) return slots;
  return (ref.watch(eventListsProvider).value ?? const EventLists()).meetingSlots;
}
