import 'package:flutter/material.dart';

import '../../core/widgets/widgets.dart';
import '../theme/ms_colors.dart';
import '../theme/ms_text.dart';

/// A partner logo from any image source (asset, file, https) at a fixed height,
/// falling back to the wordmark when it cannot load.
class PartnerLogo extends StatelessWidget {
  const PartnerLogo({super.key, required this.url, required this.height, this.width, required this.fallback, this.alignment = Alignment.centerLeft});

  final String url;
  final double height;
  final double? width;
  final String fallback;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) => Image(
    image: msImageProvider(url),
    height: height,
    width: width,
    fit: BoxFit.contain,
    alignment: alignment,
    excludeFromSemantics: true,
    errorBuilder: (_, _, _) => PartnerWordmark(fallback),
  );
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
