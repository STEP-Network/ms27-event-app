import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import 'kit_providers.dart';
import 'kit_variant_card.dart';

/// vKit: five share images with editable post texts, EN/Dansk, save + copy.
class KitScreen extends ConsumerWidget {
  const KitScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final plan = ref.watch(kitPlanProvider);
    final aiEnabled = ref.watch(featureFlagProvider('kitAi'));
    final bottom = MediaQuery.paddingOf(context).bottom + 40;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: bottom),
          children: [
            BackHeader(title: l10n.shareOnLinkedIn),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.kitIntro, style: MsText.body.copyWith(color: c.mut)),
                  if (plan != null && !plan.hasPhoto) ...[
                    const SizedBox(height: 14),
                    MsCard(
                      borderColor: const Color(0x80009FE3),
                      onTap: () => context.push(Routes.profile),
                      semanticLabel: l10n.kitAddPhotoFirst,
                      child: Row(
                        children: [
                          MsIcon('plus', color: c.accent),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l10n.kitAddPhotoFirst, style: MsText.bold14.copyWith(color: c.tx)),
                                Text(l10n.kitAddPhotoFirstSub, style: MsText.small.copyWith(color: c.dim)),
                              ],
                            ),
                          ),
                          MsIcon('next', color: c.dim),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  MsSegmented<String>(
                    stretch: true,
                    segments: [MsSegment('en', l10n.kitLangEnglish), MsSegment('da', l10n.kitLangDanish)],
                    value: plan?.lang ?? ref.watch(kitLangSettingProvider),
                    onChanged: (v) => ref.read(kitLangSettingProvider.notifier).set(v),
                  ),
                  if (plan == null)
                    Padding(
                      padding: const EdgeInsets.only(top: 26),
                      child: Text(l10n.kitNoTemplates, style: MsText.body.copyWith(color: c.dim), textAlign: TextAlign.center),
                    )
                  else
                    for (final (i, item) in plan.items.indexed)
                      KitVariantCard(key: ValueKey('${plan.lang}-${item.spec.variantId}'), index: i, item: item, lang: plan.lang, aiEnabled: aiEnabled),
                  Padding(
                    padding: const EdgeInsets.only(top: 26),
                    child: Text(l10n.kitFooterNote, textAlign: TextAlign.center, style: MsText.style(size: 11.5, weight: 400, height: 1.5, color: c.dim)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
