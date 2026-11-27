import 'package:material_ui/material_ui.dart';

import '../core/utils/calendar_system.dart';
import '../data/database/app_database.dart';
import 'enums.dart';

Color parseHexColor(String hex) => Color(int.parse(hex.replaceFirst('#', 'FF'), radix: 16));

String colorToHex(Color color) => '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

extension CourseX on Course {
  Color get color => parseHexColor(colorHex);
}

int minutesOf(String hhmm) {
  final parts = hhmm.split(':');
  return int.parse(parts[0]) * 60 + int.parse(parts[1]);
}

String formatHhmm(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:${(minutes % 60).toString().padLeft(2, '0')}';

class SessionView {
  const SessionView(this.session, this.course);

  final TimetableSession session;
  final Course course;

  int get startMinutes => minutesOf(session.startTime);
  int get endMinutes => minutesOf(session.endTime);

  DateTime startOn(DateTime day) => dateOnly(day).add(Duration(minutes: startMinutes));
  DateTime endOn(DateTime day) => dateOnly(day).add(Duration(minutes: endMinutes));

  bool overlaps(SessionView other) =>
      session.dayOfWeek == other.session.dayOfWeek &&
      startMinutes < other.endMinutes &&
      other.startMinutes < endMinutes;
}

class AssignmentView {
  const AssignmentView({
    required this.assignment,
    required this.course,
    required this.checklist,
    required this.extensions,
  });

  final Assignment assignment;
  final Course course;
  final List<ChecklistItem> checklist;
  final List<DeadlineExtension> extensions;

  DateTime get deadline => assignment.extendedDeadline ?? assignment.originalDeadline;

  int get doneCount => checklist.where((c) => c.isDone).length;

  double get progress {
    if (assignment.isCompleted) return 1;
    if (checklist.isEmpty) return 0;
    return doneCount / checklist.length;
  }

  ActivityStatus statusAt(DateTime now) {
    if (assignment.isCompleted) return ActivityStatus.completed;
    if (now.isAfter(deadline)) return ActivityStatus.overdue;
    if (assignment.extendedDeadline != null) return ActivityStatus.extended;
    if (doneCount > 0) return ActivityStatus.inProgress;
    return ActivityStatus.notStarted;
  }
}

class PhaseView {
  const PhaseView(this.phase, this.tasks);

  final ProjectPhase phase;
  final List<ProjectTask> tasks;

  int get doneCount => tasks.where((t) => t.isCompleted).length;

  double get progress {
    if (phase.isCompleted) return 1;
    if (tasks.isEmpty) return 0;
    return doneCount / tasks.length;
  }

  ActivityStatus statusAt(DateTime now) {
    if (phase.isCompleted) return ActivityStatus.completed;
    if (now.isAfter(phase.deadline)) return ActivityStatus.overdue;
    if (doneCount > 0) return ActivityStatus.inProgress;
    return ActivityStatus.notStarted;
  }
}

class ProjectView {
  const ProjectView({required this.project, required this.course, required this.phases});

  final Project project;
  final Course course;
  final List<PhaseView> phases;

  int get completedPhases => phases.where((p) => p.phase.isCompleted).length;

  double get progress {
    if (phases.isEmpty) return 0;
    return phases.fold<double>(0, (sum, p) => sum + p.progress) / phases.length;
  }

  PhaseView? get currentPhase {
    for (final p in phases) {
      if (!p.phase.isCompleted) return p;
    }
    return null;
  }

  ActivityStatus statusAt(DateTime now) {
    if (phases.isNotEmpty && completedPhases == phases.length) return ActivityStatus.completed;
    final current = currentPhase;
    if (current != null && now.isAfter(current.phase.deadline)) return ActivityStatus.overdue;
    if (progress > 0) return ActivityStatus.inProgress;
    return ActivityStatus.notStarted;
  }
}

class ExamView {
  const ExamView(this.exam, this.course);

  final Exam exam;
  final Course course;

  ExamType get type => ExamType.parse(exam.examType);

  bool isPast(DateTime now) => exam.examDate.isBefore(now);
}

class CourseView {
  const CourseView({
    required this.course,
    required this.sessions,
    required this.assignments,
    required this.projects,
    required this.exams,
  });

  final Course course;
  final List<SessionView> sessions;
  final List<AssignmentView> assignments;
  final List<ProjectView> projects;
  final List<ExamView> exams;

  List<AssignmentView> get activeAssignments => assignments.where((a) => !a.assignment.isCompleted).toList();

  bool meetsOn(int dayOfWeek) => sessions.any((s) => s.session.dayOfWeek == dayOfWeek);
}

class AgendaItem {
  const AgendaItem({
    required this.kind,
    required this.title,
    required this.time,
    required this.color,
    this.subtitle,
    this.course,
    this.targetId,
  });

  final AgendaKind kind;
  final String title;
  final String? subtitle;
  final DateTime time;
  final Color color;
  final Course? course;
  final int? targetId;
}
