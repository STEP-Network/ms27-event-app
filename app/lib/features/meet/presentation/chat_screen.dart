import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../app/theme/ms_theme.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../../safety/presentation/report_sheet.dart';
import '../data/cached_directory_repository.dart';
import '../data/cached_meeting_repository.dart';
import '../data/chat_repository_impl.dart';

/// vChat: meeting card, bubbles, quick replies (content list), input + send.
/// [id] is the other person's id or the meeting id. Marks their lines read
/// while open and polls every 5 s.
class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  String? _meetingId;
  ActiveChat? _active;

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    final id = _meetingId;
    final active = _active;
    // Saved at bind time: `ref` is off limits in dispose.
    if (id != null && active != null) Future<void>.microtask(() => active.clear(id));
    super.dispose();
  }

  Meeting? _meeting() {
    final all = ref.watch(meetingsProvider).value ?? const <Meeting>[];
    return all.where((m) => m.id == widget.id || m.personId == widget.id).firstOrNull;
  }

  void _bind(Meeting m) {
    if (_meetingId == m.id) return;
    _meetingId = m.id;
    _active = ref.read(activeChatProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _active?.set(m.id);
      ref.read(chatRepositoryProvider).markRead(m.id);
    });
  }

  Future<void> _send(String text, {bool quick = false}) async {
    final id = _meetingId;
    if (id == null || text.trim().isEmpty) return;
    _input.clear();
    await ref.read(chatRepositoryProvider).send(id, text, quick: quick);
    _scrollToEnd();
  }

  void _scrollToEnd() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 200), curve: Curves.easeOut);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final meeting = _meeting();
    final person = ref.watch(peopleByIdProvider)[meeting?.personId ?? widget.id];
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    if (meeting != null) {
      _bind(meeting);
      ref.watch(chatPollerProvider(meeting.id));
      ref.listen(chatMessagesProvider(meeting.id), (prev, next) {
        final before = prev?.value?.length ?? 0;
        final after = next.value?.length ?? 0;
        if (after > before) {
          _scrollToEnd();
          if (next.value!.last.fromMe == false) ref.read(chatRepositoryProvider).markRead(meeting.id);
        }
      });
    }
    final messages = meeting == null ? const <ChatMessage>[] : ref.watch(chatMessagesProvider(meeting.id)).value ?? const <ChatMessage>[];

    return Scaffold(
      body: SafeArea(
        // Bottom stays open so the composer's own padding clears the tab bar.
        bottom: false,
        child: Column(
          children: [
            BackHeader(
              title: person?.name ?? '',
              trailing: person == null
                  ? null
                  : MsIconButton(
                      icon: const MsIcon('alert'),
                      label: l10n.safetyAction,
                      onPressed: () => unawaited(showReportSheet(context, person: person)),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: MsCard(
                color: c.surf2,
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MsTag(label: l10n.meetingTag, kind: MsTagKind.meeting),
                    const SizedBox(height: 4),
                    Text(meeting == null ? l10n.noMeeting : '${meeting.timeLabel}, ${meeting.location}', style: MsText.bold15.copyWith(color: c.tx)),
                  ],
                ),
              ),
            ),
            Expanded(
              child: messages.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        l10n.chatEmpty(person?.firstName ?? ''),
                        textAlign: TextAlign.center,
                        style: MsText.small.copyWith(color: c.mut),
                      ),
                    )
                  : ListView.builder(
                      controller: _scroll,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: messages.length,
                      itemBuilder: (_, i) => _Bubble(
                        messages[i],
                        // Long-press one of their messages to report THAT
                        // message. Without this the organisers' queue would
                        // always show a complaint with no evidence and they
                        // would have to ask what was said.
                        onReport: person == null || messages[i].fromMe
                            ? null
                            : () => unawaited(showReportSheet(context, person: person, messageId: messages[i].id)),
                      ),
                    ),
            ),
            if (meeting != null && meeting.isAccepted)
              MsChipRow(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 2),
                children: [for (final q in lists.quickReplies) MsChip(label: q, onTap: () => _send(q, quick: true))],
              ),
            Padding(
              // Clears the tab bar and the raised Ticket button like the scroll inset does.
              padding: EdgeInsets.fromLTRB(20, 10, 20, 10 + MediaQuery.paddingOf(context).bottom + kTabBarRaisedOverhang),
              child: Container(
                padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
                decoration: BoxDecoration(
                  color: c.surf,
                  borderRadius: BorderRadius.circular(MsRadius.field),
                  border: Border.all(color: c.line),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _input,
                        enabled: meeting != null && meeting.isAccepted,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (v) => _send(v),
                        style: MsText.style(size: 15, weight: 500, color: c.tx),
                        decoration: InputDecoration(
                          isCollapsed: true,
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          hintText: l10n.message,
                          hintStyle: MsText.style(size: 15, weight: 500, color: c.dim),
                        ),
                      ),
                    ),
                    Semantics(
                      label: l10n.send,
                      button: true,
                      child: MsButton.small(
                        label: '',
                        icon: const MsIcon('send', size: 18),
                        onPressed: meeting != null && meeting.isAccepted ? () => _send(_input.text) : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// `.bubble.me` / `.bubble.them`.
class _Bubble extends StatelessWidget {
  const _Bubble(this.m, {this.onReport});
  final ChatMessage m;

  /// Long-press to report this message. Null for my own messages — reporting
  /// yourself is refused anyway, and offering it reads as a mistake.
  final VoidCallback? onReport;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final l10n = AppLocalizations.of(context);
    return Align(
      alignment: m.fromMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Opacity(
        opacity: m.pending ? .6 : 1,
        child: GestureDetector(
          onLongPress: onReport,
          child: Semantics(
            button: onReport != null,
            hint: onReport == null ? null : l10n.safetyAction,
            child: Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * .76),
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: m.fromMe ? c.priBg : c.surf,
                border: m.fromMe ? null : Border.all(color: c.line),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(m.fromMe ? 18 : 6),
                  bottomRight: Radius.circular(m.fromMe ? 6 : 18),
                ),
              ),
              child: Text(m.body, style: MsText.style(size: 14.5, weight: 500, color: m.fromMe ? c.priTx : c.tx)),
            ),
          ),
        ),
      ),
    );
  }
}
