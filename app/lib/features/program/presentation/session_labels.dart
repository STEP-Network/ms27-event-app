import '../../../app/l10n/app_localizations.dart';
import '../../../core/logic/day_items.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/ms_tag.dart';

/// Localised labels derived from a session (prototype `kindTag` / `placeOf`).
extension SessionLabels on Session {
  MsTagKind get tagKind => switch (kind) {
    SessionKind.main => MsTagKind.main,
    SessionKind.breakout => MsTagKind.breakout,
    SessionKind.masterclass => MsTagKind.masterclass,
    SessionKind.info => MsTagKind.info,
  };

  /// "Main Stage" / track name / "Masterclass, Viper" / "Break".
  String kindLabel(AppLocalizations l10n, EventLists lists) => switch (kind) {
    SessionKind.main => l10n.mainStage,
    SessionKind.breakout => lists.trackName(track),
    SessionKind.masterclass => l10n.masterclassRoom(room ?? ''),
    SessionKind.info => l10n.breakTag,
  };

  /// Short chip label on the session hero.
  String heroChipLabel(AppLocalizations l10n, EventLists lists) => switch (kind) {
    SessionKind.main => l10n.mainStage,
    SessionKind.breakout => lists.trackName(track),
    SessionKind.masterclass => l10n.masterclass,
    SessionKind.info => l10n.breakTag,
  };

  /// "Viper, 1st floor" / "Main Stage, Hall A" / "<track> stage" / who.
  String placeLabel(AppLocalizations l10n, EventLists lists) => switch (kind) {
    SessionKind.masterclass => l10n.placeMasterclass(room ?? ''),
    SessionKind.main => l10n.placeMainStage,
    SessionKind.breakout => l10n.placeTrackStage(lists.trackName(track)),
    SessionKind.info => who,
  };
}

extension DayItemLabels on DayItem {
  MsTagKind get tagKind => switch (kind) {
    DayItemKind.main => MsTagKind.main,
    DayItemKind.breakout => MsTagKind.breakout,
    DayItemKind.masterclass => MsTagKind.masterclass,
    DayItemKind.meeting => MsTagKind.meeting,
    DayItemKind.info => MsTagKind.info,
  };

  /// Subtitle in the My day timeline (prototype `dayItems().sub`).
  String subtitleLabel(AppLocalizations l10n, EventLists lists, Session? session, Meeting? meeting) {
    if (kind == DayItemKind.meeting) return l10n.meetingWith(meeting?.shortLocation ?? '');
    if (session == null) return subtitle;
    return switch (session.kind) {
      SessionKind.info => session.who,
      _ => session.kindLabel(l10n, lists),
    };
  }
}
