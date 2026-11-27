import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_tokens.dart';
import '../domain/enums.dart';
import '../l10n/app_localizations.dart';

extension StatusLabels on AppLocalizations {
  String status(ActivityStatus s) => switch (s) {
    ActivityStatus.notStarted => statusNotStarted,
    ActivityStatus.inProgress => statusInProgress,
    ActivityStatus.completed => statusCompleted,
    ActivityStatus.overdue => statusOverdue,
    ActivityStatus.extended => statusExtended,
  };

  String examType(ExamType t) => switch (t) {
    ExamType.midterm => examTypeMidterm,
    ExamType.finalExam => examTypeFinal,
    ExamType.quiz => examTypeQuiz,
  };

  String category(EventCategory c) => switch (c) {
    EventCategory.academic => categoryAcademic,
    EventCategory.workshop => categoryWorkshop,
    EventCategory.seminar => categorySeminar,
    EventCategory.cultural => categoryCultural,
    EventCategory.sports => categorySports,
    EventCategory.personal => categoryPersonal,
    EventCategory.other => categoryOther,
  };

  String agendaKind(AgendaKind k) => switch (k) {
    AgendaKind.classSession => kindClass,
    AgendaKind.assignment => kindAssignment,
    AgendaKind.exam => kindExam,
    AgendaKind.projectPhase => kindProject,
    AgendaKind.event => kindEvent,
  };
}

extension StatusTones on AppColors {
  StatusTone tone(ActivityStatus s) => switch (s) {
    ActivityStatus.notStarted => notStarted,
    ActivityStatus.inProgress => inProgress,
    ActivityStatus.completed => completed,
    ActivityStatus.overdue => overdue,
    ActivityStatus.extended => extended,
  };

  Color kindColor(AgendaKind k) => switch (k) {
    AgendaKind.classSession => tokens.primary,
    AgendaKind.assignment => accent(AppHues.assignment),
    AgendaKind.exam => tokens.tertiary,
    AgendaKind.projectPhase => tokens.secondary,
    AgendaKind.event => accent(AppHues.event),
  };
}

IconData kindIcon(AgendaKind k) => switch (k) {
  AgendaKind.classSession => Icons.class_outlined,
  AgendaKind.assignment => Icons.assignment_outlined,
  AgendaKind.exam => Icons.star_outline_rounded,
  AgendaKind.projectPhase => Icons.account_tree_outlined,
  AgendaKind.event => Icons.celebration_outlined,
};

IconData categoryIcon(EventCategory c) => switch (c) {
  EventCategory.academic => Icons.school_outlined,
  EventCategory.workshop => Icons.build_outlined,
  EventCategory.seminar => Icons.campaign_outlined,
  EventCategory.cultural => Icons.theater_comedy_outlined,
  EventCategory.sports => Icons.sports_soccer_outlined,
  EventCategory.personal => Icons.person_outline_rounded,
  EventCategory.other => Icons.event_outlined,
};
