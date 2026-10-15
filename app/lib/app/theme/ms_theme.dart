import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'ms_colors.dart';
import 'ms_text.dart';

/// Corner radii from the prototype.
abstract final class MsRadius {
  static const card = 20.0;
  static const boxed = 16.0;
  static const tile = 18.0;
  static const button = 16.0;
  static const chip = 17.0;
  static const sheet = 28.0;
  static const field = 14.0;
  static const iconButton = 13.0;
  static const avatar = 14.0;
  static const small = 12.0;
}

ThemeData msLightTheme() => _build(MsColors.light, Brightness.light);

ThemeData msDarkTheme() => _build(MsColors.dark, Brightness.dark);

ThemeData _build(MsColors c, Brightness brightness) {
  final scheme = ColorScheme(
    brightness: brightness,
    primary: c.accent,
    onPrimary: brightness == Brightness.light ? Colors.white : MsBrand.ink,
    secondary: MsBrand.cyan,
    onSecondary: Colors.white,
    error: c.warn,
    onError: brightness == Brightness.light ? Colors.white : MsBrand.ink,
    surface: c.surf,
    onSurface: c.tx,
    surfaceContainerHighest: c.surf2,
    outline: c.line2,
    outlineVariant: c.line,
  );

  final textTheme = TextTheme(
    displaySmall: MsText.display,
    headlineSmall: MsText.h2,
    titleMedium: MsText.title,
    titleSmall: MsText.bold15,
    bodyMedium: MsText.body,
    bodySmall: MsText.small,
    labelLarge: MsText.button,
    labelMedium: MsText.chip,
    labelSmall: MsText.tab,
  ).apply(bodyColor: c.tx, displayColor: c.tx);

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    fontFamily: MsText.fontFamily,
    textTheme: textTheme,
    scaffoldBackgroundColor: c.app,
    canvasColor: c.app,
    dividerColor: c.line,
    splashFactory: InkSparkle.splashFactory,
    extensions: [c],
    appBarTheme: AppBarTheme(
      backgroundColor: c.app,
      foregroundColor: c.tx,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: MsText.h2.copyWith(color: c.tx),
    ),
    cardTheme: CardThemeData(
      color: c.surf,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MsRadius.card),
        side: BorderSide(color: c.line),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: c.priBg,
        foregroundColor: c.priTx,
        minimumSize: const Size.fromHeight(52),
        textStyle: MsText.button,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(MsRadius.button)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.tx,
        minimumSize: const Size.fromHeight(52),
        textStyle: MsText.button,
        side: BorderSide(color: c.line2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(MsRadius.button)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: c.accent, textStyle: MsText.semi13),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surf,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MsRadius.field),
        borderSide: BorderSide(color: c.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MsRadius.field),
        borderSide: BorderSide(color: c.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MsRadius.field),
        borderSide: const BorderSide(color: MsBrand.cyan, width: 2),
      ),
      hintStyle: MsText.body.copyWith(color: c.dim),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(MsRadius.sheet)),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackColor: WidgetStatePropertyAll(c.line2),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    focusColor: MsBrand.cyan,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
      },
    ),
  );
}
