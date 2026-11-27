import 'package:material_ui/material_ui.dart';

import '../../core/utils/calendar_system.dart';

@immutable
class StudentProfile {
  const StudentProfile({
    this.name = '',
    this.major = '',
    this.faculty = '',
    this.studentNumber = '',
    this.entryYear = '',
    this.photoPath,
  });

  final String name;
  final String major;
  final String faculty;
  final String studentNumber;
  final String entryYear;
  final String? photoPath;

  String get firstName => name.trim().split(' ').first;

  StudentProfile copyWith({
    String? name,
    String? major,
    String? faculty,
    String? studentNumber,
    String? entryYear,
    String? Function()? photoPath,
  }) {
    return StudentProfile(
      name: name ?? this.name,
      major: major ?? this.major,
      faculty: faculty ?? this.faculty,
      studentNumber: studentNumber ?? this.studentNumber,
      entryYear: entryYear ?? this.entryYear,
      photoPath: photoPath != null ? photoPath() : this.photoPath,
    );
  }
}

@immutable
class AppSettings {
  const AppSettings({
    this.languageCode = 'fa',
    this.themeMode = ThemeMode.light,
    this.onboardingDone = false,
    this.profile = const StudentProfile(),
    this.pinHash,
    this.biometricEnabled = false,
    this.notificationsEnabled = true,
    this.reminderMinutes = 60,
    this.weekStartOverride,
    this.lastBackupAt,
  });

  final String languageCode;
  final ThemeMode themeMode;
  final bool onboardingDone;
  final StudentProfile profile;
  final String? pinHash;
  final bool biometricEnabled;
  final bool notificationsEnabled;
  final int reminderMinutes;
  final int? weekStartOverride;
  final DateTime? lastBackupAt;

  bool get pinEnabled => pinHash != null;

  Locale get locale => Locale(languageCode);

  int get weekStart => weekStartOverride ?? (languageCode == 'fa' ? Weekdays.saturday : 3);

  AppSettings copyWith({
    String? languageCode,
    ThemeMode? themeMode,
    bool? onboardingDone,
    StudentProfile? profile,
    String? Function()? pinHash,
    bool? biometricEnabled,
    bool? notificationsEnabled,
    int? reminderMinutes,
    int? Function()? weekStartOverride,
    DateTime? lastBackupAt,
  }) {
    return AppSettings(
      languageCode: languageCode ?? this.languageCode,
      themeMode: themeMode ?? this.themeMode,
      onboardingDone: onboardingDone ?? this.onboardingDone,
      profile: profile ?? this.profile,
      pinHash: pinHash != null ? pinHash() : this.pinHash,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      reminderMinutes: reminderMinutes ?? this.reminderMinutes,
      weekStartOverride: weekStartOverride != null ? weekStartOverride() : this.weekStartOverride,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
    );
  }
}
