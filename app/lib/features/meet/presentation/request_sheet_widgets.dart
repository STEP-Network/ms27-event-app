import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/data/apis.dart';
import '../../../core/logic/time.dart';
import '../../../core/widgets/widgets.dart';

/// `.lbl`: small bold label above a sheet control.
class SheetLabel extends StatelessWidget {
  const SheetLabel(this.text, {super.key, this.hint});
  final String text;
  final String? hint;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 18, bottom: 8),
    child: Text.rich(
      TextSpan(
        text: text,
        style: MsText.style(size: 13, weight: 700, color: MsBrand.sheetText),
        children: [if (hint != null) TextSpan(text: ' $hint', style: MsText.style(size: 13, weight: 400, color: MsBrand.sheetMuted))],
      ),
    ),
  );
}

/// One suggested slot: struck through and disabled when either side is busy,
/// with a spoken label saying who.
class SlotChip extends StatelessWidget {
  const SlotChip({super.key, required this.slot, required this.selected, required this.suffix, required this.onTap});
  final SlotAvailability slot;
  final bool selected;
  final String? suffix;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final time = hhmm(slot.startMin);
    final spoken = slot.busyForMe
        ? l10n.slotYouBusy(time)
        : slot.busyForThem
            ? l10n.slotThemBusy(time)
            : l10n.slotBothFree(time);
    return Semantics(
      label: spoken,
      button: true,
      enabled: slot.free,
      selected: selected,
      excludeSemantics: true,
      child: MsChip(label: suffix == null ? time : '$time $suffix', selected: selected, enabled: slot.free, onSheet: true, onTap: onTap),
    );
  }
}

/// `.warn`: pink-tinted note under the time picker.
class SheetWarning extends StatelessWidget {
  const SheetWarning(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 8),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(color: const Color(0x4DF8C9DF), borderRadius: BorderRadius.circular(10)),
    child: Semantics(liveRegion: true, child: Text(text, style: MsText.small.copyWith(color: MsBrand.sheetText))),
  );
}
