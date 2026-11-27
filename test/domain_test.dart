import 'package:campuslife/core/utils/calendar_system.dart';
import 'package:campuslife/core/utils/formatters.dart';
import 'package:campuslife/data/database/app_database.dart';
import 'package:campuslife/domain/enums.dart';
import 'package:campuslife/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';

final _course = Course(
  id: 1,
  semesterId: 1,
  title: 'Data Structures',
  code: 'CE204',
  instructor: 'Dr. Mohammadi',
  credits: 3,
  colorHex: '#2563EB',
  createdAt: DateTime(2026, 9, 1),
);

AssignmentView _assignment({
  required DateTime deadline,
  DateTime? extended,
  bool completed = false,
  List<bool> checklist = const [],
}) {
  return AssignmentView(
    assignment: Assignment(
      id: 1,
      courseId: 1,
      title: 'AVL',
      originalDeadline: deadline,
      extendedDeadline: extended,
      isCompleted: completed,
      createdAt: DateTime(2026, 9, 1),
    ),
    course: _course,
    checklist: [
      for (final (i, done) in checklist.indexed)
        ChecklistItem(id: i, assignmentId: 1, title: 'Q$i', isDone: done, sortOrder: i),
    ],
    extensions: const [],
  );
}

void main() {
  final now = DateTime(2026, 11, 26, 12);

  group('assignment status', () {
    test('completed wins even after the deadline', () {
      final a = _assignment(deadline: now.subtract(const Duration(days: 3)), completed: true);
      expect(a.statusAt(now), ActivityStatus.completed);
    });

    test('overdue when the effective deadline has passed', () {
      final a = _assignment(deadline: now.subtract(const Duration(hours: 1)));
      expect(a.statusAt(now), ActivityStatus.overdue);
    });

    test('extended deadline is the effective one', () {
      final a = _assignment(
        deadline: now.subtract(const Duration(days: 1)),
        extended: now.add(const Duration(days: 2)),
      );
      expect(a.statusAt(now), ActivityStatus.extended);
      expect(a.deadline, now.add(const Duration(days: 2)));
    });

    test('in progress when some checklist items are done', () {
      final a = _assignment(deadline: now.add(const Duration(days: 2)), checklist: [true, false]);
      expect(a.statusAt(now), ActivityStatus.inProgress);
      expect(a.progress, 0.5);
    });

    test('not started when nothing is checked', () {
      final a = _assignment(deadline: now.add(const Duration(days: 2)), checklist: [false, false]);
      expect(a.statusAt(now), ActivityStatus.notStarted);
    });
  });

  group('calendar helpers', () {
    test('weekdays use Saturday = 1 and Friday = 7', () {
      expect(Weekdays.fromDateTime(DateTime(2026, 11, 28)), 1);
      expect(Weekdays.fromDateTime(DateTime(2026, 11, 26)), 6);
      expect(Weekdays.fromDateTime(DateTime(2026, 11, 27)), 7);
    });

    test('ordered week starts on the requested day', () {
      expect(Weekdays.ordered(3), [3, 4, 5, 6, 7, 1, 2]);
    });

    test('Jalali month boundaries', () {
      const calendar = JalaliCalendar();
      final start = calendar.monthStart(DateTime(2026, 11, 26));
      expect(start, DateTime(2026, 11, 22));
      expect(calendar.monthLength(start), 30);
      expect(calendar.monthName(start), 'آذر');
    });
  });

  group('formatter', () {
    test('Persian digits and Jalali full date', () {
      final fmt = AppFormatter('fa');
      expect(fmt.digits('08:30'), '۰۸:۳۰');
      expect(fmt.fullDate(DateTime(2026, 11, 26)), 'پنج‌شنبه ۵ آذر ۱۴۰۵');
    });

    test('English keeps Latin digits and Gregorian dates', () {
      final fmt = AppFormatter('en');
      expect(fmt.digits('08:30'), '08:30');
      expect(fmt.dayMonth(DateTime(2026, 11, 26)), 'Nov 26');
    });
  });

  test('hex colors round-trip', () {
    expect(colorToHex(parseHexColor('#0D9488')), '#0D9488');
  });
}
