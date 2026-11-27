import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/calendar_system.dart';
import '../../domain/academic_snapshot.dart';
import '../../domain/enums.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/labels.dart';

class AgendaFilter {
  const AgendaFilter({this.kind, this.courseId});

  final AgendaKind? kind;
  final int? courseId;

  bool accepts(AgendaItem item) =>
      (kind == null || item.kind == kind) && (courseId == null || item.course?.id == courseId);
}

List<AgendaItem> agendaForDay(
  AcademicSnapshot snapshot,
  DateTime day,
  AppLocalizations l,
  AppColors colors, {
  AgendaFilter filter = const AgendaFilter(),
}) {
  final items = <AgendaItem>[];
  final semester = snapshot.activeSemester;
  final inSemester =
      semester != null && !day.isBefore(dateOnly(semester.startDate)) && !day.isAfter(dateOnly(semester.endDate));

  if (inSemester) {
    for (final s in snapshot.sessionsOn(Weekdays.fromDateTime(day))) {
      items.add(
        AgendaItem(
          kind: AgendaKind.classSession,
          title: l.classTitle(s.course.title),
          subtitle: s.session.classroom,
          time: s.startOn(day),
          color: colors.accent(s.course.color),
          course: s.course,
        ),
      );
    }
  }
  for (final a in snapshot.assignments) {
    if (!isSameDay(a.deadline, day)) continue;
    items.add(
      AgendaItem(
        kind: AgendaKind.assignment,
        title: l.deadlineTitle(a.assignment.title),
        subtitle: a.course.title,
        time: a.deadline,
        color: colors.kindColor(AgendaKind.assignment),
        course: a.course,
        targetId: a.assignment.id,
      ),
    );
  }
  for (final e in snapshot.exams) {
    if (!isSameDay(e.exam.examDate, day)) continue;
    items.add(
      AgendaItem(
        kind: AgendaKind.exam,
        title: e.exam.title ?? l.examTitle(l.examType(e.type), e.course.title),
        subtitle: e.exam.classroom,
        time: e.exam.examDate,
        color: colors.kindColor(AgendaKind.exam),
        course: e.course,
        targetId: e.exam.id,
      ),
    );
  }
  for (final p in snapshot.projects) {
    for (final ph in p.phases) {
      if (!isSameDay(ph.phase.deadline, day)) continue;
      items.add(
        AgendaItem(
          kind: AgendaKind.projectPhase,
          title: ph.phase.title,
          subtitle: p.project.title,
          time: ph.phase.deadline,
          color: colors.kindColor(AgendaKind.projectPhase),
          course: p.course,
          targetId: ph.phase.id,
        ),
      );
    }
  }
  for (final ev in snapshot.events) {
    if (!isSameDay(ev.eventDate, day)) continue;
    items.add(
      AgendaItem(
        kind: AgendaKind.event,
        title: ev.title,
        subtitle: ev.location,
        time: ev.eventDate,
        color: colors.kindColor(AgendaKind.event),
        targetId: ev.id,
      ),
    );
  }
  items.retainWhere(filter.accepts);
  items.sort((a, b) => a.time.compareTo(b.time));
  return items;
}

Map<DateTime, List<Color>> agendaMarkers(
  AcademicSnapshot snapshot,
  List<DateTime> days,
  AppLocalizations l,
  AppColors colors,
  AgendaFilter filter,
) {
  return {
    for (final d in days)
      d: agendaForDay(
        snapshot,
        d,
        l,
        colors,
        filter: filter,
      ).map((i) => i.kind == AgendaKind.classSession ? colors.tokens.primary : i.color).toSet().toList(),
  };
}
