import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/data/apis.dart';
import '../../../core/logic/time.dart';
import '../../../core/models/models.dart';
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

/// `<select id="loc">` as tappable rows: name + free tables, disabled when full.
class LocationPicker extends StatelessWidget {
  const LocationPicker({super.key, required this.locations, required this.freeTables, required this.selectedId, required this.onSelect});
  final List<MeetingLocation> locations;
  final Map<String, int>? freeTables;
  final String? selectedId;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final l in locations)
          Builder(
            builder: (context) {
              final free = freeTables?[l.id];
              final full = free != null && free <= 0;
              final selected = l.id == selectedId;
              return Semantics(
                button: true,
                selected: selected,
                enabled: !full,
                label: l.name,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: full ? null : () => onSelect(l.id),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: selected ? MsBrand.ink : MsBrand.sheetChip,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              l.name,
                              style: MsText.style(size: 14.5, weight: 600, color: full ? const Color(0xFFB0ACC2) : selected ? Colors.white : MsBrand.sheetText),
                            ),
                          ),
                          if (free != null)
                            Text(
                              full ? l10n.fullLabel : l10n.tablesFree(free),
                              style: MsText.small.copyWith(color: full ? const Color(0xFFB0ACC2) : selected ? const Color(0xCCFFFFFF) : MsBrand.sheetMuted),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
      ],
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
