import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/event_date.dart';
import '../../../core/logic/time.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../contacts/data/cached_contact_repository.dart';
import '../../content/data/cached_content_repository.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../../program/data/cached_program_repository.dart';
import '../../program/presentation/session_row.dart';
import '../../safety/presentation/report_sheet.dart';
import '../data/cached_directory_repository.dart';
import '../data/cached_meeting_repository.dart';
import 'meeting_actions.dart';

/// vPerson: avatar, name, role, interest chips (shared ones highlighted), the
/// meeting block in its four states and the People I met line.
class PersonScreen extends ConsumerWidget {
  const PersonScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final person = ref.watch(peopleByIdProvider)[id];
    final chatEnabled = ref.watch(featureFlagProvider('chat'));
    if (person == null) {
      ref.watch(_personFetchProvider(id));
      return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              const BackHeader(title: ''),
              Padding(padding: const EdgeInsets.all(32), child: Text(l10n.personNotFound, textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut))),
            ],
          ),
        ),
      );
    }
    final p = person;
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final mine = ref.watch(myInterestsProvider);
    final meeting = ref.watch(meetingByPersonProvider)[p.id];
    final contact = ref.watch(contactsByIdProvider)[p.id];
    final actions = MeetingActions(ref, l10n);
    ref.listen(meetingFailuresProvider, (_, next) {
      final f = next.value;
      if (f != null && f.personId == p.id) actions.showFailure(f, person: p);
    });

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: context.scrollBottomInset),
          children: [
            // Report or block sits in the header's trailing slot, which keeps
            // the 42 px spacer accounting right and puts it where a person
            // looks for it — not buried under the meeting buttons.
            BackHeader(
              trailing: MsIconButton(
                icon: const MsIcon('alert'),
                label: l10n.safetyAction,
                onPressed: () => unawaited(showReportSheet(context, person: p)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: Column(
                children: [
                  MsAvatar(name: p.name, color: p.color, imageUrl: p.photoUrl, size: 88, radius: 28, fontSize: 28),
                  const SizedBox(height: 14),
                  Text(p.name, textAlign: TextAlign.center, style: MsText.display.copyWith(fontSize: 24, color: c.tx)),
                  const SizedBox(height: 4),
                  Text(p.role, textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
                  if (p.interests.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: MsChipWrap(
                        alignment: WrapAlignment.center,
                        children: [
                          for (final i in p.interests) MsChip(label: lists.interestName(i), textColor: mine.contains(i) ? c.accent : null),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // A speaker is there to be heard, not booked (2026-12-22):
                  // no meeting block — her talk and bio stand in its place.
                  if (p.isSpeaker) _SpeakerBlock(person: p) else _MeetingBlock(person: p, meeting: meeting, actions: actions, chatEnabled: chatEnabled),
                  const SizedBox(height: 12),
                  if (contact != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        l10n.inPeopleIMetSince(metAtLabel(contact.metAt, l10n)),
                        textAlign: TextAlign.center,
                        style: MsText.small.copyWith(color: c.mut),
                      ),
                    )
                  else
                    MsButton.ghost(label: l10n.saveToPeopleIMet, onPressed: () => actions.saveContact(p)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "09:28" on the event day, "the summit" after it (prototype `NOW()==='24:00'`).
String metAtLabel(DateTime metAt, AppLocalizations l10n) {
  final m = EventDate.minutesOfDay(metAt);
  return m >= minutesPerDay || m < 0 ? l10n.theSummit : hhmm(m);
}

/// One-off `GET /directory/:id` when the person is not cached yet.
final _personFetchProvider = FutureProvider.autoDispose.family<void, String>((ref, id) async {
  await ref.read(directoryRepositoryProvider).fetchPerson(id);
});

/// The speaker view: bio from the programme's speaker record and the
/// session(s) she is on, each with the ordinary add-to-My-day toggle. The
/// server refuses meetings with speakers either way (`speaker_not_meetable`);
/// this is the friendly half of that decision.
class _SpeakerBlock extends ConsumerWidget {
  const _SpeakerBlock({required this.person});
  final Person person;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final sid = person.programmeSpeakerId;
    final info = sid == null ? null : (ref.watch(speakerInfosProvider).value ?? const {})[sid];
    final sessions = [
      for (final s in ref.watch(sessionsProvider).value ?? const <Session>[])
        if (sid != null && s.speakerIds.contains(sid)) s,
    ]..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    final bio = info?.bio?.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (bio != null && bio.isNotEmpty) ...[
          Text(l10n.about, style: MsText.h2.copyWith(color: c.tx)),
          const SizedBox(height: 8),
          Text(bio, style: MsText.body.copyWith(color: c.mut)),
          const SizedBox(height: 16),
        ],
        if (sessions.isNotEmpty) ...[
          Text(l10n.speakerOnStage, style: MsText.h2.copyWith(color: c.tx)),
          const SizedBox(height: 6),
          for (final s in sessions) SessionRow(session: s),
        ],
      ],
    );
  }
}

class _MeetingBlock extends StatelessWidget {
  const _MeetingBlock({required this.person, required this.meeting, required this.actions, required this.chatEnabled});
  final Person person;
  final Meeting? meeting;
  final MeetingActions actions;
  /// §11's cut order can switch 1:1 chat off; the route is closed in
  /// `router.dart`, so the button has to go too rather than lead nowhere.
  final bool chatEnabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final m = meeting;
    if (m == null) return MsButton(label: l10n.requestAMeeting, onPressed: () => actions.request(context, person));
    if (m.isAccepted) {
      return MsCard(
        color: c.surf2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MsTag(label: l10n.meetingConfirmed, kind: MsTagKind.meeting),
            const SizedBox(height: 6),
            Text(m.timeAndPlace, style: MsText.bold15.copyWith(color: c.tx)),
            if (m.note.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text('"${m.note}"', style: MsText.style(size: 14, weight: 400, color: c.mut).copyWith(fontStyle: FontStyle.italic)),
              ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (chatEnabled)
                  MsButton.small(label: l10n.message, icon: const MsIcon('chat', size: 16), onPressed: () => actions.openChat(context, person)),
                MsButton.small(label: l10n.cancelMeeting, variant: MsButtonVariant.ghost, onPressed: () => actions.cancel(m)),
              ],
            ),
          ],
        ),
      );
    }
    if (m.isIncomingRequest) {
      return MsCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.wantsToMeetNamed(person.firstName), style: MsText.bold15.copyWith(color: c.tx)),
            const SizedBox(height: 4),
            Text(m.timeAndPlace, style: MsText.body.copyWith(color: c.mut)),
            if (m.note.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text('"${m.note}"', style: MsText.style(size: 14, weight: 400, color: c.tx).copyWith(fontStyle: FontStyle.italic)),
              ),
            const SizedBox(height: 14),
            // Said where the decision is made (2026-12-17). The notice at
            // onboarding says it too, but that was weeks ago and this is the
            // tap that actually hands the address over — `serializeMeeting`
            // fills `otherParty.email` the moment the status turns accepted,
            // deliberately bypassing `fieldVisibility.email`.
            Text(l10n.meetingAcceptSharesEmail, style: MsText.small.copyWith(color: c.dim)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                MsButton.small(label: l10n.accept, onPressed: () => actions.accept(m)),
                MsButton.small(label: l10n.otherTime, variant: MsButtonVariant.ghost, onPressed: () => actions.request(context, person, existing: m)),
                MsButton.small(
                  label: l10n.decline,
                  variant: MsButtonVariant.ghost,
                  onPressed: () async {
                    await actions.decline(m);
                    if (context.mounted && context.canPop()) context.pop();
                  },
                ),
              ],
            ),
          ],
        ),
      );
    }
    return MsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.requestSent, style: MsText.bold15.copyWith(color: c.tx)),
          const SizedBox(height: 4),
          Text(m.hasLocation ? l10n.requestSentBody(m.timeLabel, m.location, person.firstName) : l10n.requestSentBodyNoPlace(m.timeLabel, person.firstName), style: MsText.body.copyWith(color: c.mut)),
        ],
      ),
    );
  }
}
