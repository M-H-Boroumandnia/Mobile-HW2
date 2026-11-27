import 'package:drift/drift.dart';

import '../../domain/academic_snapshot.dart';
import '../../domain/models.dart';
import '../database/app_database.dart';

class ChecklistDraft {
  const ChecklistDraft({this.id, required this.title, this.isDone = false});

  final int? id;
  final String title;
  final bool isDone;
}

class PhaseDraft {
  const PhaseDraft({this.id, required this.title, required this.deadline, this.isCompleted = false});

  final int? id;
  final String title;
  final DateTime deadline;
  final bool isCompleted;
}

class AcademicRepository {
  AcademicRepository(this._db);

  final AppDatabase _db;

  Stream<AcademicSnapshot> watchSnapshot() async* {
    yield await loadSnapshot();
    await for (final _ in _db.watchAnyChange()) {
      yield await loadSnapshot();
    }
  }

  Future<AcademicSnapshot> loadSnapshot() => _db.transaction(() async {
    return AcademicSnapshot(
      semesters: await _db.select(_db.semesters).get(),
      courses: await _db.select(_db.courses).get(),
      sessions: await _db.select(_db.timetableSessions).get(),
      assignments: await _db.select(_db.assignments).get(),
      checklist: await _db.select(_db.checklistItems).get(),
      extensions: await _db.select(_db.deadlineExtensions).get(),
      projects: await _db.select(_db.projects).get(),
      phases: await _db.select(_db.projectPhases).get(),
      tasks: await _db.select(_db.projectTasks).get(),
      exams: await _db.select(_db.exams).get(),
      events: await _db.select(_db.events).get(),
    );
  });

  Future<int> createSemester({required String title, required DateTime start, required DateTime end}) {
    return _db.into(_db.semesters).insert(SemestersCompanion.insert(title: title, startDate: start, endDate: end));
  }

  Future<void> updateSemester(Semester semester) => _db.update(_db.semesters).replace(semester);

  Future<void> archiveSemester(int semesterId, {double? gpa}) async {
    final credits = await _creditsOf(semesterId);
    await (_db.update(_db.semesters)..where((s) => s.id.equals(semesterId))).write(
      SemestersCompanion(isArchived: const Value(true), gpa: Value(gpa), totalCredits: Value(credits)),
    );
  }

  Future<int> archiveAndStartNew({
    required int activeId,
    double? gpa,
    required String title,
    required DateTime start,
    required DateTime end,
  }) {
    return _db.transaction(() async {
      await archiveSemester(activeId, gpa: gpa);
      return createSemester(title: title, start: start, end: end);
    });
  }

  Future<void> deleteSemester(int id) => (_db.delete(_db.semesters)..where((s) => s.id.equals(id))).go();

  Future<int> _creditsOf(int semesterId) async {
    final rows = await (_db.select(_db.courses)..where((c) => c.semesterId.equals(semesterId))).get();
    return rows.fold<int>(0, (sum, c) => sum + c.credits);
  }

  Future<int> saveCourse(CoursesCompanion course) => _db.into(_db.courses).insertOnConflictUpdate(course);

  Future<void> deleteCourse(int id) => (_db.delete(_db.courses)..where((c) => c.id.equals(id))).go();

  Future<int> saveSession(TimetableSessionsCompanion session) =>
      _db.into(_db.timetableSessions).insertOnConflictUpdate(session);

  Future<void> deleteSession(int id) => (_db.delete(_db.timetableSessions)..where((s) => s.id.equals(id))).go();

  Future<int> saveAssignment(AssignmentsCompanion assignment, List<ChecklistDraft> checklist) {
    return _db.transaction(() async {
      final id = await _db.into(_db.assignments).insertOnConflictUpdate(assignment);
      final assignmentId = assignment.id.present ? assignment.id.value : id;
      final keepIds = checklist.map((c) => c.id).whereType<int>().toList();
      await (_db.delete(
        _db.checklistItems,
      )..where((c) => c.assignmentId.equals(assignmentId) & c.id.isNotIn(keepIds))).go();
      for (final (index, item) in checklist.indexed) {
        await _db
            .into(_db.checklistItems)
            .insertOnConflictUpdate(
              ChecklistItemsCompanion(
                id: item.id == null ? const Value.absent() : Value(item.id!),
                assignmentId: Value(assignmentId),
                title: Value(item.title),
                isDone: Value(item.isDone),
                sortOrder: Value(index),
              ),
            );
      }
      return assignmentId;
    });
  }

