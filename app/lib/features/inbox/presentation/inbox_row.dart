import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/logic/event_format.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';

/// Prototype `map[kind]`: avatar background, glyph colour, icon per kind.
({Color bg, Color fg, String icon}) inboxStyle(InboxKind kind, MsColors c) => switch (kind) {
  InboxKind.critical => (bg: MsBrand.pink, fg: MsBrand.ink, icon: 'alert'),
  InboxKind.seat => (bg: MsBrand.pink, fg: MsBrand.ink, icon: 'check'),
  InboxKind.accepted || InboxKind.meeting => (bg: MsBrand.green, fg: MsBrand.ink, icon: 'meet'),
  InboxKind.reminder => (bg: MsBrand.cyan, fg: Colors.white, icon: 'day'),
  InboxKind.rate => (bg: const Color(0x4DF2C46B), fg: c.gold, icon: 'star'),
  InboxKind.lead => (bg: c.surf2, fg: c.tx, icon: 'scan'),
  InboxKind.stamp => (bg: const Color(0x59A069B4), fg: Colors.white, icon: 'stamp'),
  InboxKind.award => (bg: const Color(0x40F2C46B), fg: MsBrand.gold, icon: 'trophy'),
  InboxKind.chat => (bg: MsBrand.blue, fg: Colors.white, icon: 'chat'),
  _ => (bg: c.surf2, fg: c.tx, icon: 'inbox'),
};

/// "08:02" today, "Yesterday", "now" within a minute, else "28 Jan". Fixture
/// rows keep their own label.
String inboxTimeLabel(InboxItem item, DateTime now, AppLocalizations l10n, String locale) {
  if (item.atLabel.isNotEmpty) return item.atLabel == 'now' ? l10n.justNow : item.atLabel;
  final t = EventFormat.inEventZone(item.createdAt);
  final n = EventFormat.inEventZone(now);
  final today = DateTime(n.year, n.month, n.day);
  final day = DateTime(t.year, t.month, t.day);
  if (now.difference(t).inSeconds.abs() < 60) return l10n.justNow;
  if (day == today) return EventFormat.time(t, locale);
  if (today.difference(day).inDays == 1) return l10n.yesterday;
  return EventFormat.dayMonth(t, locale);
}

/// One inbox row: kind avatar (or the requester's), optional sponsored eyebrow,
/// title, body, time + unread dot, and inline Accept / Other time for a pending
/// incoming request.
class InboxRow extends StatelessWidget {
  const InboxRow({super.key, required this.item, required this.timeLabel, required this.onTap, this.person, this.pendingRequest, this.onAccept, this.onOtherTime});

  final InboxItem item;
  final String timeLabel;
  final VoidCallback onTap;
  final Person? person;
  final Meeting? pendingRequest;
  final VoidCallback? onAccept;
  final VoidCallback? onOtherTime;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final style = inboxStyle(item.kind, c);
    final p = person;
    final Widget avatar = item.kind == InboxKind.sponsored
        ? MsAvatar(color: c.surf2, child: Text((item.sponsor ?? '').substring(0, (item.sponsor ?? '').length.clamp(0, 2)), style: MsText.style(size: 13, weight: 700, color: c.tx)))
        : item.kind.isMeeting && p != null && pendingRequest != null
            ? MsAvatar(name: p.name, color: p.color, imageUrl: p.photoUrl)
            : MsAvatar(color: style.bg, child: MsIcon(style.icon, color: style.fg));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: pendingRequest == null ? c.line : Colors.transparent))),
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              avatar,
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  button: true,
                  child: InkWell(
                    onTap: onTap,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (item.kind == InboxKind.sponsored) Text(l10n.sponsoredBy(item.sponsor ?? ''), style: MsText.small.copyWith(color: c.tx, fontWeight: FontWeight.w700)),
                        Text(item.title, style: item.read ? MsText.style(size: 15, weight: 600, color: c.mut) : MsText.bold15.copyWith(color: c.tx)),
                        const SizedBox(height: 2),
                        Text(item.body, style: MsText.small.copyWith(color: c.dim)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Row(
                children: [
                  if (!item.read) Container(width: 8, height: 8, margin: const EdgeInsets.only(right: 6), decoration: const BoxDecoration(color: MsBrand.cyan, shape: BoxShape.circle)),
                  Text(timeLabel, style: MsText.small.copyWith(color: c.dim)),
                ],
              ),
            ],
          ),
        ),
        if (pendingRequest != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(56, 0, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // The same line as the person screen: Accept is reachable
                // from both, and it is the tap that hands over the address.
                Text(l10n.meetingAcceptSharesEmail, style: MsText.small.copyWith(color: c.dim)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    MsButton.small(label: l10n.accept, onPressed: onAccept),
                    const SizedBox(width: 8),
                    MsButton.small(label: l10n.otherTime, variant: MsButtonVariant.ghost, onPressed: onOtherTime),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
