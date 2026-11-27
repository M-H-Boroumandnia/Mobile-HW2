import 'package:material_ui/material_ui.dart';

import 'app_tokens.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.brightness,
    required this.tokens,
    required this.notStarted,
    required this.inProgress,
    required this.completed,
    required this.overdue,
    required this.extended,
    required this.examCard,
    required this.examCardBorder,
    required this.examCardText,
    required this.privacyCard,
    required this.privacyText,
    required this.snackBackground,
    required this.snackText,
  });

  final Brightness brightness;
  final TokenSet tokens;
  final StatusTone notStarted;
  final StatusTone inProgress;
  final StatusTone completed;
  final StatusTone overdue;
  final StatusTone extended;
  final Color examCard;
  final Color examCardBorder;
  final Color examCardText;
  final Color privacyCard;
  final Color privacyText;
  final Color snackBackground;
  final Color snackText;

  bool get isDark => brightness == Brightness.dark;

  Color accent(Color base) => isDark ? Color.lerp(base, Colors.white, 0.45)! : base;

  Color accentContainer(Color base) =>
      isDark ? Color.lerp(tokens.surface, base, 0.32)! : Color.lerp(Colors.white, base, 0.08)!;

  static const light = AppColors(
    brightness: Brightness.light,
    tokens: TokenSet.light,
    notStarted: StatusTone(foreground: Color(0xFF475569), background: Color(0xFFF1F5F9), border: Color(0xFFE2E8F0)),
    inProgress: StatusTone(foreground: Color(0xFF1D4ED8), background: Color(0xFFEFF6FF), border: Color(0xFFBFDBFE)),
    completed: StatusTone(foreground: Color(0xFF15803D), background: Color(0xFFF0FDF4), border: Color(0xFFBBF7D0)),
    overdue: StatusTone(foreground: Color(0xFFB91C1C), background: Color(0xFFFEF2F2), border: Color(0xFFFECACA)),
    extended: StatusTone(foreground: Color(0xFFB45309), background: Color(0xFFFFFBEB), border: Color(0xFFFDE68A)),
    examCard: Color(0xFFF5F3FF),
    examCardBorder: Color(0xFF7C3AED),
    examCardText: Color(0xFF5B21B6),
    privacyCard: Color(0xFFF0FDFA),
    privacyText: Color(0xFF0F766E),
    snackBackground: Color(0xFF0F172A),
    snackText: Color(0xFFF1F5F9),
  );

  static const dark = AppColors(
    brightness: Brightness.dark,
    tokens: TokenSet.dark,
    notStarted: StatusTone(foreground: Color(0xFFAAB6C5), background: Color(0xFF1B2330), border: Color(0xFF303B4C)),
    inProgress: StatusTone(foreground: Color(0xFF8AB4F8), background: Color(0xFF233B63), border: Color(0xFF3B5A8C)),
    completed: StatusTone(foreground: Color(0xFF4ADE80), background: Color(0xFF14422A), border: Color(0xFF166534)),
    overdue: StatusTone(foreground: Color(0xFFF87171), background: Color(0xFF451A1A), border: Color(0xFF7F1D1D)),
    extended: StatusTone(foreground: Color(0xFFFBBF24), background: Color(0xFF45260A), border: Color(0xFF78350F)),
    examCard: Color(0xFF4C1D95),
    examCardBorder: Color(0xFFC084FC),
    examCardText: Color(0xFFF3E8FF),
    privacyCard: Color(0xFF0F2E2B),
    privacyText: Color(0xFF5EEAD4),
    snackBackground: Color(0xFF293548),
    snackText: Color(0xFFF1F5F9),
  );

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return t < 0.5 ? this : other;
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
  TokenSet get tokens => colors.tokens;
}