  Future<void> deleteAssignment(int id) => (_db.delete(_db.assignments)..where((a) => a.id.equals(id))).go();

  Future<void> setAssignmentCompleted(int id, bool completed) => (_db.update(
    _db.assignments,
  )..where((a) => a.id.equals(id))).write(AssignmentsCompanion(isCompleted: Value(completed)));

  Future<void> toggleChecklistItem(ChecklistItem item) => (_db.update(
    _db.checklistItems,
  )..where((c) => c.id.equals(item.id))).write(ChecklistItemsCompanion(isDone: Value(!item.isDone)));

  Future<void> extendDeadline(AssignmentView view, DateTime newDeadline, String? reason) {
    return _db.transaction(() async {
      await _db
          .into(_db.deadlineExtensions)
          .insert(
            DeadlineExtensionsCompanion.insert(
              assignmentId: view.assignment.id,
              previousDeadline: view.deadline,
              newDeadline: newDeadline,
              reason: Value(reason),
            ),
          );
      await (_db.update(_db.assignments)..where((a) => a.id.equals(view.assignment.id))).write(
        AssignmentsCompanion(extendedDeadline: Value(newDeadline), extensionReason: Value(reason)),
      );
    });
  }

  Future<int> saveProject(ProjectsCompanion project, List<PhaseDraft> phases) {
    return _db.transaction(() async {
      final id = await _db.into(_db.projects).insertOnConflictUpdate(project);
      final projectId = project.id.present ? project.id.value : id;
      final keepIds = phases.map((p) => p.id).whereType<int>().toList();
      await (_db.delete(_db.projectPhases)..where((p) => p.projectId.equals(projectId) & p.id.isNotIn(keepIds))).go();
      for (final (index, phase) in phases.indexed) {
        await _db
            .into(_db.projectPhases)
            .insertOnConflictUpdate(
              ProjectPhasesCompanion(
                id: phase.id == null ? const Value.absent() : Value(phase.id!),
                projectId: Value(projectId),
                phaseNumber: Value(index + 1),
                title: Value(phase.title),
                deadline: Value(phase.deadline),
                isCompleted: Value(phase.isCompleted),
              ),
            );
      }
      return projectId;
    });
  }

  Future<void> deleteProject(int id) => (_db.delete(_db.projects)..where((p) => p.id.equals(id))).go();

  Future<void> setPhaseCompleted(int phaseId, bool completed) => (_db.update(
    _db.projectPhases,
  )..where((p) => p.id.equals(phaseId))).write(ProjectPhasesCompanion(isCompleted: Value(completed)));

  Future<void> addTask(int phaseId, String title) =>
      _db.into(_db.projectTasks).insert(ProjectTasksCompanion.insert(phaseId: phaseId, title: title));

  Future<void> toggleTask(ProjectTask task) => (_db.update(
    _db.projectTasks,
  )..where((t) => t.id.equals(task.id))).write(ProjectTasksCompanion(isCompleted: Value(!task.isCompleted)));

  Future<void> deleteTask(int id) => (_db.delete(_db.projectTasks)..where((t) => t.id.equals(id))).go();

  Future<int> saveExam(ExamsCompanion exam) => _db.into(_db.exams).insertOnConflictUpdate(exam);

  Future<void> deleteExam(int id) => (_db.delete(_db.exams)..where((e) => e.id.equals(id))).go();

  Future<void> setExamPrep(int id, int percent) => (_db.update(
    _db.exams,
  )..where((e) => e.id.equals(id))).write(ExamsCompanion(prepPercent: Value(percent.clamp(0, 100))));

  Future<int> saveEvent(EventsCompanion event) => _db.into(_db.events).insertOnConflictUpdate(event);

  Future<void> deleteEvent(int id) => (_db.delete(_db.events)..where((e) => e.id.equals(id))).go();

  Future<void> setEventReminder(int id, bool enabled) =>
      (_db.update(_db.events)..where((e) => e.id.equals(id))).write(EventsCompanion(hasReminder: Value(enabled)));
}
