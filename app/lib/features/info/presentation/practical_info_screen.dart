import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';

/// vInfo: gradient hero (date, venue, doors), Venue map button and sections of
/// icon rows from `content/practical_info`; read from the Drift cache, so it
/// works offline. Rows with an action open a URL / phone / mail / the map.
class PracticalInfoScreen extends ConsumerWidget {
  const PracticalInfoScreen({super.key});

  /// `/more/info` → `/more`, `/ticket/info` → `/ticket`: the map lives beside us.
  static String branchOf(BuildContext context) {
    final seg = GoRouterState.of(context).uri.pathSegments;
    return seg.isEmpty ? Routes.more : '/${seg.first}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final lang = ref.watch(uiLanguageCodeProvider);
    final info = ref.watch(practicalInfoProvider).value ?? const PracticalInfo();
    final bottom = context.scrollBottomInset;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: bottom),
          children: [
            BackHeader(title: l10n.practicalInfo),
            const OfflineChip(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (info.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(l10n.infoEmpty, textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
                    )
                  else ...[
                    GradientHero(
                      radius: 20,
                      padding: const EdgeInsets.all(16),
                      blobs: const [VecPlacement(size: 280, right: -100, top: -110)],
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(info.heroDate.pick(lang), style: MsText.style(size: 13, weight: 400, color: const Color(0xE6FFFFFF))),
                          const SizedBox(height: 4),
                          Text(info.heroVenue.pick(lang), style: MsText.style(size: 19, weight: 800, height: 1.2, color: Colors.white)),
                          const SizedBox(height: 6),
                          Text(info.heroDoors.pick(lang), style: MsText.style(size: 13.5, weight: 400, color: Colors.white)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    MsButton(label: l10n.venueMap, icon: const MsIcon('map'), onPressed: () => context.push(Routes.map(branch: branchOf(context)))),
                    for (final section in info.sections) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 26, 0, 6),
                        child: Text(section.title.pick(lang), style: MsText.h2.copyWith(color: c.tx)),
                      ),
                      for (final row in section.rows) InfoRowTile(row: row, lang: lang),
                    ],
                    if (!info.note.isBlank)
                      Padding(
                        padding: const EdgeInsets.only(top: 26),
                        child: Text(info.note.pick(lang), textAlign: TextAlign.center, style: MsText.style(size: 11.5, weight: 400, height: 1.5, color: c.dim)),
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// `.row`: 40 px icon tile, bold title, 13.5 px body. Tappable when it has an action.
class InfoRowTile extends StatelessWidget {
  const InfoRowTile({super.key, required this.row, required this.lang});

  final InfoRow row;
  final String lang;

  Future<void> _open(BuildContext context) async {
    final a = row.action!;
    switch (a.type) {
      case 'map':
        unawaited(context.push(Routes.map(branch: PracticalInfoScreen.branchOf(context), loc: a.value)));
      case 'tel':
        await _launch('tel:${a.value.replaceAll(' ', '')}');
      case 'mail':
        await _launch(a.value.startsWith('mailto:') ? a.value : 'mailto:${a.value}');
      default:
        await _launch(a.value);
    }
  }

  static Future<void> _launch(String url) async {
    if (!isSafeExternalUrl(url)) return;
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final body = Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MsAvatar(size: 40, color: c.surf2, child: MsIcon(row.icon, color: c.tx)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(row.title.pick(lang), style: MsText.bold15.copyWith(color: c.tx)),
                const SizedBox(height: 2),
                Text(row.body.pick(lang), style: MsText.style(size: 13.5, weight: 400, height: 1.45, color: c.mut)),
              ],
            ),
          ),
          if (row.action != null) Padding(padding: const EdgeInsets.only(left: 8, top: 10), child: MsIcon('next', size: 16, color: c.dim)),
        ],
      ),
    );
    if (row.action == null) return body;
    return Semantics(
      button: true,
      child: InkWell(borderRadius: BorderRadius.circular(12), onTap: () => _open(context), child: body),
    );
  }
}
