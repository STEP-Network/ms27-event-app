import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/leads/data/lead_request_repository.dart';
import '../l10n/app_localizations.dart';
import '../router.dart';
import '../theme/ms_colors.dart';
import '../theme/ms_text.dart';

/// Whether the "a stand is waiting" bar belongs on [location].
///
/// Everywhere inside the shell except the request list itself — telling her
/// about a request on the screen that lists it is noise — and never over
/// onboarding or the forced-update screen, which are gates she has to finish.
bool leadRequestBarVisibleFor(String location) {
  final seg = Uri.parse(location).path.split('/').where((s) => s.isNotEmpty).toList();
  if (seg.isEmpty) return false;
  if (const {'onboard', 'consent', 'setup', 'update', 'dev'}.contains(seg.first)) return false;
  return seg.last != 'requests';
}

/// "Adform would like your details — Answer" (2026-12-16).
///
/// The push is the fast path and this is the one that always works. A
/// notification can be switched off, can arrive while the phone is in a bag,
/// or can be swiped away on the walk between two stands; the exhibitor is
/// left waiting and never learns why. So the app says it out loud wherever
/// she is, until she has answered.
///
/// It sits inside the shell rather than on one screen because the stand says
/// "approve it on your phone" and she opens the app to whatever tab she left
/// it on — most often the programme, which has nothing to do with leads.
class LeadRequestBar extends ConsumerWidget {
  const LeadRequestBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final rows = ref.watch(leadRequestsProvider).value ?? const [];
    if (rows.isEmpty) return const SizedBox.shrink();
    final label = rows.length == 1 ? l10n.leadRequestBannerOne(rows.first.companyName) : l10n.leadRequestBannerMany(rows.length);

    return Semantics(
      liveRegion: true,
      button: true,
      child: Material(
        color: c.accent,
        child: InkWell(
          key: const ValueKey('leadRequestBar'),
          onTap: () => context.go(Routes.requests),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                const Icon(Icons.badge_outlined, size: 18, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(child: Text(label, style: MsText.small.copyWith(color: Colors.white, fontWeight: FontWeight.w700))),
                const SizedBox(width: 8),
                Text(l10n.leadRequestBannerAction, style: MsText.small.copyWith(color: Colors.white, decoration: TextDecoration.underline)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
