import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/controls.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: ContentWidth(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.xl, 48, AppSpacing.xl, AppSpacing.xxl),
            child: Column(
              children: [
                Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(color: t.primaryContainer, shape: BoxShape.circle),
                  child: Icon(Icons.menu_book_rounded, color: t.primary, size: 36),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(l.appName, style: text.headlineMedium),
                const SizedBox(height: AppSpacing.md12),
                Text(
                  l.onboardingTagline,
                  textAlign: TextAlign.center,
                  style: text.titleLarge?.copyWith(color: t.primary, fontSize: 15),
                ),
                const SizedBox(height: AppSpacing.md12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Text(
                    l.onboardingBody,
                    textAlign: TextAlign.center,
                    style: text.bodyLarge?.copyWith(color: t.onSurfaceVariant, height: 1.8),
                  ),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () => context.push(Routes.setup),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
                  ),
                  child: Text(l.onboardingStart),
                ),
                const SizedBox(height: AppSpacing.md12),
                TextButton(
                  onPressed: () async {
                    await ref.read(settingsProvider.notifier).completeOnboarding(withSampleData: true);
                    if (context.mounted) context.go(Routes.home);
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: t.onSurfaceVariant,
                    minimumSize: const Size.fromHeight(40),
                    textStyle: text.titleSmall,
                  ),
                  child: Text(l.onboardingSkip),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
