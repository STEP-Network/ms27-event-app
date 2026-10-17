import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/data/api_exception.dart';
import '../core/network/session_expiry.dart';
import '../core/outbox/outbox_worker.dart';
import '../core/widgets/ms_overlays.dart';
import '../features/ratings/presentation/rating_prompts.dart';
import 'l10n/app_localizations.dart';
import 'l10n/locale_setting.dart';
import 'router.dart';
import 'theme/ms_theme.dart';
import 'theme/theme_mode_provider.dart';

class Ms27App extends ConsumerWidget {
  const Ms27App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final mode = ref.watch(themeModeSettingProvider);
    final locale = ref.watch(localeSettingProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: msLightTheme(),
      darkTheme: msDarkTheme(),
      themeMode: mode,
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (context, child) => _AppListeners(child: RatingFailureListener(child: MsOverlayHost(child: child ?? const SizedBox.shrink()))),
    );
  }
}

/// App-wide reactions that need localisation: the session-expired toast and
/// terminal outbox failures for profile / preference writes.
class _AppListeners extends ConsumerWidget {
  const _AppListeners({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final toast = ref.read(toastControllerProvider.notifier);
    ref.listen(sessionExpiryProvider, (_, code) {
      if (code == null) return;
      toast.show(code == ApiErrorCodes.invalidSession ? l10n.toastSignedInElsewhere : l10n.toastSessionEnded);
      ref.read(sessionExpiryProvider.notifier).clear();
    });
    ref.listen(outboxFailuresProvider, (_, next) {
      final f = next.value;
      if (f == null) return;
      final tag = f.row.tag ?? '';
      if (tag.startsWith('profile') || tag.startsWith('prefs') || tag.startsWith('nps') || tag.startsWith('lead')) toast.show(l10n.toastSaveFailed);
      if (tag.startsWith('checkin')) toast.show(l10n.checkinQueuedFailed);
    });
    return child;
  }
}
