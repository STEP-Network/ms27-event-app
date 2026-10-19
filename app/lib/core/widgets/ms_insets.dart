import 'package:flutter/widgets.dart';

/// How far the raised Ticket button pokes above the tab bar. The prototype used
/// 24 px (`.tabs .tk{margin-top:-24px}`); the user asked for it to sit closer to
/// the other tabs (2026-10-19), so only the icon lifts, by 8 px, and the label
/// stays aligned with the other labels.
const double kTabBarRaisedOverhang = 8;

/// Bottom padding for every scrollable inside the app shell. The shell extends
/// the body behind the blurred tab bar, so `MediaQuery.padding.bottom` already
/// holds the bar + home indicator; on top of that the raised Ticket button and a
/// breathing gap, so the last row (a Save/Copy pair, a footer note) can always be
/// scrolled clear of the button.
extension MsScrollInsets on BuildContext {
  double get scrollBottomInset => MediaQuery.paddingOf(this).bottom + kTabBarRaisedOverhang + 32;
}
