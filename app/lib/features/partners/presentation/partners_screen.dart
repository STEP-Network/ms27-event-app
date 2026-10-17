import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/shell/partner_logo.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import 'partner_sheet.dart';

/// vPartners: tiers from `GET /partners` as logo grids or rows; a tap opens the
/// partner's blurb, website and stand (→ map). `?id=` opens one straight away.
class PartnersScreen extends ConsumerStatefulWidget {
  const PartnersScreen({super.key, this.openId});

  final String? openId;

  @override
  ConsumerState<PartnersScreen> createState() => _PartnersScreenState();
}

class _PartnersScreenState extends ConsumerState<PartnersScreen> {
  bool _opened = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final lang = ref.watch(uiLanguageCodeProvider);
    final catalog = ref.watch(partnerCatalogProvider).value ?? const PartnerCatalog();
    final bottom = MediaQuery.paddingOf(context).bottom + 40;

    final target = widget.openId == null ? null : catalog.byId(widget.openId!);
    if (target != null && !_opened) {
      _opened = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) showPartnerSheet(context, target, lang: lang);
      });
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: bottom),
          children: [
            BackHeader(title: l10n.partners),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (catalog.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(l10n.partnersEmpty, textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
                    ),
                  for (final (i, tier) in catalog.tiers.indexed) ...[
                    Padding(
                      padding: EdgeInsets.fromLTRB(0, i == 0 ? 4 : 22, 0, 10),
                      child: Text(tier.label.pick(lang), style: MsText.small.copyWith(fontWeight: FontWeight.w700, color: c.tx)),
                    ),
                    if (tier.layout == 'list') _TierList(tier: tier, lang: lang) else _TierGrid(tier: tier, lang: lang),
                    if (!tier.placeholderTitle.isBlank)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: DottedPlaceholder(title: tier.placeholderTitle.pick(lang), sub: tier.placeholderSub.pick(lang)),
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

class _TierGrid extends StatelessWidget {
  const _TierGrid({required this.tier, required this.lang});
  final PartnerTier tier;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, mainAxisExtent: 84),
      itemCount: tier.partners.length,
      itemBuilder: (context, i) {
        final p = tier.partners[i];
        final logo = p.logoFor(dark: c.isDark);
        return MsCard(
          padding: const EdgeInsets.all(12),
          semanticLabel: p.name,
          onTap: () => showPartnerSheet(context, p, lang: lang),
          child: Center(
            child: logo == null
                ? PartnerWordmark(p.name, size: 13)
                : PartnerLogo(url: logo, height: (p.logoHeight ?? 40).clamp(16, 58).toDouble(), width: p.logoWidth, fallback: p.name, alignment: Alignment.center),
          ),
        );
      },
    );
  }
}

class _TierList extends StatelessWidget {
  const _TierList({required this.tier, required this.lang});
  final PartnerTier tier;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Column(
      children: [
        for (final (i, p) in tier.partners.indexed)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : 10),
            child: MsCard(
              semanticLabel: p.name,
              onTap: () => showPartnerSheet(context, p, lang: lang),
              child: Row(
                children: [
                  PartnerAvatar(partner: p),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name, style: MsText.bold15.copyWith(color: c.tx)),
                        if (!p.blurb.isBlank) Text(p.blurb.pick(lang), maxLines: 2, overflow: TextOverflow.ellipsis, style: MsText.small.copyWith(color: c.dim)),
                      ],
                    ),
                  ),
                  MsIcon('next', color: c.dim),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// 56 px logo tile or the first two letters of the name (prototype "Ad").
class PartnerAvatar extends StatelessWidget {
  const PartnerAvatar({super.key, required this.partner, this.size = 56});
  final Partner partner;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final logo = partner.logoFor(dark: c.isDark);
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: c.surf2, borderRadius: BorderRadius.circular(size * 14 / 44)),
      alignment: Alignment.center,
      child: logo == null
          ? Text(partner.name.length < 2 ? partner.name : partner.name.substring(0, 2), style: MsText.style(size: 14, weight: 700, color: c.tx))
          : PartnerLogo(url: logo, height: size - 16, fallback: partner.name, alignment: Alignment.center),
    );
  }
}

/// Dashed "more to come" card (prototype's "More main sponsors" row).
class DottedPlaceholder extends StatelessWidget {
  const DottedPlaceholder({super.key, required this.title, required this.sub});
  final String title;
  final String sub;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return CustomPaint(
      painter: _DashedBorderPainter(color: c.line2, radius: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            MsAvatar(size: 56, color: c.surf, child: Text('+', style: MsText.style(size: 20, weight: 600, color: c.dim))),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: MsText.bold15.copyWith(color: c.mut)),
                  Text(sub, style: MsText.small.copyWith(color: c.dim)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({required this.color, required this.radius});
  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final path = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)));
    for (final m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, d + 5), paint);
        d += 9;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter old) => old.color != color || old.radius != radius;
}
