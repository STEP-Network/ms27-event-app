import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/widgets/widgets.dart';
import '../../more/presentation/settings_account.dart';
import '../data/cached_content_repository.dart';
import '../domain/feature_flags.dart';
import '../domain/semver.dart';

part 'forced_update_screen.g.dart';

/// True when `feature_flags.minAppVersion[platform]` is newer than the
/// installed version. Unknown / unparseable values never block the app.
@Riverpod(keepAlive: true)
bool forcedUpdateRequired(Ref ref) {
  final info = ref.watch(packageInfoProvider).value;
  if (info == null) return false;
  final platform = kIsWeb
      ? 'web'
      : Platform.isIOS
          ? 'ios'
          : 'android';
  final minimum = minAppVersionOf(ref.watch(featureFlagsDocProvider).value, platform: platform);
  return needsForcedUpdate(current: info.version, minimum: minimum);
}

/// Full-screen gate: this build is older than the published minimum. The
/// store link comes from the same document (`storeUrl.{ios,android}`).
class ForcedUpdateScreen extends ConsumerWidget {
  const ForcedUpdateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final doc = ref.watch(featureFlagsDocProvider).value;
    final platform = kIsWeb
        ? 'web'
        : Platform.isIOS
            ? 'ios'
            : 'android';
    final store = (doc?['storeUrl'] as Map?)?[platform] as String?;
    final storeUri = store == null ? null : Uri.tryParse(store);
    final canOpen = storeUri != null && storeUri.scheme == 'https';
    return Scaffold(
      body: GradientHero(
        padding: const EdgeInsets.fromLTRB(28, 0, 28, 40),
        blobs: const [VecPlacement(size: 620, right: -260, top: -120, opacity: .7)],
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Expanded(child: Center(child: MsLogo(width: 220))),
              Text(l10n.forcedUpdateTitle, style: MsText.style(size: 24, weight: 800, color: Colors.white)),
              const SizedBox(height: 8),
              Text(l10n.forcedUpdateBody, style: MsText.body.copyWith(color: const Color(0xD9FFFFFF))),
              const SizedBox(height: 20),
              MsButton(
                label: l10n.forcedUpdateCta,
                onHero: true,
                onPressed: canOpen ? () => launchUrl(storeUri, mode: LaunchMode.externalApplication) : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
