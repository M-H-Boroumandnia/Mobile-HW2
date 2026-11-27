import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/controls.dart';

class SetupScreen extends ConsumerStatefulWidget {
  const SetupScreen({super.key});

  @override
  ConsumerState<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends ConsumerState<SetupScreen> {
  bool _sampleData = true;
  bool _busy = false;

  Future<void> _finish() async {
    setState(() => _busy = true);
    await ref.read(settingsProvider.notifier).completeOnboarding(withSampleData: _sampleData);
    if (mounted) context.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final controller = ref.read(settingsProvider.notifier);
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: ContentWidth(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.xxl, AppSpacing.xl, AppSpacing.xxl),
            children: [
              Text(l.setupTitle, style: text.headlineSmall),
              const SizedBox(height: AppSpacing.sm),
              Text(l.setupSubtitle, style: text.bodyLarge?.copyWith(color: t.onSurfaceVariant)),
              const SizedBox(height: AppSpacing.lg),
              _LanguageOption(
                title: l.languagePersian,
                hint: l.languagePersianHint,
                fontFamily: AppFonts.persian,
                selected: settings.languageCode == 'fa',
                onTap: () => controller.setLanguage('fa'),
              ),
              const SizedBox(height: 18),
              _LanguageOption(
                title: l.languageEnglish,
                hint: l.languageEnglishHint,
                fontFamily: AppFonts.latin,
                selected: settings.languageCode == 'en',
                onTap: () => controller.setLanguage('en'),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(l.themeLabel, style: text.titleMedium?.copyWith(fontSize: 14)),
              const SizedBox(height: AppSpacing.md12),
              Row(
                children: [
                  for (final (i, (mode, icon, label)) in [
                    (ThemeMode.light, Icons.light_mode_outlined, l.themeLight),
                    (ThemeMode.dark, Icons.dark_mode_outlined, l.themeDark),
                    (ThemeMode.system, Icons.desktop_windows_outlined, l.themeSystem),
                  ].indexed) ...[
                    if (i > 0) const SizedBox(width: 11),
                    Expanded(
                      child: _ThemeOption(
                        mode: mode,
                        icon: icon,
                        label: label,
                        selected: settings.themeMode == mode,
                        onTap: () => controller.setThemeMode(mode),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Material(
                color: t.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  side: BorderSide(color: t.outlineVariant),
                ),
                clipBehavior: Clip.antiAlias,
                child: SwitchListTile(
                  value: _sampleData,
                  onChanged: (v) => setState(() => _sampleData = v),
                  title: Text(l.setupSampleData, style: text.titleSmall),
                  subtitle: Text(l.setupSampleDataHint, style: text.bodySmall),
                  secondary: Icon(Icons.auto_awesome_outlined, color: t.primary),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              FilledButton(
                onPressed: _busy ? null : _finish,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
                ),
                child: _busy
                    ? SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.4, color: t.onPrimary),
                      )
                    : Text(l.setupFinish),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.title,
    required this.hint,
    required this.fontFamily,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String hint;
  final String fontFamily;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final t = c.tokens;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? t.primaryContainer : t.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: BorderSide(color: selected ? t.primary : t.outlineVariant, width: selected ? 2 : 1),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.card),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: fontFamily,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: selected ? t.onPrimaryContainer : t.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(hint, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: selected
                      ? Icon(Icons.check_circle_outline_rounded, key: const ValueKey(1), color: t.primary, size: 26)
                      : Container(
                          key: const ValueKey(0),
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: t.surfaceContainerHigh,
                            shape: BoxShape.circle,
                            border: Border.all(color: t.outline, width: 1.5),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.mode,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final ThemeMode mode;
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final (bg, fg, border) = switch (mode) {
      ThemeMode.dark => (const Color(0xFF171E2A), const Color(0xFFF1F5F9), const Color(0xFF303B4C)),
      ThemeMode.light => (Colors.white, const Color(0xFF0F172A), const Color(0xFFE2E8F0)),
      ThemeMode.system => (t.surfaceContainerLow, t.onSurface, t.outlineVariant),
    };
    final iconColor = switch (mode) {
      ThemeMode.dark => const Color(0xFF8AB4F8),
      ThemeMode.light => const Color(0xFF2563EB),
      ThemeMode.system => t.onSurfaceVariant,
    };
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: BorderSide(color: selected ? t.primary : border, width: selected ? 2 : 1),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.card),
          onTap: onTap,
          child: SizedBox(
            height: 90,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: iconColor, size: 24),
                const SizedBox(height: 6),
                Text(label, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: fg)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
