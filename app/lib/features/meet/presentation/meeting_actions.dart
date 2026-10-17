import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/ms_overlays.dart';
import '../../contacts/data/cached_contact_repository.dart';
import '../data/cached_meeting_repository.dart';
import '../domain/meeting_repository.dart';
import 'meeting_request_sheet.dart';

/// Meeting + contact writes with the prototype's toasts. Glue only.
class MeetingActions {
  MeetingActions(this._ref, this._l10n);

  final WidgetRef _ref;
  final AppLocalizations _l10n;

  ToastController get _toast => _ref.read(toastControllerProvider.notifier);
  MeetingRepository get _meetings => _ref.read(meetingRepositoryProvider);

  Future<void> accept(Meeting m) async {
    await _meetings.accept(m.id);
    _toast.show(_l10n.toastMeetingConfirmed);
  }

  Future<void> decline(Meeting m) async {
    await _meetings.decline(m.id);
    _toast.show(_l10n.toastDeclined);
  }

  Future<void> cancel(Meeting m) async {
    await _meetings.cancel(m.id);
    _toast.show(_l10n.toastMeetingCancelled, onUndo: () => _meetings.restore(m), undoLabel: _l10n.undo);
  }

  /// Opens the request sheet; for an existing meeting it proposes another time.
  Future<void> request(BuildContext context, Person person, {Meeting? existing}) =>
      showMeetingRequestSheet(context, person: person, existing: existing);

  Future<void> saveContact(Person p) async {
    await _ref.read(contactRepositoryProvider).save(p);
    _toast.show(_l10n.toastSavedToPeopleIMet);
  }

  void openChat(BuildContext context, Person p) => context.push(Routes.chat(p.id, branch: _branch(context)));

  void openPerson(BuildContext context, String id) => context.push(Routes.person(id, branch: _branch(context)));

  static String _branch(BuildContext context) {
    final first = GoRouterState.of(context).uri.pathSegments.firstOrNull;
    return first == 'day' ? Routes.day : Routes.meet;
  }

  /// Toast for a rejected meeting write (after the optimistic revert).
  void showFailure(MeetingFailure f, {Person? person}) {
    final first = person?.firstName ?? '';
    final text = switch (f.error.code) {
      ApiErrorCodes.pairHasOpenMeeting => _l10n.toastPairHasOpenMeeting(first),
      ApiErrorCodes.tableUnavailable => _l10n.toastTableUnavailable,
      ApiErrorCodes.slotUnavailable => _l10n.toastSlotUnavailable,
      ApiErrorCodes.chatNotAllowed => _l10n.toastChatNotAllowed,
      _ => f.error.message.isNotEmpty ? f.error.message : _l10n.toastRequestFailed,
    };
    _toast.show(text);
  }
}
