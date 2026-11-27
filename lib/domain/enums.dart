enum ActivityStatus { notStarted, inProgress, completed, overdue, extended }

enum ExamType {
  midterm,
  finalExam,
  quiz;

  String get key => switch (this) {
    ExamType.midterm => 'midterm',
    ExamType.finalExam => 'final',
    ExamType.quiz => 'quiz',
  };

  static ExamType parse(String value) =>
      ExamType.values.firstWhere((t) => t.key == value, orElse: () => ExamType.midterm);
}

enum EventCategory {
  academic,
  workshop,
  seminar,
  cultural,
  sports,
  personal,
  other;

  static EventCategory parse(String value) =>
      EventCategory.values.firstWhere((c) => c.name == value, orElse: () => EventCategory.other);
}

enum AgendaKind { classSession, assignment, exam, projectPhase, event }
