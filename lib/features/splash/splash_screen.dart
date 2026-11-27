import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/brand_logo.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _progress = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..forward();

  @override
  void initState() {
    super.initState();
    unawaited(_boot());
  }

  Future<void> _boot() async {
    await Future.wait([ref.read(snapshotProvider.future), Future<void>.delayed(const Duration(milliseconds: 1400))]);
    if (!mounted) return;
    final settings = ref.read(settingsProvider);
    if (!settings.onboardingDone) {
      context.go(Routes.onboarding);
    } else if (settings.pinEnabled) {
      context.go(Routes.lock);
    } else {
      context.go(Routes.home);
    }
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 40, 32, 56),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                Text(
                  l.appVersion,
                  style: const TextStyle(
                    fontFamily: AppFonts.latin,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ).copyWith(color: t.disabled),
                ),
                const Spacer(),
                const BrandLogoCard(size: 148),
                const SizedBox(height: 22),
                Text(l.appName, style: text.displaySmall),
                const SizedBox(height: 6),
                Text(
                  'CampusLife',
                  style: TextStyle(
                    fontFamily: AppFonts.latin,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: t.primary,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 180,
                  child: AnimatedBuilder(
                    animation: _progress,
                    builder: (context, _) => ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: Curves.easeInOut.transform(_progress.value),
                        minHeight: 5,
                        backgroundColor: t.surfaceContainerHighest,
                        color: t.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md12),
                Text(l.loading, style: text.bodyMedium?.copyWith(color: t.disabled)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
