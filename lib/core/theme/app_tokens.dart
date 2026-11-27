import 'package:material_ui/material_ui.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md12 = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
}

abstract final class AppRadius {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double card = 14;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double full = 999;
}

abstract final class AppSizes {
  static const double appBarHeight = 72;
  static const double bottomNavHeight = 72;
  static const double maxContentWidth = 640;
  static const double accentBarWidth = 5;
}

class TokenSet {
  const TokenSet({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.tertiary,
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.onSurface,
    required this.surfaceVariant,
    required this.onSurfaceVariant,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    required this.outline,
    required this.outlineVariant,
    required this.error,
    required this.success,
    required this.warning,
    required this.disabled,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondary;
  final Color tertiary;
  final Color background;
  final Color onBackground;
  final Color surface;
  final Color onSurface;
  final Color surfaceVariant;
  final Color onSurfaceVariant;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;
  final Color outline;
  final Color outlineVariant;
  final Color error;
  final Color success;
  final Color warning;
  final Color disabled;

  static const light = TokenSet(
    primary: Color(0xFF2563EB),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFEFF6FF),
    onPrimaryContainer: Color(0xFF1D4ED8),
    secondary: Color(0xFF0D9488),
    tertiary: Color(0xFF7C3AED),
    background: Color(0xFFF8FAFC),
    onBackground: Color(0xFF0F172A),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF0F172A),
    surfaceVariant: Color(0xFFF1F5F9),
    onSurfaceVariant: Color(0xFF475569),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF8FAFC),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerHigh: Color(0xFFF1F5F9),
    surfaceContainerHighest: Color(0xFFE2E8F0),
    outline: Color(0xFFCBD5E1),
    outlineVariant: Color(0xFFE2E8F0),
    error: Color(0xFFDC2626),
    success: Color(0xFF16A34A),
    warning: Color(0xFFD97706),
    disabled: Color(0xFF94A3B8),
  );

  static const dark = TokenSet(
    primary: Color(0xFF8AB4F8),
    onPrimary: Color(0xFF10223D),
    primaryContainer: Color(0xFF233B63),
    onPrimaryContainer: Color(0xFFD6E5FF),
    secondary: Color(0xFF5EEAD4),
    tertiary: Color(0xFFC084FC),
    background: Color(0xFF10141D),
    onBackground: Color(0xFFF1F5F9),
    surface: Color(0xFF171E2A),
    onSurface: Color(0xFFF1F5F9),
    surfaceVariant: Color(0xFF202A39),
    onSurfaceVariant: Color(0xFFAAB6C5),
    surfaceContainerLowest: Color(0xFF0C0F16),
    surfaceContainerLow: Color(0xFF1B2330),
    surfaceContainer: Color(0xFF202A39),
    surfaceContainerHigh: Color(0xFF293548),
    surfaceContainerHighest: Color(0xFF334158),
    outline: Color(0xFF465366),
    outlineVariant: Color(0xFF303B4C),
    error: Color(0xFFF87171),
    success: Color(0xFF4ADE80),
    warning: Color(0xFFFBBF24),
    disabled: Color(0xFF64748B),
  );
}

class StatusTone {
  const StatusTone({required this.foreground, required this.background, required this.border});

  final Color foreground;
  final Color background;
  final Color border;
}

abstract final class CoursePalette {
  static const List<Color> swatches = [
    Color(0xFF2563EB),
    Color(0xFF0D9488),
    Color(0xFF7C3AED),
    Color(0xFFD97706),
    Color(0xFFDB2777),
    Color(0xFF0EA5E9),
    Color(0xFF16A34A),
    Color(0xFFDC2626),
  ];
}

abstract final class AppHues {
  static const assignment = Color(0xFFD97706);
  static const event = Color(0xFFDB2777);
  static const project = Color(0xFF0D9488);
  static const session = Color(0xFF0EA5E9);
  static const danger = Color(0xFFDC2626);
  static const destructive = Color(0xFFB91C1C);
}
