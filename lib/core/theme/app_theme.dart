import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_tokens.dart';

abstract final class AppFonts {
  static const persian = 'B Nazanin';
  static const latin = 'Inter';

  static String forLanguage(String languageCode) => languageCode == 'fa' ? persian : latin;

  static double readabilityScale(String languageCode) => languageCode == 'fa' ? 1.12 : 1.1;
}

abstract final class AppTheme {
  static ThemeData light(String languageCode) => _build(AppColors.light, languageCode);

  static ThemeData dark(String languageCode) => _build(AppColors.dark, languageCode);

  static ThemeData _build(AppColors colors, String languageCode) {
    final t = colors.tokens;
    final isDark = colors.isDark;
    final family = AppFonts.forLanguage(languageCode);
    final fallback = [languageCode == 'fa' ? AppFonts.latin : AppFonts.persian];

    final scheme = ColorScheme(
      brightness: colors.brightness,
      primary: t.primary,
      onPrimary: t.onPrimary,
      primaryContainer: t.primaryContainer,
      onPrimaryContainer: t.onPrimaryContainer,
      secondary: t.secondary,
      onSecondary: isDark ? const Color(0xFF042F2E) : Colors.white,
      tertiary: t.tertiary,
      onTertiary: isDark ? const Color(0xFF2E1065) : Colors.white,
      error: t.error,
      onError: isDark ? const Color(0xFF450A0A) : Colors.white,
      surface: t.surface,
      onSurface: t.onSurface,
      onSurfaceVariant: t.onSurfaceVariant,
      surfaceContainerLowest: t.surfaceContainerLowest,
      surfaceContainerLow: t.surfaceContainerLow,
      surfaceContainer: t.surfaceContainer,
      surfaceContainerHigh: t.surfaceContainerHigh,
      surfaceContainerHighest: t.surfaceContainerHighest,
      outline: t.outline,
      outlineVariant: t.outlineVariant,
      scrim: Colors.black,
    );

    TextStyle style(double size, FontWeight weight, {Color? color, double height = 1.45}) => TextStyle(
      fontFamily: family,
      fontFamilyFallback: fallback,
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: color ?? t.onSurface,
    );

    final textTheme = TextTheme(
      displaySmall: style(28, FontWeight.w700, height: 1.3),
      headlineMedium: style(22, FontWeight.w700, height: 1.3),
      headlineSmall: style(20, FontWeight.w700, height: 1.35),
      titleLarge: style(16, FontWeight.w700),
      titleMedium: style(14, FontWeight.w700),
      titleSmall: style(13, FontWeight.w700),
      bodyLarge: style(14, FontWeight.w400),
      bodyMedium: style(13, FontWeight.w400),
      bodySmall: style(12, FontWeight.w400, color: t.onSurfaceVariant),
      labelLarge: style(13, FontWeight.w700),
      labelMedium: style(12, FontWeight.w700),
      labelSmall: style(11, FontWeight.w400, color: t.onSurfaceVariant),
    );

    final cardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.card),
      side: BorderSide(color: t.outlineVariant),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      brightness: colors.brightness,
      fontFamily: family,
      fontFamilyFallback: fallback,
      textTheme: textTheme,
      scaffoldBackgroundColor: t.background,
      canvasColor: t.background,
      dividerColor: t.outlineVariant,
      splashFactory: InkSparkle.splashFactory,
      extensions: [colors],
      appBarTheme: AppBarTheme(
        backgroundColor: t.surface,
        foregroundColor: t.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      ),
      cardTheme: CardThemeData(color: t.surface, elevation: 0, margin: EdgeInsets.zero, shape: cardShape),
      dividerTheme: DividerThemeData(color: t.outlineVariant, thickness: 1, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: t.primary,
          foregroundColor: t.onPrimary,
          disabledBackgroundColor: t.surfaceContainerHighest,
          disabledForegroundColor: t.disabled,
          minimumSize: const Size.fromHeight(48),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: t.onSurfaceVariant,
          backgroundColor: t.surface,
          minimumSize: const Size(0, 42),
          side: BorderSide(color: t.outlineVariant),
          textStyle: textTheme.labelMedium,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm + 2)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: t.primary, textStyle: textTheme.labelMedium),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: t.primary,
        foregroundColor: t.onPrimary,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
        extendedTextStyle: textTheme.labelLarge,
        iconSize: 28,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: t.surfaceContainerLow,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 14),
        hintStyle: textTheme.bodyMedium?.copyWith(color: t.disabled),
        labelStyle: textTheme.bodyMedium?.copyWith(color: t.onSurfaceVariant),
        floatingLabelStyle: textTheme.bodyMedium?.copyWith(color: t.primary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: t.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: t.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: t.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: t.error),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? t.onPrimary : t.surface,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? t.primary : t.surfaceContainerHighest,
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xs)),
        side: BorderSide(color: t.outline, width: 1.5),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: t.primary,
        inactiveTrackColor: t.surfaceContainerHighest,
        thumbColor: t.primary,
        trackHeight: 5,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: t.primary, linearTrackColor: t.surfaceContainerHighest),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: t.surface,
        modalBackgroundColor: t.surface,
        showDragHandle: false,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xxl))),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: t.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          side: BorderSide(color: t.outlineVariant),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.snackBackground,
        contentTextStyle: textTheme.labelMedium?.copyWith(color: colors.snackText),
        actionTextColor: isDark ? t.primary : const Color(0xFF8AB4F8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: t.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: t.surface,
        textStyle: textTheme.bodyMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: t.outlineVariant),
        ),
      ),
    );
  }
}
