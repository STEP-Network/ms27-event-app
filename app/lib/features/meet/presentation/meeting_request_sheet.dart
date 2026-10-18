import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/event_date.dart';
import '../../../core/data/apis.dart';
import '../../../core/logic/availability.dart';
import '../../../core/logic/day_items.dart';
import '../../../core/logic/time.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../agenda/presentation/day_providers.dart';
import '../../program/data/cached_program_repository.dart';
import '../data/cached_meeting_repository.dart';
import 'meet_providers.dart';
import 'request_sheet_widgets.dart';

/// `reqSheet(pid)`: suggested slots (you/them busy), "Other time" with a
/// 5-minute picker bounded by `event_config.meetingHours`, location with free
/// tables, optional note, Send. With [existing] it proposes another time.
Future<void> showMeetingRequestSheet(BuildContext context, {required Person person, Meeting? existing}) =>
    showMsSheet<void>(context, builder: (_) => MeetingRequestSheet(person: person, existing: existing));

class MeetingRequestSheet extends ConsumerStatefulWidget {
  const MeetingRequestSheet({super.key, required this.person, this.existing});

  final Person person;
  final Meeting? existing;

  @override
  ConsumerState<MeetingRequestSheet> createState() => _MeetingRequestSheetState();
}

class _MeetingRequestSheetState extends ConsumerState<MeetingRequestSheet> {
  final _note = TextEditingController();
  MeetingAvailability? _server;
  LocationAvailability? _tables;
  int? _selected;
  bool _custom = false;
  late int _customTime;
  String? _locationId;
  CustomTimeCheck _check = const CustomTimeCheck();
  bool _needTime = false;
  bool _initialised = false;

  String? get _exceptId => widget.existing == null ? null : 'mt-${widget.person.id}';

