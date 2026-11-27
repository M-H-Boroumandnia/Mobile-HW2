import 'dart:convert';

import 'package:drift/drift.dart';

import '../../domain/academic_snapshot.dart';
import '../database/app_database.dart';
import '../repositories/academic_repository.dart';

class BackupFormatException implements Exception {
  const BackupFormatException();
}

class BackupStats {
  const BackupStats({required this.courses, required this.assignments, required this.records});

  final int courses;
  final int assignments;
  final int records;
}

class BackupService {
  BackupService(this._db, this._repository);

  static const appId = 'CampusLife';
  static const formatVersion = '1.0.0';

  final AppDatabase _db;
  final AcademicRepository _repository;

  Future<String> exportJson() async {
    final snapshot = await _repository.loadSnapshot();
    final payload = {
      'app': appId,
      'version': formatVersion,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'semesters': [for (final s in snapshot.semesters) _semester(snapshot, s)],
      'events': [
        for (final e in snapshot.events)
          {
            'title': e.title,
            'description': e.description,
            'category': e.category,
            'eventDate': e.eventDate.millisecondsSinceEpoch,
            'location': e.location,
            'hasReminder': e.hasReminder,
            'organizer': e.organizer,
            'posterPath': e.posterPath,
          },
      ],
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Map<String, Object?> _semester(AcademicSnapshot snapshot, Semester s) => {
    'id': s.id,
    'title': s.title,
    'startDate': s.startDate.millisecondsSinceEpoch,
    'endDate': s.endDate.millisecondsSinceEpoch,
    'isArchived': s.isArchived,
    'gpa': s.gpa,
    'totalCredits': s.totalCredits,
    'courses': [
      for (final cv in snapshot.coursesOf(s.id))
        {
          'id': cv.course.id,
          'title': cv.course.title,
          'code': cv.course.code,
          'instructor': cv.course.instructor,
          'credits': cv.course.credits,
          'colorHex': cv.course.colorHex,
          'defaultRoom': cv.course.defaultRoom,
          'sessions': [
            for (final sv in cv.sessions)
              {
                'dayOfWeek': sv.session.dayOfWeek,
                'startTime': sv.session.startTime,
                'endTime': sv.session.endTime,
                'classroom': sv.session.classroom,
                'repeatWeekly': sv.session.repeatWeekly,
              },
          ],
          'assignments': [
            for (final av in cv.assignments)
              {
                'title': av.assignment.title,
                'description': av.assignment.description,
                'originalDeadline': av.assignment.originalDeadline.millisecondsSinceEpoch,
                'extendedDeadline': av.assignment.extendedDeadline?.millisecondsSinceEpoch,
                'extensionReason': av.assignment.extensionReason,
                'isCompleted': av.assignment.isCompleted,
                'checklist': [
                  for (final c in av.checklist) {'title': c.title, 'isDone': c.isDone},
                ],
                'extensions': [
                  for (final x in av.extensions)
                    {
                      'previousDeadline': x.previousDeadline.millisecondsSinceEpoch,
                      'newDeadline': x.newDeadline.millisecondsSinceEpoch,
                      'reason': x.reason,
                      'createdAt': x.createdAt.millisecondsSinceEpoch,
                    },
                ],
              },
          ],
          'projects': [
            for (final pv in cv.projects)
              {
                'title': pv.project.title,
                'description': pv.project.description,
                'phases': [
                  for (final ph in pv.phases)
                    {
                      'phaseNumber': ph.phase.phaseNumber,
                      'title': ph.phase.title,
                      'description': ph.phase.description,
                      'deadline': ph.phase.deadline.millisecondsSinceEpoch,
                      'isCompleted': ph.phase.isCompleted,
                      'tasks': [
                        for (final t in ph.tasks) {'title': t.title, 'isCompleted': t.isCompleted},
                      ],
                    },
                ],
              },
          ],
          'exams': [
            for (final ev in cv.exams)
              {
                'title': ev.exam.title,
                'examType': ev.exam.examType,
                'examDate': ev.exam.examDate.millisecondsSinceEpoch,
                'classroom': ev.exam.classroom,
                'seatNumber': ev.exam.seatNumber,
                'topics': ev.exam.topics,
                'prepPercent': ev.exam.prepPercent,
              },
          ],
        },
    ],
  };

  Future<BackupStats> importJson(String source) async {
    final Object? decoded;
    try {
      decoded = jsonDecode(source);
    } on FormatException {
      throw const BackupFormatException();
    }
    if (decoded is! Map<String, Object?> || decoded['app'] != appId || decoded['semesters'] is! List) {
      throw const BackupFormatException();
    }
    final payload = decoded;
    var courses = 0;
    var assignments = 0;
    var records = 0;
    try {
      await _db.transaction(() async {
        await _db.clearAll();
        for (final s in _list(payload['semesters'])) {
          final semesterId = await _db
              .into(_db.semesters)
              .insert(
                SemestersCompanion.insert(
                  title: s['title'] as String,
                  startDate: _date(s['startDate']),
                  endDate: _date(s['endDate']),
                  isArchived: Value(s['isArchived'] as bool? ?? false),
                  gpa: Value((s['gpa'] as num?)?.toDouble()),
                  totalCredits: Value(s['totalCredits'] as int? ?? 0),
                ),
              );
          records++;
          for (final c in _list(s['courses'])) {
            final courseId = await _db
                .into(_db.courses)
                .insert(
                  CoursesCompanion.insert(
                    semesterId: semesterId,
                    title: c['title'] as String,
                    code: c['code'] as String? ?? '',
                    instructor: c['instructor'] as String? ?? '',
                    credits: Value(c['credits'] as int? ?? 3),
                    colorHex: c['colorHex'] as String? ?? '#2563EB',
                    defaultRoom: Value(c['defaultRoom'] as String?),
                  ),
                );
            courses++;
            records++;
            for (final ss in _list(c['sessions'])) {
              await _db
                  .into(_db.timetableSessions)
                  .insert(
                    TimetableSessionsCompanion.insert(
                      courseId: courseId,
                      dayOfWeek: ss['dayOfWeek'] as int,
                      startTime: ss['startTime'] as String,
                      endTime: ss['endTime'] as String,
                      classroom: ss['classroom'] as String? ?? '',
                      repeatWeekly: Value(ss['repeatWeekly'] as bool? ?? true),
                    ),
                  );
              records++;
            }
            for (final a in _list(c['assignments'])) {
              final assignmentId = await _db
                  .into(_db.assignments)
                  .insert(
                    AssignmentsCompanion.insert(
                      courseId: courseId,
                      title: a['title'] as String,
                      description: Value(a['description'] as String?),
                      originalDeadline: _date(a['originalDeadline']),
                      extendedDeadline: Value(a['extendedDeadline'] == null ? null : _date(a['extendedDeadline'])),
                      extensionReason: Value(a['extensionReason'] as String?),
                      isCompleted: Value(a['isCompleted'] as bool? ?? false),
                    ),
                  );
              assignments++;
              records++;
              for (final (i, item) in _list(a['checklist']).indexed) {
                await _db
                    .into(_db.checklistItems)
                    .insert(
                      ChecklistItemsCompanion.insert(
                        assignmentId: assignmentId,
                        title: item['title'] as String,
                        isDone: Value(item['isDone'] as bool? ?? false),
                        sortOrder: Value(i),
                      ),
                    );
                records++;
              }
              for (final x in _list(a['extensions'])) {
                await _db
                    .into(_db.deadlineExtensions)
                    .insert(
                      DeadlineExtensionsCompanion.insert(
                        assignmentId: assignmentId,
                        previousDeadline: _date(x['previousDeadline']),
                        newDeadline: _date(x['newDeadline']),
                        reason: Value(x['reason'] as String?),
                        createdAt: x['createdAt'] == null ? const Value.absent() : Value(_date(x['createdAt'])),
                      ),
                    );
                records++;
              }
            }
            for (final p in _list(c['projects'])) {
              final projectId = await _db
                  .into(_db.projects)
                  .insert(
                    ProjectsCompanion.insert(
                      courseId: courseId,
                      title: p['title'] as String,
                      description: Value(p['description'] as String?),
                    ),
                  );
              records++;
              for (final ph in _list(p['phases'])) {
                final phaseId = await _db
                    .into(_db.projectPhases)
                    .insert(
                      ProjectPhasesCompanion.insert(
                        projectId: projectId,
                        phaseNumber: ph['phaseNumber'] as int? ?? 1,
                        title: ph['title'] as String,
                        description: Value(ph['description'] as String?),
                        deadline: _date(ph['deadline']),
                        isCompleted: Value(ph['isCompleted'] as bool? ?? false),
                      ),
                    );
                records++;
                for (final t in _list(ph['tasks'])) {
                  await _db
                      .into(_db.projectTasks)
                      .insert(
                        ProjectTasksCompanion.insert(
                          phaseId: phaseId,
                          title: t['title'] as String,
                          isCompleted: Value(t['isCompleted'] as bool? ?? false),
                        ),
                      );
                  records++;
                }
              }
            }
            for (final e in _list(c['exams'])) {
              await _db
                  .into(_db.exams)
                  .insert(
                    ExamsCompanion.insert(
                      courseId: courseId,
                      title: Value(e['title'] as String?),
                      examType: e['examType'] as String? ?? 'midterm',
                      examDate: _date(e['examDate']),
                      classroom: e['classroom'] as String? ?? '',
                      seatNumber: Value(e['seatNumber'] as String?),
                      topics: Value(e['topics'] as String?),
                      prepPercent: Value(e['prepPercent'] as int? ?? 0),
                    ),
                  );
              records++;
            }
          }
        }
        for (final e in _list(payload['events'])) {
          await _db
              .into(_db.events)
              .insert(
                EventsCompanion.insert(
                  title: e['title'] as String,
                  description: Value(e['description'] as String?),
                  category: e['category'] as String? ?? 'other',
                  eventDate: _date(e['eventDate']),
                  location: e['location'] as String? ?? '',
                  hasReminder: Value(e['hasReminder'] as bool? ?? false),
                  organizer: Value(e['organizer'] as String?),
                  posterPath: Value(e['posterPath'] as String?),
                ),
              );
          records++;
        }
      });
    } on TypeError {
      throw const BackupFormatException();
    }
    return BackupStats(courses: courses, assignments: assignments, records: records);
  }

  static List<Map<String, Object?>> _list(Object? value) =>
      value is List ? value.whereType<Map<String, Object?>>().toList() : const [];

  static DateTime _date(Object? value) => switch (value) {
    final int ms => DateTime.fromMillisecondsSinceEpoch(ms),
    final String iso => DateTime.parse(iso),
    _ => throw const BackupFormatException(),
  };
}
