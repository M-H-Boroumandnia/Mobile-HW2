import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/providers.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/notifications/reminder_sync.dart';
import 'l10n/app_localizations.dart';

class CampusLifeApp extends ConsumerStatefulWidget {
  const CampusLifeApp({super.key});

  @override
  ConsumerState<CampusLifeApp> createState() => _CampusLifeAppState();
}

class _CampusLifeAppState extends ConsumerState<CampusLifeApp> {
  late final GoRouter _router = buildRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final language = ref.watch(settingsProvider.select((s) => s.languageCode));
    final themeMode = ref.watch(settingsProvider.select((s) => s.themeMode));
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      locale: Locale(language),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
      theme: AppTheme.light(language),
      darkTheme: AppTheme.dark(language),
      themeMode: themeMode,
      scrollBehavior: const _NoStretchScrollBehavior(),
      builder: (context, child) {
        final media = MediaQuery.of(context);
        final scale = AppFonts.readabilityScale(language);
        return MediaQuery(
          data: media.copyWith(textScaler: TextScaler.linear(media.textScaler.scale(1) * scale)),
          child: ReminderSync(child: child ?? const SizedBox.shrink()),
        );
      },
    );
  }
}

class _NoStretchScrollBehavior extends MaterialScrollBehavior {
  const _NoStretchScrollBehavior();

  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) => child;
}
