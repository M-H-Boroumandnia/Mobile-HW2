import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/utils/calendar_system.dart';
import '../../core/utils/formatters.dart';
import '../../data/services/notification_service.dart';
import '../../data/settings/app_settings.dart';
import '../../domain/academic_snapshot.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/labels.dart';

class ReminderSync extends ConsumerStatefulWidget {
  const ReminderSync({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<ReminderSync> createState() => _ReminderSyncState();
}

class _ReminderSyncState extends ConsumerState<ReminderSync> {
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _init());
  }

  Future<void> _init() async {
    final l = lookupAppLocalizations(ref.read(settingsProvider).locale);
    await ref
        .read(notificationServiceProvider)
        .init(channelName: l.notificationChannel, channelDescription: l.notificationChannelDescription);
    _initialized = true;
    await _sync();
  }

  Future<void> _sync() async {
    if (!_initialized) return;
    final service = ref.read(notificationServiceProvider);
    final settings = ref.read(settingsProvider);
    final snapshot = ref.read(snapshotProvider).value;
    if (snapshot == null) return;
    if (!settings.notificationsEnabled || !settings.onboardingDone) {
      await service.cancelAll();
      return;
    }
    final l = lookupAppLocalizations(settings.locale);
    await service.sync(
      planReminders(snapshot, settings, l, AppFormatter(settings.languageCode), DateTime.now()),
      channelName: l.notificationChannel,
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(snapshotProvider, (_, _) => _sync());
    ref.listen(settingsProvider, (_, _) => _sync());
    return widget.child;
  }
}

List<PlannedReminder> planReminders(
  AcademicSnapshot snapshot,
  AppSettings settings,
  AppLocalizations l,
  AppFormatter fmt,
  DateTime now,
) {
  final horizon = now.add(const Duration(days: 60));
  final lead = Duration(minutes: settings.reminderMinutes);
  final reminders = <PlannedReminder>[];

  void add(int id, String title, String body, DateTime time, {bool weekly = false}) {
    if (weekly || (time.isAfter(now) && time.isBefore(horizon))) {
      reminders.add(PlannedReminder(id: id, title: title, body: body, time: time, weekly: weekly));
    }
  }

  for (final a in snapshot.assignments) {
    if (a.assignment.isCompleted) continue;
    add(
      100000 + a.assignment.id,
      l.notifyDeadlineTitle(a.assignment.title),
      l.notifyDeadlineBody(a.course.title, fmt.dayMonthTime(a.deadline)),
      a.deadline.subtract(lead),
    );
  }
  for (final p in snapshot.projects) {
    for (final ph in p.phases) {
      if (ph.phase.isCompleted) continue;
      add(
        200000 + ph.phase.id,
        l.notifyDeadlineTitle(ph.phase.title),
        l.notifyDeadlineBody(p.project.title, fmt.dayMonthTime(ph.phase.deadline)),
        ph.phase.deadline.subtract(lead),
      );
    }
  }
  for (final e in snapshot.exams) {
    final title = e.exam.title ?? l.examTitle(l.examType(e.type), e.course.title);
    add(
      300000 + e.exam.id,
      l.notifyExamTitle(title),
      l.notifyAtPlace(fmt.dayMonthTime(e.exam.examDate), e.exam.classroom),
      e.exam.examDate.subtract(const Duration(days: 1)),
    );
  }
  for (final ev in snapshot.events) {
    if (!ev.hasReminder) continue;
    add(
      400000 + ev.id,
      l.notifyEventTitle(ev.title),
      l.notifyAtPlace(fmt.dayMonthTime(ev.eventDate), ev.location),
      ev.eventDate.subtract(lead),
    );
  }
  for (final s in snapshot.sessions) {
    final daysAhead = (s.session.dayOfWeek - Weekdays.fromDateTime(now) + 7) % 7;
    var start = s.startOn(DateTime(now.year, now.month, now.day + daysAhead));
    if (start.subtract(const Duration(minutes: 15)).isBefore(now)) {
      start = DateTime(start.year, start.month, start.day + 7, start.hour, start.minute);
    }
    add(
      500000 + s.session.id,
      l.notifyClassTitle(s.course.title),
      l.notifyClassBody(fmt.clock(s.session.startTime), s.session.classroom),
      start.subtract(const Duration(minutes: 15)),
      weekly: true,
    );
  }
  return reminders;
}
