import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../data/settings/app_settings.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/profile_avatar.dart';
import '../../shared/widgets/top_bar.dart';
import 'option_sheet.dart';
import 'profile_form.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);
    final controller = ref.read(settingsProvider.notifier);
    final fmt = ref.watch(formatterProvider);
    final snapshot = ref.watch(snapshotProvider).value;
    final t = context.tokens;
    final text = Theme.of(context).textTheme;

    String reminderLabel(int minutes) => minutes >= 1440
        ? l.reminderDayValue
        : minutes >= 60
        ? l.reminderHoursValue(minutes ~/ 60)
        : l.reminderMinutesValue(minutes);

    Future<void> togglePin(bool enable) async {
      if (enable) {
        final ok = await context.push<bool>(Routes.pinSetup);
        if (ok == true && context.mounted) showAppSnack(context, l.pinEnabledMessage);
      } else {
        await controller.setPin(null);
        if (context.mounted) showAppSnack(context, l.pinDisabledMessage);
      }
    }

    Future<void> toggleBiometric(bool enable) async {
      if (!enable) return controller.setBiometric(false);
      if (!settings.pinEnabled) {
        showAppSnack(context, l.biometricNeedsPin, success: false);
        return;
      }
      final auth = ref.read(authServiceProvider);
      if (!await auth.canUseBiometrics()) {
        if (context.mounted) showAppSnack(context, l.biometricUnavailable, success: false);
        return;
      }
      if (await auth.authenticate(l.biometricReason)) await controller.setBiometric(true);
    }

    Future<void> toggleNotifications(bool enable) async {
      if (enable) {
        final granted = await ref.read(notificationServiceProvider).requestPermission();
        if (!granted && context.mounted) showAppSnack(context, l.notificationsDenied, success: false);
      }
      await controller.setNotifications(enable);
    }

    return Scaffold(
      appBar: TopBar(title: l.profileTitle, subtitle: l.profileSubtitle),
      body: ContentWidth(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md12, AppSpacing.md, AppSpacing.xxl),
          children: [
            _StudentCard(
              profile: settings.profile,
              gpa: snapshot?.cumulativeGpa == null ? null : fmt.number(snapshot!.cumulativeGpa!, decimals: 2),
              onTap: () => showProfileForm(context),
              digits: fmt.digits,
            ),
            const SizedBox(height: AppSpacing.md12),
            SettingsRow(
              icon: Icons.dark_mode_outlined,
              title: l.settingTheme,
              trailing: SizedBox(
                width: 186,
                child: SegmentedTabs<ThemeMode>(
                  values: const [ThemeMode.light, ThemeMode.dark, ThemeMode.system],
                  selected: settings.themeMode,
                  dense: true,
                  height: 32,
                  labelOf: (m) => switch (m) {
                    ThemeMode.light => l.themeLight,
                    ThemeMode.dark => l.themeDark,
                    ThemeMode.system => l.themeSystem,
                  },
                  onChanged: controller.setThemeMode,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md12),
            SettingsRow(
              icon: Icons.school_outlined,
              title: l.settingSemesters,
              value: snapshot?.activeSemester?.title,
              onTap: () => context.push(Routes.semesters),
            ),
            const SizedBox(height: AppSpacing.md12),
            SettingsRow(
              icon: Icons.language_rounded,
              title: l.settingLanguage,
              value: settings.languageCode == 'fa' ? l.languageValueFa : l.languageValueEn,
              onTap: () async {
                final code = await showOptionSheet<String>(
                  context,
                  title: l.settingLanguage,
                  selected: settings.languageCode,
                  options: [
                    ('fa', '${l.languageValueFa} • ${l.languagePersianHint}'),
                    ('en', '${l.languageValueEn} • ${l.languageEnglishHint}'),
                  ],
                );
                if (code != null) await controller.setLanguage(code);
              },
            ),
            const SizedBox(height: AppSpacing.md12),
            SettingsRow(
              icon: Icons.storage_rounded,
              title: l.settingBackup,
              value: l.settingBackupValue,
              onTap: () => context.push(Routes.data),
            ),
            const SizedBox(height: AppSpacing.lg),
            _SectionTitle(l.sectionPreferences),
            SettingsRow(
              icon: Icons.notifications_active_outlined,
              title: l.settingNotifications,
              trailing: LabeledSwitch(
                value: settings.notificationsEnabled,
                onChanged: toggleNotifications,
                onLabel: l.switchOn,
                offLabel: l.switchOff,
              ),
            ),
            const SizedBox(height: AppSpacing.md12),
            SettingsRow(
              icon: Icons.alarm_rounded,
              title: l.settingReminder,
              value: reminderLabel(settings.reminderMinutes),
              onTap: () async {
                final minutes = await showOptionSheet<int>(
                  context,
                  title: l.settingReminder,
                  selected: settings.reminderMinutes,
                  options: [
                    for (final m in const [15, 30, 60, 120, 1440]) (m, reminderLabel(m)),
                  ],
                );
                if (minutes != null) await controller.setReminderMinutes(minutes);
              },
            ),
            const SizedBox(height: AppSpacing.md12),
            SettingsRow(
              icon: Icons.date_range_rounded,
              title: l.settingWeekStart,
              value: fmt.weekday(settings.weekStart),
              onTap: () async {
                final day = await showOptionSheet<int>(
                  context,
                  title: l.settingWeekStart,
                  selected: settings.weekStart,
                  options: [
                    for (final d in const [Weekdays.saturday, 2, 3]) (d, fmt.weekday(d)),
                  ],
                );
                if (day != null) await controller.setWeekStart(day);
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            _SectionTitle(l.sectionSecurity),
            SettingsRow(
              icon: Icons.lock_outline_rounded,
              title: l.settingPin,
              trailing: LabeledSwitch(
                value: settings.pinEnabled,
                onChanged: togglePin,
                onLabel: l.switchOn,
                offLabel: l.switchOff,
              ),
            ),
            const SizedBox(height: AppSpacing.md12),
            SettingsRow(
              icon: Icons.fingerprint_rounded,
              iconColor: t.secondary,
              title: l.settingBiometric,
              trailing: LabeledSwitch(
                value: settings.biometricEnabled,
                onChanged: toggleBiometric,
                onLabel: l.switchOn,
                offLabel: l.switchOff,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Center(
              child: Text(l.appVersion, style: text.labelSmall?.copyWith(color: t.disabled)),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 4, bottom: AppSpacing.sm),
    child: Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: context.tokens.disabled)),
  );
}

class _StudentCard extends StatelessWidget {
  const _StudentCard({required this.profile, required this.gpa, required this.onTap, required this.digits});

  final StudentProfile profile;
  final String? gpa;
  final VoidCallback onTap;
  final String Function(String) digits;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    final details = [
      if (profile.major.isNotEmpty) profile.major,
      if (profile.entryYear.isNotEmpty) l.entryYearValue(digits(profile.entryYear)),
      if (gpa != null) l.gpaValue(gpa!),
    ];
    return AppCard(
      radius: AppRadius.lg,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 14),
      child: Row(
        children: [
          ProfileAvatar(name: profile.name, photoPath: profile.photoPath),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.name.isEmpty ? l.profileNoName : profile.name,
                  style: text.titleLarge?.copyWith(fontSize: 15),
                ),
                if (details.isNotEmpty) Text(details.join(' • '), style: text.bodySmall),
                if (profile.studentNumber.isNotEmpty)
                  Text(
                    l.studentNumberValue(digits(profile.studentNumber)),
                    style: text.bodySmall?.copyWith(color: t.primary, fontWeight: FontWeight.w500),
                  ),
              ],
            ),
          ),
          Icon(Icons.edit_outlined, size: 16, color: t.onSurfaceVariant),
        ],
      ),
    );
  }
}
