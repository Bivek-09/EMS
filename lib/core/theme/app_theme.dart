import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../design_system.dart';

/// Builds the single [ThemeData] used by the whole application.
///
/// The palette is the only input: switching themes can therefore never alter
/// typography, spacing, dimensions or navigation structure.
abstract final class AppTheme {
  static ThemeData build(AppPalette palette, Brightness brightness) {
    final seeded = ColorScheme.fromSeed(
      seedColor: palette.primary,
      brightness: brightness,
    );

    final scheme = seeded.copyWith(
      primary: palette.primary,
      onPrimary: palette.onPrimary,
      primaryContainer: palette.secondary,
      onPrimaryContainer: palette.primary,
      secondary: palette.primary,
      onSecondary: palette.onPrimary,
      secondaryContainer: palette.secondary,
      onSecondaryContainer: palette.primary,
      tertiary: palette.accent,
      onTertiary: palette.textStrong,
      surface: palette.surface,
      onSurface: palette.textPrimary,
      onSurfaceVariant: palette.textMuted,
      surfaceContainerLowest: palette.background,
      surfaceContainerLow: palette.background,
      surfaceContainer: palette.surface,
      surfaceContainerHigh: palette.surface,
      surfaceContainerHighest: palette.border,
      outline: palette.border,
      outlineVariant: palette.border,
      inversePrimary: palette.primary,
    );

    final textTheme = Typography.material2021(platform: TargetPlatform.android)
        .black
        .apply(
          fontFamily: AppTypography.family,
          bodyColor: palette.textPrimary,
          displayColor: palette.textPrimary,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: brightness == Brightness.dark
          ? Typography.material2021(platform: TargetPlatform.android).white
                .apply(
                  fontFamily: AppTypography.family,
                  bodyColor: palette.textPrimary,
                  displayColor: palette.textPrimary,
                )
          : textTheme,
      fontFamily: AppTypography.family,
      scaffoldBackgroundColor: palette.background,
      canvasColor: palette.surface,
      cardColor: palette.surface,
      dividerColor: palette.border,
      splashFactory: InkRipple.splashFactory,
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        backgroundColor: palette.primary,
        foregroundColor: palette.onPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.headerTitle.copyWith(
          color: palette.onPrimary,
        ),
        iconTheme: IconThemeData(color: palette.onPrimary, size: 24),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.surface,
        modalBackgroundColor: palette.surface,
        elevation: 0,
        showDragHandle: false,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppRadii.sheet),
            topRight: Radius.circular(AppRadii.sheet),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.xl),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.secondary,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: palette.primary, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: palette.primary,
          foregroundColor: palette.onPrimary,
          minimumSize: const Size.fromHeight(44),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          textStyle: const TextStyle(
            fontFamily: AppTypography.family,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: palette.primary,
        textColor: palette.textPrimary,
      ),
      iconTheme: IconThemeData(color: palette.primary, size: 24),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
