import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/clock/clock_providers.dart';

/// Opens the privacy policy published in `event_config.privacyPolicyUrl`
/// (2026-11-24), falling back to the compiled address when the document has
/// not synced yet — which is exactly the case on the setup screen a few
/// seconds after a fresh install.
///
/// `EventConfig` has already rejected anything that is not an absolute http(s)
/// URL with a host, so a mistyped or hostile content document cannot hand the
/// launcher another scheme. Returns false when the platform refused to open
/// it, so a caller can show something.
Future<bool> openPrivacyPolicy(WidgetRef ref) => openPolicyUrl(ref.read(eventConfigProvider).privacyPolicyUrl);

/// The same, for a widget that already holds the URL.
Future<bool> openPolicyUrl(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return false;
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on Object {
    return false;
  }
}
