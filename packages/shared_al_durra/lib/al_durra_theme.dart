import 'package:flutter/material.dart';

/// Al Durra Electronics brand colors, extracted from the live storefront.
///
/// All colors use 8-digit ARGB literals so they are fully opaque.
class AlDurraColors {
  const AlDurraColors._();

  // ---------------------------------------------------------------------------
  // Light theme
  // ---------------------------------------------------------------------------
  static const Color lightBackground = Color(0xFFFAFAF9);
  static const Color lightForeground = Color(0xFF0C0A09);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightMuted = Color(0xFFF5F5F4);
  static const Color lightPrimaryAccent = Color(0xFFA16207);
  static const Color lightAccentInk = Color(0xFF7C4A03);
  static const Color lightAccentSoft = Color(0xFFF6EEE1);
  static const Color lightAccentLine = Color(0xFFE7D3AE);
  static const Color lightCream1 = Color(0xFFF1E3C8);
  static const Color lightCream2 = Color(0xFFE3CEA6);
  static const Color lightCream3 = Color(0xFFF9F2E5);
  static const Color lightDestructive = Color(0xFFE40014);
  static const Color lightSuccess = Color(0xFF15803D);

  // ---------------------------------------------------------------------------
  // Dark theme
  // ---------------------------------------------------------------------------
  static const Color darkBackground = Color(0xFF0C0A09);
  static const Color darkForeground = Color(0xFFFAFAF9);
  static const Color darkCard = Color(0xFF1C1917);
  static const Color darkMuted = Color(0xFF292524);
  static const Color darkPrimaryAccent = Color(0xFFD9A441);
  static const Color darkAccentInk = Color(0xFFE0B25C);
  static const Color darkAccentSoft = Color(0xFF241C0F);
  static const Color darkAccentLine = Color(0xFF4A3A1E);
  static const Color darkCream1 = Color(0xFF2A2114);
  static const Color darkCream2 = Color(0xFF3A2D1A);
  static const Color darkCream3 = Color(0xFF1F1912);
  static const Color darkDestructive = Color(0xFFF87171);
  static const Color darkSuccess = Color(0xFF4ADE80);

  // ---------------------------------------------------------------------------
  // Brand constants shared by both modes
  // ---------------------------------------------------------------------------
  static const Color brandGold = Color(0xFFA16207);
  static const Color brandGoldDark = Color(0xFFD9A441);
  static const Color whatsappGreen = Color(0xFF25D366);
}

/// Typography scale. Font families are declared here so a later font bundle
/// only needs to be added to the pubspec.
class AlDurraTypography {
  const AlDurraTypography._();

  static const String alexandria = 'Alexandria';
  static const String ibmPlexSans = 'IBM Plex Sans';
  static const String ibmPlexSansArabic = 'IBM Plex Sans Arabic';

  static TextTheme textTheme(Color foreground) {
    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: alexandria,
        fontSize: 34,
        fontWeight: FontWeight.w800,
        color: foreground,
        height: 1.2,
      ),
      displayMedium: TextStyle(
        fontFamily: alexandria,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: foreground,
        height: 1.25,
      ),
      displaySmall: TextStyle(
        fontFamily: alexandria,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: foreground,
        height: 1.3,
      ),
      headlineMedium: TextStyle(
        fontFamily: alexandria,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: foreground,
        height: 1.3,
      ),
      titleLarge: TextStyle(
        fontFamily: alexandria,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: foreground,
        height: 1.3,
      ),
      titleMedium: TextStyle(
        fontFamily: alexandria,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: foreground,
        height: 1.35,
      ),
      titleSmall: TextStyle(
        fontFamily: alexandria,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: foreground,
        height: 1.35,
      ),
      bodyLarge: TextStyle(
        fontFamily: ibmPlexSans,
        fontSize: 16,
        color: foreground,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontFamily: ibmPlexSans,
        fontSize: 14,
        color: foreground,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontFamily: ibmPlexSans,
        fontSize: 12,
        color: foreground,
        height: 1.4,
      ),
      labelLarge: TextStyle(
        fontFamily: alexandria,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: foreground,
      ),
      labelMedium: TextStyle(
        fontFamily: alexandria,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: foreground,
      ),
    );
  }
}

/// The single source of truth for the Al Durra Material themes.
class AlDurraThemes {
  const AlDurraThemes._();

  static ThemeData get lightTheme => _build(
        brightness: Brightness.light,
        background: AlDurraColors.lightBackground,
        foreground: AlDurraColors.lightForeground,
        card: AlDurraColors.lightCard,
        muted: AlDurraColors.lightMuted,
        primary: AlDurraColors.lightPrimaryAccent,
        onPrimary: Colors.white,
        accentSoft: AlDurraColors.lightAccentSoft,
        accentLine: AlDurraColors.lightAccentLine,
        destructive: AlDurraColors.lightDestructive,
      );

  static ThemeData get darkTheme => _build(
        brightness: Brightness.dark,
        background: AlDurraColors.darkBackground,
        foreground: AlDurraColors.darkForeground,
        card: AlDurraColors.darkCard,
        muted: AlDurraColors.darkMuted,
        primary: AlDurraColors.darkPrimaryAccent,
        onPrimary: AlDurraColors.darkBackground,
        accentSoft: AlDurraColors.darkAccentSoft,
        accentLine: AlDurraColors.darkAccentLine,
        destructive: AlDurraColors.darkDestructive,
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color foreground,
    required Color card,
    required Color muted,
    required Color primary,
    required Color onPrimary,
    required Color accentSoft,
    required Color accentLine,
    required Color destructive,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: brightness,
    ).copyWith(
      primary: primary,
      onPrimary: onPrimary,
      secondary: primary,
      onSecondary: onPrimary,
      surface: card,
      onSurface: foreground,
      surfaceContainerHighest: muted,
      primaryContainer: accentSoft,
      onPrimaryContainer: foreground,
      outline: accentLine,
      outlineVariant: accentLine,
      error: destructive,
      onError: Colors.white,
    );

    final textTheme = AlDurraTypography.textTheme(foreground);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      cardColor: card,
      dividerColor: accentLine,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: foreground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        iconTheme: IconThemeData(color: foreground),
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: accentLine,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: accentSoft,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: TextStyle(
          color: foreground.withValues(alpha: 0.5),
          fontFamily: AlDurraTypography.ibmPlexSans,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: accentLine, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: destructive, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: destructive, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          disabledBackgroundColor: muted,
          disabledForegroundColor: foreground.withValues(alpha: 0.4),
          elevation: 0,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          minimumSize: const Size(0, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          minimumSize: const Size(0, 52),
          side: BorderSide(color: primary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: accentSoft,
        selectedColor: primary,
        side: BorderSide(color: accentLine),
        labelStyle: textTheme.labelMedium,
        secondaryLabelStyle: TextStyle(color: onPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: card,
        selectedItemColor: primary,
        unselectedItemColor: foreground.withValues(alpha: 0.6),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showUnselectedLabels: true,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: card,
        indicatorColor: accentSoft,
        elevation: 0,
        labelTextStyle: WidgetStatePropertyAll<TextStyle>(
          textTheme.labelMedium!,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: card,
        contentTextStyle: textTheme.bodyMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        actionTextColor: primary,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: primary,
        textColor: foreground,
      ),
      iconTheme: IconThemeData(color: foreground),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: primary),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color>(
          (states) => states.contains(WidgetState.selected) ? onPrimary : muted,
        ),
        trackColor: WidgetStateProperty.resolveWith<Color>(
          (states) =>
              states.contains(WidgetState.selected) ? primary : accentLine,
        ),
      ),
    );
  }
}
