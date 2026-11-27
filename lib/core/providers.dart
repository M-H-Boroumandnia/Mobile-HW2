import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/database/app_database.dart';
import '../data/repositories/academic_repository.dart';
import '../data/seed/sample_data.dart';
import '../data/services/auth_service.dart';
import '../data/services/backup_service.dart';
import '../data/services/media_service.dart';
import '../data/services/notification_service.dart';
import '../data/settings/app_settings.dart';
import '../data/settings/settings_store.dart';
import '../domain/academic_snapshot.dart';
import 'utils/formatters.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) => throw UnimplementedError());

final settingsStoreProvider = Provider((ref) => SettingsStore(ref.watch(sharedPreferencesProvider)));

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final repositoryProvider = Provider((ref) => AcademicRepository(ref.watch(databaseProvider)));

final backupServiceProvider = Provider(
  (ref) => BackupService(ref.watch(databaseProvider), ref.watch(repositoryProvider)),
);

final notificationServiceProvider = Provider((ref) => NotificationService());

final authServiceProvider = Provider((ref) => AuthService());

final mediaServiceProvider = Provider((ref) => MediaService());

final snapshotProvider = StreamProvider<AcademicSnapshot>((ref) => ref.watch(repositoryProvider).watchSnapshot());

final nowProvider = StreamProvider<DateTime>((ref) async* {
  yield DateTime.now();
  yield* Stream.periodic(const Duration(seconds: 30), (_) => DateTime.now());
});

DateTime currentTime(WidgetRef ref) => ref.watch(nowProvider).value ?? DateTime.now();

final settingsProvider = NotifierProvider<SettingsController, AppSettings>(SettingsController.new);

final formatterProvider = Provider((ref) => AppFormatter(ref.watch(settingsProvider.select((s) => s.languageCode))));

class SettingsController extends Notifier<AppSettings> {
  SettingsStore get _store => ref.read(settingsStoreProvider);

  @override
  AppSettings build() => _store.load();

  Future<void> _update(AppSettings next) async {
    state = next;
    await _store.save(next);
  }

  Future<void> setLanguage(String code) => _update(state.copyWith(languageCode: code));

  Future<void> setThemeMode(ThemeMode mode) => _update(state.copyWith(themeMode: mode));

  Future<void> updateProfile(StudentProfile profile) => _update(state.copyWith(profile: profile));

  Future<void> setPin(String? pin) => _update(
    state.copyWith(
      pinHash: () => pin == null ? null : SettingsStore.hashPin(pin),
      biometricEnabled: pin == null ? false : state.biometricEnabled,
    ),
  );

  bool verifyPin(String pin) => state.pinHash == SettingsStore.hashPin(pin);

  Future<void> setBiometric(bool enabled) => _update(state.copyWith(biometricEnabled: enabled));

  Future<void> setNotifications(bool enabled) => _update(state.copyWith(notificationsEnabled: enabled));

  Future<void> setReminderMinutes(int minutes) => _update(state.copyWith(reminderMinutes: minutes));

  Future<void> setWeekStart(int? day) => _update(state.copyWith(weekStartOverride: () => day));

  Future<void> markBackup() => _update(state.copyWith(lastBackupAt: DateTime.now()));

  Future<void> completeOnboarding({required bool withSampleData}) async {
    if (withSampleData && !_store.sampleSeeded) {
      final db = ref.read(databaseProvider);
      final sample = SampleData(db, state.languageCode);
      await db.clearAll();
      await sample.insert();
      await _store.markSampleSeeded();
      if (state.profile.name.isEmpty) {
        await _update(state.copyWith(profile: sample.profile));
      }
    }
    await _update(state.copyWith(onboardingDone: true));
  }

  Future<void> loadSampleData() async {
    final db = ref.read(databaseProvider);
    final sample = SampleData(db, state.languageCode);
    await db.clearAll();
    await sample.insert();
    await _store.markSampleSeeded();
    await _update(state.copyWith(profile: sample.profile));
  }
}
