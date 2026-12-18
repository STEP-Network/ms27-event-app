import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../contacts/data/cached_contact_repository.dart';
import '../../contacts/presentation/contact_scan_sheet.dart';
import '../../content/data/cached_content_repository.dart';
import '../../content/presentation/app_text.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../data/cached_directory_repository.dart';
import '../data/cached_meeting_repository.dart';
import 'meet_providers.dart';
import 'meeting_actions.dart';
import 'person_row.dart';

/// vMeet: scan button, search, hidden warning, "Suggested for you", group
/// chips, the People I met row and the directory with meeting status.
class MeetScreen extends ConsumerStatefulWidget {
  const MeetScreen({super.key});

  @override
  ConsumerState<MeetScreen> createState() => _MeetScreenState();
}

class _MeetScreenState extends ConsumerState<MeetScreen> {
  late final TextEditingController _search = TextEditingController(text: ref.read(meetFilterControllerProvider).query);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final filter = ref.watch(meetFilterControllerProvider);
    final ctl = ref.read(meetFilterControllerProvider.notifier);
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final profile = ref.watch(profileProvider).value ?? const Profile();
    final people = ref.watch(filteredPeopleProvider);
    final allPeople = ref.watch(peopleProvider).value ?? const <Person>[];
    final meetings = ref.watch(meetingByPersonProvider);
    final contacts = ref.watch(contactsByIdProvider);
    final suggestions = filter.isDefault && profile.interests.isNotEmpty ? ref.watch(recommendationsProvider) : const <Recommendation>[];
    final actions = MeetingActions(ref, l10n);
    ref.listen(meetingFailuresProvider, (_, next) {
      final f = next.value;
      if (f != null) actions.showFailure(f, person: allPeople.where((p) => p.id == f.personId).firstOrNull);
    });

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: context.scrollBottomInset),
          children: [
            PageHeader(
              title: l10n.meetTitle,
              actions: [MsButton.small(label: l10n.scanAPerson, icon: const MsIcon('scan', size: 18), onPressed: () => showContactScanSheet(context))],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: MsSearchField(controller: _search, hint: l10n.meetSearchPlaceholder, semanticLabel: l10n.meetSearchLabel, clearLabel: l10n.clearSearch, onChanged: ctl.setQuery),
            ),
            if (!profile.visible)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: MsCard(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                  // No "Change" any more (2026-12-16). Being in the attendee
                  // list is not hers to switch off, so being OUT of it means
                  // an organiser took her out — and sending her to a Settings
                  // screen with no such control would be a dead end.
                  child: Text(l10n.hiddenWarning, style: MsText.small.copyWith(color: c.mut)),
                ),
              ),
            if (suggestions.isNotEmpty) ...[
              Padding(padding: const EdgeInsets.fromLTRB(20, 20, 20, 8), child: Text(l10n.suggestedForYou, style: MsText.h2.copyWith(color: c.tx))),
              SizedBox(
                // 168 at 100% text. The card is an avatar plus ~69px of text at
                // scale 1, so only the text's share grows with the user's text
                // size — a fixed 168 overflowed at 1.3× and 2.0× (responsive
                // sweep, 2026-12-18).
                height: 99 + MediaQuery.textScalerOf(context).scale(69),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: suggestions.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (_, i) => _SuggestionCard(rec: suggestions[i], lists: lists, onTap: () => actions.openPerson(context, suggestions[i].personId)),
                ),
              ),
            ],
            MsChipRow(
              children: [
                for (final g in lists.directoryGroups(l10n.groupEveryone)) MsChip(label: g.label, selected: filter.group == g.id, onTap: () => ctl.setGroup(g.id)),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (contacts.isNotEmpty && filter.query.trim().isEmpty)
                    InkWell(
                      onTap: () => context.push(Routes.met),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(0, 14, 0, 4),
                        child: Row(
                          children: [
                            MsAvatar(color: c.surf2, child: MsIcon('meet', color: c.tx)),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l10n.peopleIMet, style: MsText.bold15.copyWith(color: c.tx)),
                                  Text(l10n.savedContacts(contacts.length), style: MsText.small.copyWith(color: c.dim)),
                                ],
                              ),
                            ),
                            MsIcon('next', color: c.dim),
                          ],
                        ),
                      ),
                    ),
                  for (final p in people)
                    PersonRow(
                      person: p,
                      flag: contacts.containsKey(p.id) ? l10n.met : null,
                      onTap: () => actions.openPerson(context, p.id),
                      trailing: _StatusTrailing(person: p, meeting: meetings[p.id], onRequest: () => actions.request(context, p)),
                    ),
                  if (people.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      child: Text(
                        allPeople.isEmpty ? ref.watch(appTextProvider('empty.meet', l10n.meetEmpty)) : l10n.meetNoMatch(filter.query),
                        textAlign: TextAlign.center,
                        style: MsText.body.copyWith(color: c.mut),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Speaker chip / Request / accepted time / Wants to meet / Requested.
class _StatusTrailing extends StatelessWidget {
  const _StatusTrailing({required this.person, required this.meeting, required this.onRequest});
  final Person person;
  final Meeting? meeting;
  final VoidCallback onRequest;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final m = meeting;
    if (m == null) {
      return person.isSpeaker ? MsChip(label: l10n.speaker) : MsButton.small(label: l10n.request, variant: MsButtonVariant.ghost, onPressed: onRequest);
    }
    if (m.isAccepted) return StatusText(m.timeLabel, color: c.ok);
    if (m.direction == MeetingDirection.incoming) return StatusText(l10n.wantsToMeet, color: c.warn);
    return StatusText(l10n.requested, color: c.accent);
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({required this.rec, required this.lists, required this.onTap});
  final Recommendation rec;
  final EventLists lists;
  final VoidCallback onTap;

  /// Why this person is suggested, in the server's own priority order.
  String _reason(AppLocalizations l10n) {
    if (rec.sharedInterests.isNotEmpty) return rec.sharedInterests.map(lists.interestName).join(', ');
    if (rec.sharedSessions > 0) return l10n.suggestionSharedSessions(rec.sharedSessions);
    final role = rec.complementaryWorkType;
    return role == null ? '' : l10n.suggestionWorksIn(lists.workTypeName(role));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final p = rec.person!;
    return SizedBox(
      width: 170,
      child: MsCard(
        padding: const EdgeInsets.all(14),
        onTap: onTap,
        semanticLabel: p.name,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MsAvatar(name: p.name, color: p.color, imageUrl: p.photoUrl),
            const SizedBox(height: 10),
            Text(p.name, style: MsText.style(size: 14.5, weight: 700, color: c.tx), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(p.role, style: MsText.small.copyWith(color: c.dim), maxLines: 2, overflow: TextOverflow.ellipsis),
            const Spacer(),
            Text(
              _reason(AppLocalizations.of(context)),
              style: MsText.small.copyWith(color: c.accent, fontWeight: FontWeight.w700),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
