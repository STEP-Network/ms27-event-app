import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/widgets/widgets.dart';
import '../theme/ms_colors.dart';
import '../theme/ms_text.dart';

/// A partner logo from any image source (asset, file, https) at a fixed height,
/// falling back to the wordmark when it cannot load.
///
/// SVG gets its own path (2026-12-20): the site's partner wall is mostly SVG,
/// and `Image`/`CachedNetworkImageProvider` decode rasters only — ten logos
/// silently fell back to their wordmarks the day the app started pointing at
/// the site's files.
class PartnerLogo extends StatelessWidget {
  const PartnerLogo({super.key, required this.url, required this.height, this.width, required this.fallback, this.alignment = Alignment.centerLeft});

  final String url;
  final double height;
  final double? width;
  final String fallback;
  final Alignment alignment;

  bool get _isSvg => url.split('?').first.toLowerCase().endsWith('.svg');

  @override
  Widget build(BuildContext context) {
    if (_isSvg) {
      final svg = url.startsWith('assets/')
          ? SvgPicture.asset(url, height: height, width: width, alignment: alignment, errorBuilder: (_, _, _) => PartnerWordmark(fallback))
          : SvgPicture.network(url, height: height, width: width, alignment: alignment, errorBuilder: (_, _, _) => PartnerWordmark(fallback));
      return ExcludeSemantics(child: svg);
    }
    return Image(
      image: msImageProvider(url),
      height: height,
      width: width,
      fit: BoxFit.contain,
      alignment: alignment,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => PartnerWordmark(fallback),
    );
  }
}

/// `CONCEPT X`-style text mark: 800 weight, wide tracking.
class PartnerWordmark extends StatelessWidget {
  const PartnerWordmark(this.text, {super.key, this.size = 12});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
    text.toUpperCase(),
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: MsText.style(size: size, weight: 800, letterSpacing: size * .08, color: context.ms.tx),
  );
}
