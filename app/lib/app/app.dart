import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/widgets/ms_overlays.dart';
import 'l10n/app_localizations.dart';
import 'router.dart';
import 'theme/ms_theme.dart';
import 'theme/theme_mode_provider.dart';

class Ms27App extends ConsumerWidget {
  const Ms27App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final mode = ref.watch(themeModeSettingProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: msLightTheme(),
      darkTheme: msDarkTheme(),
      themeMode: mode,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (context, child) => MsOverlayHost(child: child ?? const SizedBox.shrink()),
    );
  }
}
