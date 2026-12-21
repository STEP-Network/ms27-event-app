import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import 'partners_screen.dart' show PartnerAvatar;

/// Partner detail: logo, blurb, website link and stand → venue map.
Future<void> showPartnerSheet(BuildContext context, Partner partner, {required String lang}) {
  final l10n = AppLocalizations.of(context);
  return showMsSheet<void>(
    context,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MsSheetHeader(title: partner.name, subtitle: partner.standNumber == null ? null : l10n.partnerStand(partner.standNumber!), closeLabel: l10n.close),
        const SizedBox(height: 10),
        Row(
          children: [
            Theme(data: Theme.of(ctx), child: PartnerAvatar(partner: partner, size: 64)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                partner.blurb.isBlank ? partner.name : partner.blurb.pick(lang),
                style: MsText.body.copyWith(color: MsBrand.sheetText),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        if (partner.url != null && isSafeExternalUrl(partner.url!))
          MsButton(
            label: l10n.partnerVisitWebsite,
            onPressed: () => unawaited(launchUrl(Uri.parse(partner.url!), mode: LaunchMode.externalApplication)),
          ),
        // The stand number still matters on the floor, map or not.
        if (partner.standNumber != null) ...[
          const SizedBox(height: 10),
          Text(l10n.partnerStand(partner.standNumber!), textAlign: TextAlign.center, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
        ],
      ],
    ),
  );
}
