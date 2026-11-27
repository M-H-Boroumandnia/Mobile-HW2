import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_settings.dart';

class SettingsStore {
  SettingsStore(this._prefs);

  final SharedPreferences _prefs;

  static const _language = 'language';
  static const _theme = 'theme_mode';
  static const _onboarding = 'onboarding_done';
  static const _seeded = 'sample_seeded';
  static const _name = 'profile_name';
  static const _major = 'profile_major';
  static const _faculty = 'profile_faculty';
  static const _studentNumber = 'profile_student_number';
  static const _entryYear = 'profile_entry_year';
  static const _photo = 'profile_photo';
  static const _pin = 'pin_hash';
  static const _biometric = 'biometric_enabled';
  static const _notifications = 'notifications_enabled';
  static const _reminder = 'reminder_minutes';
  static const _weekStart = 'week_start';
  static const _lastBackup = 'last_backup_at';

  bool get sampleSeeded => _prefs.getBool(_seeded) ?? false;

  Future<void> markSampleSeeded() => _prefs.setBool(_seeded, true);

  AppSettings load() {
    final backup = _prefs.getInt(_lastBackup);
    return AppSettings(
      languageCode: _prefs.getString(_language) ?? 'fa',
      themeMode: ThemeMode.values.byName(_prefs.getString(_theme) ?? ThemeMode.light.name),
      onboardingDone: _prefs.getBool(_onboarding) ?? false,
      profile: StudentProfile(
        name: _prefs.getString(_name) ?? '',
        major: _prefs.getString(_major) ?? '',
        faculty: _prefs.getString(_faculty) ?? '',
        studentNumber: _prefs.getString(_studentNumber) ?? '',
        entryYear: _prefs.getString(_entryYear) ?? '',
        photoPath: _prefs.getString(_photo),
      ),
      pinHash: _prefs.getString(_pin),
      biometricEnabled: _prefs.getBool(_biometric) ?? false,
      notificationsEnabled: _prefs.getBool(_notifications) ?? true,
      reminderMinutes: _prefs.getInt(_reminder) ?? 60,
      weekStartOverride: _prefs.getInt(_weekStart),
      lastBackupAt: backup == null ? null : DateTime.fromMillisecondsSinceEpoch(backup),
    );
  }

  Future<void> save(AppSettings s) async {
    await _prefs.setString(_language, s.languageCode);
    await _prefs.setString(_theme, s.themeMode.name);
    await _prefs.setBool(_onboarding, s.onboardingDone);
    await _prefs.setString(_name, s.profile.name);
    await _prefs.setString(_major, s.profile.major);
    await _prefs.setString(_faculty, s.profile.faculty);
    await _prefs.setString(_studentNumber, s.profile.studentNumber);
    await _prefs.setString(_entryYear, s.profile.entryYear);
    await _setOrRemove(_photo, s.profile.photoPath);
    await _setOrRemove(_pin, s.pinHash);
    await _prefs.setBool(_biometric, s.biometricEnabled);
    await _prefs.setBool(_notifications, s.notificationsEnabled);
    await _prefs.setInt(_reminder, s.reminderMinutes);
    if (s.weekStartOverride == null) {
      await _prefs.remove(_weekStart);
    } else {
      await _prefs.setInt(_weekStart, s.weekStartOverride!);
    }
    if (s.lastBackupAt != null) {
      await _prefs.setInt(_lastBackup, s.lastBackupAt!.millisecondsSinceEpoch);
    }
  }

  Future<void> _setOrRemove(String key, String? value) async {
    if (value == null) {
      await _prefs.remove(key);
    } else {
      await _prefs.setString(key, value);
    }
  }

  static String hashPin(String pin) => sha256.convert(utf8.encode('campuslife:$pin')).toString();
}
