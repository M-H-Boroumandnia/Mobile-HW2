import 'package:drift/drift.dart';

@DataClassName('Semester')
class Semesters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  RealColumn get gpa => real().nullable()();
  IntColumn get totalCredits => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('Course')
class Courses extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId => integer().references(Semesters, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  TextColumn get code => text()();
  TextColumn get instructor => text()();
  IntColumn get credits => integer().withDefault(const Constant(3))();
  TextColumn get colorHex => text()();
  TextColumn get defaultRoom => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('TimetableSession')
class TimetableSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId => integer().references(Courses, #id, onDelete: KeyAction.cascade)();
  IntColumn get dayOfWeek => integer()();
  TextColumn get startTime => text()();
  TextColumn get endTime => text()();
  TextColumn get classroom => text()();
  BoolColumn get repeatWeekly => boolean().withDefault(const Constant(true))();
}

@DataClassName('Assignment')
class Assignments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId => integer().references(Courses, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get originalDeadline => dateTime()();
  DateTimeColumn get extendedDeadline => dateTime().nullable()();
  TextColumn get extensionReason => text().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('DeadlineExtension')
class DeadlineExtensions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get assignmentId => integer().references(Assignments, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get previousDeadline => dateTime()();
  DateTimeColumn get newDeadline => dateTime()();
  TextColumn get reason => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('ChecklistItem')
class ChecklistItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get assignmentId => integer().references(Assignments, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

@DataClassName('Project')
class Projects extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId => integer().references(Courses, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('ProjectPhase')
class ProjectPhases extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get projectId => integer().references(Projects, #id, onDelete: KeyAction.cascade)();
  IntColumn get phaseNumber => integer()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get deadline => dateTime()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
}

@DataClassName('ProjectTask')
class ProjectTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get phaseId => integer().references(ProjectPhases, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
}

@DataClassName('Exam')
class Exams extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId => integer().references(Courses, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text().nullable()();
  TextColumn get examType => text()();
  DateTimeColumn get examDate => dateTime()();
  TextColumn get classroom => text()();
  TextColumn get seatNumber => text().nullable()();
  TextColumn get topics => text().nullable()();
  IntColumn get prepPercent => integer().withDefault(const Constant(0))();
}

@DataClassName('Event')
class Events extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get category => text()();
  DateTimeColumn get eventDate => dateTime()();
  TextColumn get location => text()();
  BoolColumn get hasReminder => boolean().withDefault(const Constant(false))();
  TextColumn get organizer => text().nullable()();
  TextColumn get posterPath => text().nullable()();
}
