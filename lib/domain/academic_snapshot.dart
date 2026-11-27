import '../data/database/app_database.dart';
import 'models.dart';

class AcademicSnapshot {
  AcademicSnapshot({
    required this.semesters,
    required List<Course> courses,
    required List<TimetableSession> sessions,
    required List<Assignment> assignments,
    required List<ChecklistItem> checklist,
    required List<DeadlineExtension> extensions,
    required List<Project> projects,
    required List<ProjectPhase> phases,
    required List<ProjectTask> tasks,
    required List<Exam> exams,
    required this.events,
  }) {
    final courseById = {for (final c in courses) c.id: c};
    final checklistBy = _group(checklist, (c) => c.assignmentId)
      ..updateAll((_, v) => v..sort((a, b) => a.sortOrder.compareTo(b.sortOrder)));
    final extensionsBy = _group(extensions, (e) => e.assignmentId)
      ..updateAll((_, v) => v..sort((a, b) => a.createdAt.compareTo(b.createdAt)));
    final tasksBy = _group(tasks, (t) => t.phaseId);
    final phasesBy = _group(phases, (p) => p.projectId)
      ..updateAll((_, v) => v..sort((a, b) => a.phaseNumber.compareTo(b.phaseNumber)));

    final sessionViews = [
      for (final s in sessions)
        if (courseById[s.courseId] case final c?) SessionView(s, c),
    ]..sort((a, b) => a.startMinutes.compareTo(b.startMinutes));

    final assignmentViews = [
      for (final a in assignments)
        if (courseById[a.courseId] case final c?)
          AssignmentView(
            assignment: a,
            course: c,
            checklist: checklistBy[a.id] ?? const [],
            extensions: extensionsBy[a.id] ?? const [],
          ),
    ]..sort((a, b) => a.deadline.compareTo(b.deadline));

    final projectViews = [
      for (final p in projects)
        if (courseById[p.courseId] case final c?)
          ProjectView(
            project: p,
            course: c,
            phases: [
              for (final ph in phasesBy[p.id] ?? const <ProjectPhase>[]) PhaseView(ph, tasksBy[ph.id] ?? const []),
            ],
          ),
    ];

    final examViews = [
      for (final e in exams)
        if (courseById[e.courseId] case final c?) ExamView(e, c),
    ]..sort((a, b) => a.exam.examDate.compareTo(b.exam.examDate));

    final sortedCourses = [...courses]..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    _courseViews = {
      for (final c in sortedCourses)
        c.id: CourseView(
          course: c,
          sessions: sessionViews.where((s) => s.course.id == c.id).toList(),
          assignments: assignmentViews.where((a) => a.course.id == c.id).toList(),
          projects: projectViews.where((p) => p.course.id == c.id).toList(),
          exams: examViews.where((e) => e.course.id == c.id).toList(),
        ),
    };
    events.sort((a, b) => a.eventDate.compareTo(b.eventDate));
  }

  final List<Semester> semesters;
  final List<Event> events;
  late final Map<int, CourseView> _courseViews;

  static Map<K, List<V>> _group<K, V>(Iterable<V> items, K Function(V) key) {
    final map = <K, List<V>>{};
    for (final item in items) {
      map.putIfAbsent(key(item), () => []).add(item);
    }
    return map;
  }

  Semester? get activeSemester {
    for (final s in semesters) {
      if (!s.isArchived) return s;
    }
    return null;
  }

  List<Semester> get archivedSemesters =>
      semesters.where((s) => s.isArchived).toList()..sort((a, b) => b.startDate.compareTo(a.startDate));

  List<CourseView> coursesOf(int semesterId) =>
      _courseViews.values.where((c) => c.course.semesterId == semesterId).toList();

  List<CourseView> get courses {
    final active = activeSemester;
    return active == null ? const [] : coursesOf(active.id);
  }

  CourseView? course(int id) => _courseViews[id];

  bool get isEmpty => courses.isEmpty && events.isEmpty;

  List<SessionView> get sessions =>
      [for (final c in courses) ...c.sessions]..sort((a, b) => a.startMinutes.compareTo(b.startMinutes));

  List<SessionView> sessionsOn(int dayOfWeek) => sessions.where((s) => s.session.dayOfWeek == dayOfWeek).toList();

  List<AssignmentView> get assignments =>
      [for (final c in courses) ...c.assignments]..sort((a, b) => a.deadline.compareTo(b.deadline));

  List<ProjectView> get projects => [for (final c in courses) ...c.projects];

  List<ExamView> get exams =>
      [for (final c in courses) ...c.exams]..sort((a, b) => a.exam.examDate.compareTo(b.exam.examDate));

  int get activeCredits => courses.fold(0, (sum, c) => sum + c.course.credits);

  int creditsOf(int semesterId) => coursesOf(semesterId).fold(0, (sum, c) => sum + c.course.credits);

  double? get cumulativeGpa {
    var weighted = 0.0;
    var credits = 0;
    for (final s in archivedSemesters) {
      final gpa = s.gpa;
      if (gpa == null) continue;
      final w = s.totalCredits > 0 ? s.totalCredits : creditsOf(s.id);
      weighted += gpa * w;
      credits += w;
    }
    return credits == 0 ? null : weighted / credits;
  }
}