  @override
  void initState() {
    super.initState();
    final w = ref.read(meetingWindowProvider);
    _customTime = (13 * 60).clamp(w.from, w.to);
    ref.read(meetingRepositoryProvider).availability(widget.person.id).then((a) {
      if (!mounted) return;
      setState(() => _server = a);
      _initialise();
    });
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  List<SlotAvailability> _slots(List<DayItem> dayItems) => slotsFor(
    suggested: ref.read(suggestedSlotsProvider),
    dayItems: dayItems,
    theirBusy: widget.person.busyMinutes,
    exceptId: _exceptId,
    server: _server,
  );

  /// First free slot preselected, first location (prototype defaults). Runs
  /// once the day items and locations have arrived.
  void _initialise() {
    if (_initialised || !mounted) return;
    final locations = ref.read(locationsOrSeedProvider);
    if (locations.isEmpty) return;
    _initialised = true;
    _locationId ??= locations.first.id;
    final first = _slots(ref.read(dayItemsProvider)).where((s) => s.free).firstOrNull;
    if (first != null) _select(first.startMin);
  }

  void _select(int start) {
    setState(() {
      _selected = start;
      _needTime = false;
    });
    _loadTables(start);
  }

  Future<void> _loadTables(int start) async {
    final t = await ref.read(meetingRepositoryProvider).freeTables(start);
    if (!mounted || _selected != start) return;
    setState(() {
      _tables = t;
      _locationId = pickLocation(ref.read(locationsOrSeedProvider), t?.freeTables, _locationId);
    });
  }

  void _onCustomChanged(int minutes) {
    final w = ref.read(meetingWindowProvider);
    final check = checkCustomTime(
      startMin: minutes,
      fromMin: w.from,
      toMin: w.to,
      stepMin: w.step,
      dayItems: ref.read(dayItemsProvider),
      theirBusy: widget.person.busyMinutes,
      exceptId: _exceptId,
    );
    setState(() {
      _customTime = minutes;
      _check = check;
      _selected = check.canSend ? minutes : null;
      _needTime = false;
    });
    if (check.canSend) _loadTables(minutes);
  }

  Future<void> _send() async {
    final l10n = AppLocalizations.of(context);
    final start = _selected;
    final locations = ref.read(locationsOrSeedProvider);
    final location = locations.where((l) => l.id == _locationId).firstOrNull;
    if (start == null || location == null) {
      setState(() => _needTime = true);
      return;
    }
    final repo = ref.read(meetingRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    Navigator.of(context).pop();
    if (widget.existing != null) {
      await repo.propose(meetingId: widget.existing!.id, startMin: start, location: location, note: _note.text.trim());
    } else {
      await repo.request(personId: widget.person.id, startMin: start, location: location, note: _note.text.trim());
    }
    toast.show(l10n.toastRequestSent(widget.person.firstName));
  }

  /// "12:30 lunch": the break (info session) the slot falls into, from content.
  static String? _suffix(int start, List<Session> sessions) {
    final at = EventDate.at(start);
    return sessions.where((s) => s.kind == SessionKind.info && !s.startsAt.isAfter(at) && at.isBefore(s.endsAt)).map((s) => s.title.toLowerCase()).firstOrNull;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final p = widget.person;
    final w = ref.watch(meetingWindowProvider);
    final locations = ref.watch(locationsOrSeedProvider);
    final dayItems = ref.watch(dayItemsProvider);
    final sessions = ref.watch(sessionsProvider).value ?? const <Session>[];
    ref.watch(suggestedSlotsProvider);
    if (!_initialised && locations.isNotEmpty) WidgetsBinding.instance.addPostFrameCallback((_) => _initialise());
    final slots = _slots(dayItems);
    final warning = _needTime
        ? l10n.chooseATimeFirst
        : _custom
            ? switch (_check.error ?? _check.warning) {
                CustomTimeIssue.outsideWindow => l10n.warnOutsideWindow(hhmm(w.from), hhmm(w.to)),
                CustomTimeIssue.offStep => l10n.warnOffStep(w.step),
                CustomTimeIssue.overlapsMyDay => l10n.warnOverlapsDay(_check.hit!.title, _check.hit!.startLabel, _check.hit!.endLabel),
                CustomTimeIssue.theyLookBusy => l10n.warnTheyLookBusy(p.firstName),
                null => null,
              }
            : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            MsAvatar(name: p.name, color: p.color, imageUrl: p.photoUrl),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name, style: MsText.style(size: 17, weight: 700, color: MsBrand.sheetText)),
                  Text(p.role, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
                ],
              ),
            ),
            IconButton(tooltip: l10n.close, onPressed: () => Navigator.of(context).maybePop(), icon: const MsIcon('x', color: MsBrand.sheetMuted)),
          ],
        ),
        SheetLabel(l10n.pickATime),
        MsChipWrap(
          children: [
            for (final s in slots)
              SlotChip(
                slot: s,
                selected: !_custom && _selected == s.startMin,
                suffix: _suffix(s.startMin, sessions),
                onTap: () {
                  setState(() => _custom = false);
                  _select(s.startMin);
                },
              ),
            MsChip(
              label: l10n.otherTime,
              selected: _custom,
              onSheet: true,
              onTap: () {
                setState(() => _custom = true);
                _onCustomChanged(_customTime);
              },
            ),
          ],
        ),
        if (_custom) ...[
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 6),
            child: Text(l10n.customTimeLabel(hhmm(w.from), hhmm(w.to)), style: MsText.small.copyWith(color: MsBrand.sheetText)),
          ),
          SizedBox(
            height: 140,
            child: CupertinoTheme(
              data: const CupertinoThemeData(brightness: Brightness.light),
              child: CupertinoDatePicker(
                key: const ValueKey('customTimePicker'),
                mode: CupertinoDatePickerMode.time,
                use24hFormat: true,
                minuteInterval: w.step,
                initialDateTime: DateTime(EventDate.year, EventDate.month, EventDate.day, _customTime ~/ 60, _customTime % 60),
                onDateTimeChanged: (d) => _onCustomChanged(d.hour * 60 + d.minute),
              ),
            ),
          ),
        ],
        const SizedBox(height: 8),
        Text(l10n.slotsHint(p.firstName), style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
        if (warning != null) SheetWarning(warning),
        SheetLabel(l10n.where),
        LocationPicker(locations: locations, freeTables: _selected == null ? null : _tables?.freeTables, selectedId: _locationId, onSelect: (id) => setState(() => _locationId = id)),
        Text(l10n.tablesHeldNote, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
        SheetLabel(l10n.noteLabel, hint: l10n.optional),
        TextField(
          controller: _note,
          maxLines: 3,
          maxLength: 300,
          style: MsText.body.copyWith(color: MsBrand.sheetText),
          decoration: InputDecoration(hintText: l10n.notePlaceholder, counterText: '', fillColor: MsBrand.sheetChip),
        ),
        const SizedBox(height: 20),
        MsButton(label: l10n.sendRequest, variant: MsButtonVariant.blue, onPressed: _send),
      ],
    );
  }
}
