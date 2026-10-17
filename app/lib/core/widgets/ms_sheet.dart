import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';
import '../../app/theme/ms_theme.dart';
import 'ms_icon.dart';

/// `.sheet`: bottom sheet with 28 px top radius, max 90 % height and the light palette
/// regardless of the app theme. Pushed on the root navigator so it covers the
/// tab bar (and its raised Ticket button) like the prototype's sheet does. The
/// builder's widget may wrap itself in [PopScope].
Future<T?> showMsSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool isDismissible = true,
}) {
  final height = MediaQuery.sizeOf(context).height;
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    useSafeArea: true,
    isDismissible: isDismissible,
    barrierColor: const Color(0x99050314),
    backgroundColor: Colors.white,
    constraints: BoxConstraints(maxHeight: height * .9),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(MsRadius.sheet)),
    ),
    builder: (ctx) => Theme(
      data: msLightTheme(),
      child: Builder(
        builder: (ctx) => DefaultTextStyle(
          style: MsText.body.copyWith(color: MsBrand.sheetText),
          child: Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 26),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _Grab(),
                  builder(ctx),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _Grab extends StatelessWidget {
  const _Grab();

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      width: 40,
      height: 5,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: MsBrand.sheetGrab,
        borderRadius: BorderRadius.circular(3),
      ),
    ),
  );
}

/// `sheetHead`: title, optional subtitle and a close button.
class MsSheetHeader extends StatelessWidget {
  const MsSheetHeader({super.key, required this.title, this.subtitle, required this.closeLabel});

  final String title;
  final String? subtitle;
  final String closeLabel;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: MsText.style(size: 18, weight: 700, color: MsBrand.sheetText)),
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text(subtitle!, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
              ),
          ],
        ),
      ),
      IconButton(
        tooltip: closeLabel,
        onPressed: () => Navigator.of(context).maybePop(),
        icon: const MsIcon('x', color: MsBrand.sheetMuted),
      ),
    ],
  );
}
