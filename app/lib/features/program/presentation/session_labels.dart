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

  /// The stage name the organiser published is preferred everywhere below.
  /// The ARB strings are the last resort, for a programme that carries no
  /// stage record (the bundled fixtures, an older API): they are compiled into
  /// the binary and bolt on event details nobody can change without shipping a
  /// release — "Main Stage, Hall A", "{room}, 1st floor".
  bool get _hasStage => stageName.trim().isNotEmpty;

  /// "Main Stage" / track name / "Masterclass, Viper" / "Break".
  String kindLabel(AppLocalizations l10n, EventLists lists) => switch (kind) {
    SessionKind.main => _hasStage ? stageName : l10n.mainStage,
    SessionKind.breakout => _hasStage ? stageName : lists.trackName(track),
    SessionKind.masterclass => l10n.masterclassRoom(room ?? ''),
    SessionKind.info => l10n.breakTag,
  };

  /// Short chip label on the session hero.
  String heroChipLabel(AppLocalizations l10n, EventLists lists) => switch (kind) {
    SessionKind.main => _hasStage ? stageName : l10n.mainStage,
    SessionKind.breakout => _hasStage ? stageName : lists.trackName(track),
    SessionKind.masterclass => _hasStage ? stageName : l10n.masterclass,
    SessionKind.info => l10n.breakTag,
  };

  /// Where it happens: the published stage (or, for a masterclass, its room —
  /// content as well), else "Viper, 1st floor" / "Main Stage, Hall A" /
  /// "<track> stage" / who.
  String placeLabel(AppLocalizations l10n, EventLists lists) {
    // A break's place stays its `who` line ("Hosts"), never the stage record.
    if (_hasStage && kind != SessionKind.info) return kind == SessionKind.masterclass && (room ?? '').isNotEmpty ? room! : stageName;
    return switch (kind) {
      SessionKind.masterclass => l10n.placeMasterclass(room ?? ''),
      SessionKind.main => l10n.placeMainStage,
      SessionKind.breakout => l10n.placeTrackStage(lists.trackName(track)),
      SessionKind.info => who,
    };
  }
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
    if (kind == DayItemKind.meeting) { final where = meeting?.shortLocation ?? ''; return where.isEmpty ? l10n.meetingLabel : l10n.meetingWith(where); }
    if (session == null) return subtitle;
    return switch (session.kind) {
      SessionKind.info => session.who,
      _ => session.kindLabel(l10n, lists),
    };
  }
}
