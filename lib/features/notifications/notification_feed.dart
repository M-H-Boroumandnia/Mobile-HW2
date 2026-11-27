import 'package:material_ui/material_ui.dart';

import '../../core/utils/calendar_system.dart';
import '../../core/utils/formatters.dart';
import '../../domain/academic_snapshot.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/labels.dart';
import '../../shared/widgets/academic_cards.dart';

enum FeedTone { primary, warning, tertiary, success, danger }

class FeedItem {
  const FeedItem({
    required this.icon,
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.sortKey,
    this.courseId,
    this.kind,
    this.eventId,
  });

  final IconData icon;
  final FeedTone tone;
  final String title;
  final String subtitle;
  final String trailing;
  final DateTime sortKey;
  final int? courseId;
  final AgendaKind? kind;
  final int? eventId;
}

List<FeedItem> buildNotificationFeed(
  AcademicSnapshot snapshot,
  AppLocalizations l,
  AppFormatter fmt,
  DateTime now,
  DateTime? lastBackup,
) {
  final items = <FeedItem>[];
  final today = dateOnly(now);

  for (final s in snapshot.sessionsOn(Weekdays.fromDateTime(now))) {
    final start = s.startOn(now);
    final end = s.endOn(now);
    if (now.isAfter(end)) continue;
    final minutes = start.difference(now).inMinutes;
    final String title;
    final String trailing;
    if (now.isAfter(start)) {
      title = l.classNow;
      trailing = l.nowLabel;
    } else if (minutes <= 60) {
      title = l.classInMinutes(minutes);
      trailing = l.inMinutes(minutes);
    } else {
      title = l.classLaterToday(fmt.clock(s.session.startTime));
      trailing = l.inHours((minutes / 60).floor());
    }
    items.add(
      FeedItem(
        icon: Icons.calendar_today_outlined,
        tone: FeedTone.primary,
        title: title,
        subtitle: '${s.course.title} • ${s.session.classroom}',
        trailing: trailing,
        sortKey: start,
        courseId: s.course.id,
        kind: AgendaKind.classSession,
      ),
    );
  }

  for (final a in snapshot.assignments) {
    if (a.assignment.isCompleted) continue;
    final days = dateOnly(a.deadline).difference(today).inDays;
    if (days > 3) continue;
    final overdue = a.deadline.isBefore(now);
    final title = overdue
        ? l.deadlinePassed
        : days == 0
        ? l.deadlineTodayAt(fmt.time(a.deadline))
        : days == 1
        ? l.deadlineTomorrowAt(fmt.time(a.deadline))
        : l.deadlineInDays(days);
    items.add(
      FeedItem(
        icon: Icons.assignment_turned_in_outlined,
        tone: overdue ? FeedTone.danger : FeedTone.warning,
        title: title,
        subtitle: a.assignment.title,
        trailing: overdue ? l.statusOverdue : remainingLabel(l, now, a.deadline),
        sortKey: a.deadline,
        courseId: a.course.id,
        kind: AgendaKind.assignment,
      ),
    );
  }

  for (final e in snapshot.exams) {
    final days = dateOnly(e.exam.examDate).difference(today).inDays;
    if (e.exam.examDate.isBefore(now) || days > 7) continue;
    items.add(
      FeedItem(
        icon: Icons.star_outline_rounded,
        tone: FeedTone.tertiary,
        title: l.examCountdown(l.examType(e.type)),
        subtitle: '${e.course.title} • ${e.exam.classroom}',
        trailing: remainingLabel(l, now, e.exam.examDate),
        sortKey: e.exam.examDate,
        courseId: e.course.id,
        kind: AgendaKind.exam,
      ),
    );
  }

  for (final ev in snapshot.events) {
    final days = dateOnly(ev.eventDate).difference(today).inDays;
    if (!ev.hasReminder || ev.eventDate.isBefore(now) || days > 3) continue;
    items.add(
      FeedItem(
        icon: categoryIcon(EventCategory.parse(ev.category)),
        tone: FeedTone.primary,
        title: l.eventUpcoming,
        subtitle: '${ev.title} • ${fmt.time(ev.eventDate)}',
        trailing: remainingLabel(l, now, ev.eventDate),
        sortKey: ev.eventDate,
        kind: AgendaKind.event,
        eventId: ev.id,
      ),
    );
  }

  items.sort((a, b) => a.sortKey.compareTo(b.sortKey));

  if (lastBackup != null) {
    final days = today.difference(dateOnly(lastBackup)).inDays;
    if (days <= 7) {
      items.add(
        FeedItem(
          icon: Icons.storage_rounded,
          tone: FeedTone.success,
          title: l.backupDone,
          subtitle: l.backupDoneBody,
          trailing: days == 0 ? fmt.time(lastBackup) : (days == 1 ? l.yesterday : l.daysAgo(days)),
          sortKey: lastBackup,
        ),
      );
    }
  }
  return items;
}
