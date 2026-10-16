import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/logic/day_items.dart';
import '../../../core/logic/seats.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/ms_overlays.dart';
import '../../meet/data/cached_meeting_repository.dart';
import '../../program/data/cached_program_repository.dart';
import '../data/cached_agenda_repository.dart';
import '../domain/agenda_repository.dart';
import 'day_providers.dart';

/// Agenda writes with the prototype's toasts and undo. Pure glue between the UI,
/// the repositories and the toast overlay.
class AgendaActions {
  AgendaActions(this._ref, this._l10n);

  final WidgetRef _ref;
  final AppLocalizations _l10n;

  ToastController get _toast => _ref.read(toastControllerProvider.notifier);
  CachedAgendaRepository get _repo => _ref.read(cachedAgendaRepositoryProvider);

  List<DayItem> _overlaps(Session s) => dayOverlaps(_ref.read(dayItemsProvider), s.startMin, s.endMin, exceptId: s.id);

  /// Add/remove toggle for Main Stage and breakout sessions.
  Future<void> toggle(Session s) async {
    final mine = _ref.read(mineSessionIdsProvider).contains(s.id);
    if (mine) {
      await _repo.remove(s.id);
      _toast.show(_l10n.toastRemovedFromMyDay, onUndo: () => _repo.add(s.id), undoLabel: _l10n.undo);
      return;
    }
    await _repo.add(s.id);
    final o = _overlaps(s);
    _toast.show(
      o.isEmpty ? _l10n.toastAddedToMyDay : _l10n.toastAddedOverlaps(o.first.title),
      onUndo: () => _repo.remove(s.id),
      undoLabel: _l10n.undo,
    );
  }

  Future<void> book(Session s) async {
    final a = _ref.read(availabilityProvider).value?[s.id];
    final left = seatsLeft(capacity: a?.capacity ?? s.capacity ?? 0, bookedByOthers: a?.bookedByOthers ?? s.baseBooked ?? 0, mine: false);
    if (left <= 0) return;
    final o = _overlaps(s);
    await _repo.book(s.id);
    _toast.show(
      o.isEmpty ? _l10n.toastSeatBooked : _l10n.toastSeatBookedOverlaps(o.first.title),
      onUndo: () => _repo.cancelBooking(s.id),
      undoLabel: _l10n.undo,
    );
  }

  Future<void> cancelBooking(Session s) async {
    await _repo.cancelBooking(s.id);
    _toast.show(_l10n.toastSeatCancelled, onUndo: () => _repo.book(s.id), undoLabel: _l10n.undo);
  }

  Future<void> joinWaitlist(Session s) async {
    await _repo.joinWaitlist(s.id);
    _toast.show(_l10n.toastOnWaitlist);
  }

  Future<void> leaveWaitlist(Session s) => _repo.leaveWaitlist(s.id);

  /// "Remove"/"Cancel" from the My day timeline (prototype `dayrm`).
  Future<void> removeDayItem(DayItem item) async {
    if (item.kind == DayItemKind.meeting) {
      final meetings = _ref.read(meetingsProvider).value ?? const <Meeting>[];
      final m = meetings.where((x) => x.personId == item.personId).firstOrNull;
      if (m == null) return;
      await _ref.read(meetingRepositoryProvider).cancel(m.id);
      _toast.show(_l10n.toastMeetingCancelled);
      return;
    }
    final agenda = _ref.read(agendaBySessionProvider)[item.id];
    final wasBooked = agenda?.kind == AgendaKind.booked;
    await _repo.remove(item.id);
    _toast.show(
      wasBooked ? _l10n.toastSeatCancelled : _l10n.toastRemovedFromMyDay,
      onUndo: () => wasBooked ? _repo.book(item.id) : _repo.add(item.id),
      undoLabel: _l10n.undo,
    );
  }

  /// Toast for a server rejection after the optimistic revert (plan: 409 →
  /// revert + toast), or for a seat that became a waitlist place.
  void showFailure(AgendaFailure f) {
    final text = switch (f.error.code) {
      'waitlisted' => _l10n.toastWaitlistedInstead,
      ApiErrorCodes.sessionFull => _l10n.toastSessionFull,
      ApiErrorCodes.bookingClosed => _l10n.toastBookingClosed,
      _ => f.error.isConflict
          ? _l10n.toastSessionFull
          : f.error.message.isEmpty
              ? f.error.code
              : f.error.message,
    };
    _toast.show(text);
  }
}
