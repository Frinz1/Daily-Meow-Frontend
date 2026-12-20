import 'package:flutter/material.dart';

/// WCAG 2.1 AA/AAA verified tokens matching DESIGN.md (Dark-only MVP).
abstract final class DailyMeowColors {
  static const bg = Color(0xFF080D2B);
  static const surface = Color(0xFF141C48);
  static const elevated = Color(0xFF202957);
  static const navBg = Color(0xFF10173D);
  static const track = Color(0xFF0C1233);
  static const scrim = Color(0xB8040716);

  static const borderSubtle = Color(0x1AF7F3FF);
  static const borderStrong = Color(0x33F7F3FF);
  static const borderGold = Color(0x47F2C56B);
  static const specularTop = Color(0x1AFFFFFF);

  static const text = Color(0xFFF7F3FF);
  static const muted = Color(0xFFA7A8C4);
  static const white = Color(0xFFFFFFFF);

  static const primary = Color(0xFF8B42D6);
  static const primaryTextOnDark = Color(0xFFB784F5);
  static const secondary = Color(0xFF4269D8);
  static const secondaryTextOnDark = Color(0xFF7EA2F8);

  static const gold = Color(0xFFF2C56B);
  static const goldDeep = Color(0xFFD49C38);
  static const onGold = Color(0xFF080D2B);

  static const success = Color(0xFF46C98A);
  static const onSuccess = Color(0xFF080D2B);

  static const danger = Color(0xFFEF5A72);
  static const warning = Color(0xFFF5A642);
  static const info = Color(0xFF66B2FF);

  static const rarityCommon = Color(0xFFA7A8C4);
  static const rarityUncommon = Color(0xFF46C98A);
  static const rarityRare = Color(0xFF7EA2F8);
  static const rarityEpic = Color(0xFFC694FF);
}

abstract final class DailyMeowRadii {
  static const sheet = 24.0;
  static const card = 16.0;
  static const control = 12.0;
  static const tag = 8.0;
  static const pill = 999.0;
}

abstract final class DailyMeowTheme {
  static ThemeData dark() {
    const scheme = ColorScheme.dark(
      brightness: Brightness.dark,
      primary: DailyMeowColors.primary,
      onPrimary: DailyMeowColors.white,
      secondary: DailyMeowColors.secondary,
      onSecondary: DailyMeowColors.white,
      surface: DailyMeowColors.surface,
      onSurface: DailyMeowColors.text,
      error: DailyMeowColors.danger,
      onError: DailyMeowColors.bg,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: DailyMeowColors.bg,
      canvasColor: DailyMeowColors.bg,
      appBarTheme: const AppBarTheme(
        backgroundColor: DailyMeowColors.bg,
        foregroundColor: DailyMeowColors.text,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: DailyMeowColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DailyMeowRadii.card),
          side: const BorderSide(color: DailyMeowColors.borderSubtle),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DailyMeowColors.track,
        hintStyle: const TextStyle(color: DailyMeowColors.muted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DailyMeowRadii.control),
          borderSide: const BorderSide(color: DailyMeowColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DailyMeowRadii.control),
          borderSide: const BorderSide(color: DailyMeowColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DailyMeowRadii.control),
          borderSide: const BorderSide(
            color: DailyMeowColors.primaryTextOnDark,
            width: 1.5,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DailyMeowColors.primary,
          foregroundColor: DailyMeowColors.white,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DailyMeowRadii.control),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: DailyMeowColors.elevated,
        contentTextStyle: const TextStyle(color: DailyMeowColors.text),
        actionTextColor: DailyMeowColors.primaryTextOnDark,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DailyMeowRadii.control),
          side: const BorderSide(color: DailyMeowColors.borderStrong),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 28,
          height: 1.20,
          fontWeight: FontWeight.w600,
          color: DailyMeowColors.text,
        ),
        titleLarge: TextStyle(
          fontSize: 22,
          height: 1.25,
          fontWeight: FontWeight.w600,
          color: DailyMeowColors.text,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          height: 1.35,
          fontWeight: FontWeight.w700,
          color: DailyMeowColors.text,
        ),
        bodyMedium: TextStyle(
          fontSize: 15,
          height: 1.50,
          color: DailyMeowColors.text,
        ),
        bodySmall: TextStyle(
          fontSize: 13,
          height: 1.35,
          fontWeight: FontWeight.w500,
          color: DailyMeowColors.muted,
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          height: 1.25,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: DailyMeowColors.muted,
        ),
      ),
    );
  }
}
