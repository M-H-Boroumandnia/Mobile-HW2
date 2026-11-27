import 'package:drift/drift.dart';

import '../../core/utils/calendar_system.dart';
import '../database/app_database.dart';
import '../settings/app_settings.dart';

class SampleData {
  SampleData(this._db, String languageCode) : _fa = languageCode == 'fa';

  final AppDatabase _db;
  final bool _fa;

  String _t(String fa, String en) => _fa ? fa : en;

  StudentProfile get profile => StudentProfile(
    name: _t('حسین احمدی', 'Hossein Ahmadi'),
    major: _t('مهندسی کامپیوتر', 'Computer Engineering'),
    faculty: _t('دانشکده مهندسی کامپیوتر', 'Faculty of Computer Engineering'),
    studentNumber: '99102345',
    entryYear: _t('۱۳۹۹', '2020'),
  );

  Future<void> insert() async {
    final now = DateTime.now();
    final today = dateOnly(now);
    DateTime at(int dayOffset, int hour, [int minute = 0]) =>
        today.add(Duration(days: dayOffset, hours: hour, minutes: minute));
    final weekday = Weekdays.fromDateTime(now);
    int day(int offset) => (weekday - 1 + offset) % 7 + 1;

    await _db.transaction(() async {
      final past1 = await _semester(_t('نیم‌سال اول ۱۴۰۴-۱۴۰۵', 'Fall 2025'), at(-430, 0), at(-310, 0), 17.90, 17);
      final past2 = await _semester(_t('نیم‌سال دوم ۱۴۰۴-۱۴۰۵', 'Spring 2026'), at(-290, 0), at(-160, 0), 18.20, 20);
      final active = await _db
          .into(_db.semesters)
          .insert(
            SemestersCompanion.insert(
              title: _t('نیم‌سال اول ۱۴۰۵-۱۴۰۶', 'Fall 2026'),
              startDate: at(-65, 0),
              endDate: at(60, 0),
            ),
          );

      await _archivedCourse(past1, _t('برنامه‌سازی پیشرفته', 'Advanced Programming'), 'CE202', '#2563EB', 3);
      await _archivedCourse(past1, _t('ریاضیات گسسته', 'Discrete Mathematics'), 'CE181', '#0D9488', 3);
      await _archivedCourse(past2, _t('معماری کامپیوتر', 'Computer Architecture'), 'CE323', '#7C3AED', 3);
      await _archivedCourse(past2, _t('نظریه زبان‌ها و ماشین‌ها', 'Theory of Computation'), 'CE415', '#D97706', 3);

      final ds = await _course(
        active,
        _t('ساختمان داده‌ها و الگوریتم‌ها', 'Data Structures & Algorithms'),
        'CE204',
        _t('دکتر علیرضا محمدی', 'Dr. Alireza Mohammadi'),
        '#2563EB',
        _t('کلاس ۱۰۲ مهندسی', 'Engineering Hall 102'),
      );
      final os = await _course(
        active,
        _t('سیستم‌های عامل', 'Operating Systems'),
        'CE424',
        _t('دکتر حمید حسینی', 'Dr. Hamid Hosseini'),
        '#0D9488',
        _t('کلاس ۲۰۴ مهندسی', 'Engineering Hall 204'),
      );
      final db = await _course(
        active,
        _t('پایگاه داده‌ها', 'Database Systems'),
        'CE384',
        _t('دکتر زهرا کریمی', 'Dr. Zahra Karimi'),
        '#7C3AED',
        _t('کلاس ۳۰۱', 'Room 301'),
      );
      final net = await _course(
        active,
        _t('شبکه‌های کامپیوتری', 'Computer Networks'),
        'CE443',
        _t('مهندس رضا اکبری', 'Eng. Reza Akbari'),
        '#D97706',
        _t('کلاس ۲۰۵', 'Room 205'),
      );
      final web = await _course(
        active,
        _t('طراحی وب', 'Web Design'),
        'CE419',
        _t('دکتر مریم صادقی', 'Dr. Maryam Sadeghi'),
        '#DB2777',
        _t('سایت ۲', 'Lab 2'),
      );

      await _session(ds, day(0), '08:00', '10:00', _t('کلاس ۱۰۲ مهندسی', 'Engineering Hall 102'));
      await _session(ds, day(2), '08:00', '10:00', _t('کلاس ۱۰۲ مهندسی', 'Engineering Hall 102'));
      await _session(os, day(0), '13:30', '15:30', _t('کلاس ۲۰۴ مهندسی', 'Engineering Hall 204'));
      await _session(os, day(2), '13:30', '15:30', _t('کلاس ۲۰۴ مهندسی', 'Engineering Hall 204'));
      await _session(db, day(1), '10:00', '12:00', _t('کلاس ۳۰۱', 'Room 301'));
      await _session(db, day(3), '10:00', '12:00', _t('کلاس ۳۰۱', 'Room 301'));
      await _session(net, day(1), '14:00', '16:00', _t('کلاس ۲۰۵', 'Room 205'));
      await _session(web, day(4), '08:00', '10:00', _t('سایت ۲', 'Lab 2'));

      final avl = await _assignment(
        ds,
        _t('تمرین ۳: درخت‌های دودویی جستجو و AVL', 'Assignment 3: BST and AVL Trees'),
        _t(
          'پیاده‌سازی عملیات درج، حذف و چرخش در درخت AVL به همراه گزارش تحلیل پیچیدگی.',
          'Implement insertion, deletion and rotations in an AVL tree with a complexity report.',
        ),
        at(-1, 23, 59),
        [
          (_t('سوال ۱: درج و حذف گره در درخت BST', 'Q1: BST insert and delete'), true),
          (_t('سوال ۲: پیمایش‌های پیش‌ترتیب و میان‌ترتیب', 'Q2: Pre-order and in-order traversal'), true),
          (_t('سوال ۳: پیاده‌سازی چرخش‌های چپ و راست AVL', 'Q3: AVL left and right rotations'), false),
        ],
      );
      await _db
          .into(_db.deadlineExtensions)
          .insert(
            DeadlineExtensionsCompanion.insert(
              assignmentId: avl,
              previousDeadline: at(-1, 23, 59),
              newDeadline: at(3, 23, 59),
              reason: Value(
                _t('هماهنگی با استاد جهت تکمیل پیاده‌سازی', 'Agreed with the instructor to finish the implementation'),
              ),
            ),
          );
      await (_db.update(_db.assignments)..where((a) => a.id.equals(avl))).write(
        AssignmentsCompanion(
          extendedDeadline: Value(at(3, 23, 59)),
          extensionReason: Value(
            _t('هماهنگی با استاد جهت تکمیل پیاده‌سازی', 'Agreed with the instructor to finish the implementation'),
          ),
        ),
      );

      await _assignment(ds, _t('تمرین ۲: پشته و صف', 'Assignment 2: Stacks and Queues'), null, at(-12, 23, 59), [
        (_t('سوال ۱: پیاده‌سازی پشته با آرایه', 'Q1: Array-based stack'), true),
        (_t('سوال ۲: صف حلقوی', 'Q2: Circular queue'), true),
      ], completed: true);
      await _assignment(
        os,
        _t('تمرین ۱: زمان‌بندی پردازه‌ها', 'Assignment 1: Process Scheduling'),
        null,
        at(5, 23, 59),
        [
          (_t('شبیه‌سازی الگوریتم FCFS', 'Simulate FCFS'), true),
          (_t('شبیه‌سازی الگوریتم Round Robin', 'Simulate Round Robin'), false),
          (_t('مقایسه زمان انتظار', 'Compare waiting times'), false),
          (_t('نوشتن گزارش', 'Write the report'), false),
        ],
      );
      await _assignment(
        os,
        _t('تمرین ۲: همگام‌سازی و سمافور', 'Assignment 2: Synchronization and Semaphores'),
        null,
        at(12, 23, 59),
        [
          (_t('مسئله تولیدکننده و مصرف‌کننده', 'Producer-consumer problem'), false),
          (_t('مسئله فیلسوف‌های غذاخور', 'Dining philosophers'), false),
        ],
      );
      await _assignment(
        net,
        _t('تمرین ۱: لایه فیزیکی و پیوند داده', 'Assignment 1: Physical and Data Link Layers'),
        null,
        at(-2, 23, 59),
        [(_t('سوالات تشریحی فصل ۲', 'Chapter 2 questions'), true), (_t('شبیه‌سازی CRC', 'CRC simulation'), false)],
      );
      await _assignment(net, _t('تمرین ۲: پروتکل TCP', 'Assignment 2: TCP Protocol'), null, at(6, 23, 59), []);
      await _assignment(web, _t('تمرین ۳: طراحی صفحه فرود', 'Assignment 3: Landing Page Design'), null, at(0, 23, 59), [
        (_t('طراحی ساختار HTML', 'HTML structure'), true),
        (_t('استایل‌دهی واکنش‌گرا', 'Responsive styling'), false),
      ]);

      await _project(
        ds,
        _t('پروژه درخت جستجو', 'Search Tree Project'),
        _t('پیاده‌سازی یک کتابخانه درخت جستجوی متوازن با رابط خط فرمان.', 'A balanced search tree library with a CLI.'),
        [
          (
            _t('فاز ۱: طراحی ساختار درخت جستجو', 'Phase 1: Search tree design'),
            at(4, 23, 59),
            false,
            [(_t('تعریف واسط‌ها', 'Define interfaces'), true), (_t('رسم نمودار کلاس', 'Class diagram'), false)],
          ),
          (
            _t('فاز ۲: پیاده‌سازی و آزمون', 'Phase 2: Implementation and testing'),
            at(20, 23, 59),
            false,
            [
              (_t('پیاده‌سازی عملیات اصلی', 'Core operations'), false),
              (_t('نوشتن آزمون‌های واحد', 'Unit tests'), false),
            ],
          ),
        ],
      );
      await _project(
        db,
        _t('سامانه مدیریت کتابخانه', 'Library Management System'),
        _t('طراحی و پیاده‌سازی پایگاه داده یک کتابخانه دانشگاهی.', 'Design and build a university library database.'),
        [
          (
            _t('فاز ۱: مدل ER', 'Phase 1: ER model'),
            at(-10, 23, 59),
            true,
            [(_t('شناسایی موجودیت‌ها', 'Identify entities'), true)],
          ),
          (
            _t('فاز ۲: نرمال‌سازی و SQL', 'Phase 2: Normalization and SQL'),
            at(8, 23, 59),
            false,
            [(_t('نرمال‌سازی تا 3NF', 'Normalize to 3NF'), true), (_t('نوشتن پرس‌وجوها', 'Write queries'), false)],
          ),
          (_t('فاز ۳: رابط کاربری', 'Phase 3: User interface'), at(25, 23, 59), false, []),
        ],
      );
      await _project(os, _t('طراحی و پیاده‌سازی سیستم فایل', 'File System Implementation'), null, [
        (_t('فاز ۱: ساختار inode', 'Phase 1: Inode structure'), at(14, 23, 59), false, []),
        (_t('فاز ۲: مدیریت دایرکتوری', 'Phase 2: Directory management'), at(35, 23, 59), false, []),
      ]);

      await _exam(
        os,
        'midterm',
        at(5, 10),
        _t('تالار امتحانات شماره ۲', 'Exam Hall 2'),
        '42',
        _t('زمان‌بندی CPU، بن‌بست، همگام‌سازی', 'CPU scheduling, deadlocks, synchronization'),
        40,
      );
      await _exam(
        db,
        'quiz',
        at(2, 10),
        _t('کلاس ۳۰۱', 'Room 301'),
        null,
        _t('جبر رابطه‌ای', 'Relational algebra'),
        70,
      );
      await _exam(
        net,
        'midterm',
        at(15, 14),
        _t('تالار امتحانات شماره ۱', 'Exam Hall 1'),
        null,
        _t('لایه‌های فیزیکی و پیوند داده', 'Physical and data link layers'),
        10,
      );
      await _exam(
        ds,
        'final',
        at(52, 9),
        _t('تالار امتحانات شماره ۲', 'Exam Hall 2'),
        null,
        _t('درخت‌ها، گراف‌ها، مرتب‌سازی', 'Trees, graphs, sorting'),
        0,
      );

      await _event(
        _t('سمینار هوش مصنوعی در آموزش', 'AI in Education Seminar'),
        'seminar',
        at(3, 16),
        _t('آمفی‌تئاتر مرکزی', 'Central Amphitheater'),
        _t('انجمن علمی کامپیوتر', 'CE Scientific Association'),
        true,
        _t('ارائه دستاوردهای اخیر هوش مصنوعی در آموزش عالی.', 'Recent advances of AI in higher education.'),
      );
      await _event(
        _t('کارگاه گیت و گیت‌هاب', 'Git and GitHub Workshop'),
        'workshop',
        at(7, 14),
        _t('سایت ۱ دانشکده', 'Faculty Lab 1'),
        _t('انجمن علمی کامپیوتر', 'CE Scientific Association'),
        true,
        null,
      );
      await _event(
        _t('مسابقه فوتسال بین دانشکده‌ای', 'Inter-faculty Futsal Match'),
        'sports',
        at(9, 17),
        _t('سالن ورزشی شهید رجایی', 'Rajaei Sports Hall'),
        null,
        false,
        null,
      );
      await _event(
        _t('جلسه با استاد راهنما', 'Meeting with advisor'),
        'personal',
        at(1, 11),
        _t('دفتر دکتر محمدی', "Dr. Mohammadi's office"),
        null,
        true,
        null,
      );
    });
  }

  Future<int> _semester(String title, DateTime start, DateTime end, double gpa, int credits) {
    return _db
        .into(_db.semesters)
        .insert(
          SemestersCompanion.insert(
            title: title,
            startDate: start,
            endDate: end,
            isArchived: const Value(true),
            gpa: Value(gpa),
            totalCredits: Value(credits),
          ),
        );
  }

  Future<int> _archivedCourse(int semesterId, String title, String code, String color, int credits) {
    return _db
        .into(_db.courses)
        .insert(
          CoursesCompanion.insert(
            semesterId: semesterId,
            title: title,
            code: code,
            instructor: _t('دکتر رضایی', 'Dr. Rezaei'),
            credits: Value(credits),
            colorHex: color,
          ),
        );
  }

  Future<int> _course(int semesterId, String title, String code, String instructor, String color, String room) {
    return _db
        .into(_db.courses)
        .insert(
          CoursesCompanion.insert(
            semesterId: semesterId,
            title: title,
            code: code,
            instructor: instructor,
            colorHex: color,
            defaultRoom: Value(room),
          ),
        );
  }

  Future<void> _session(int courseId, int day, String start, String end, String room) {
    return _db
        .into(_db.timetableSessions)
        .insert(
          TimetableSessionsCompanion.insert(
            courseId: courseId,
            dayOfWeek: day,
            startTime: start,
            endTime: end,
            classroom: room,
          ),
        );
  }

  Future<int> _assignment(
    int courseId,
    String title,
    String? description,
    DateTime deadline,
    List<(String, bool)> checklist, {
    bool completed = false,
  }) async {
    final id = await _db
        .into(_db.assignments)
        .insert(
          AssignmentsCompanion.insert(
            courseId: courseId,
            title: title,
            description: Value(description),
            originalDeadline: deadline,
            isCompleted: Value(completed),
          ),
        );
    for (final (i, (itemTitle, done)) in checklist.indexed) {
      await _db
          .into(_db.checklistItems)
          .insert(
            ChecklistItemsCompanion.insert(
              assignmentId: id,
              title: itemTitle,
              isDone: Value(done),
              sortOrder: Value(i),
            ),
          );
    }
    return id;
  }

  Future<void> _project(
    int courseId,
    String title,
    String? description,
    List<(String, DateTime, bool, List<(String, bool)>)> phases,
  ) async {
    final id = await _db
        .into(_db.projects)
        .insert(ProjectsCompanion.insert(courseId: courseId, title: title, description: Value(description)));
    for (final (i, (phaseTitle, deadline, done, tasks)) in phases.indexed) {
      final phaseId = await _db
          .into(_db.projectPhases)
          .insert(
            ProjectPhasesCompanion.insert(
              projectId: id,
              phaseNumber: i + 1,
              title: phaseTitle,
              deadline: deadline,
              isCompleted: Value(done),
            ),
          );
      for (final (taskTitle, taskDone) in tasks) {
        await _db
            .into(_db.projectTasks)
            .insert(ProjectTasksCompanion.insert(phaseId: phaseId, title: taskTitle, isCompleted: Value(taskDone)));
      }
    }
  }

  Future<void> _exam(int courseId, String type, DateTime date, String room, String? seat, String topics, int prep) {
    return _db
        .into(_db.exams)
        .insert(
          ExamsCompanion.insert(
            courseId: courseId,
            examType: type,
            examDate: date,
            classroom: room,
            seatNumber: Value(seat),
            topics: Value(topics),
            prepPercent: Value(prep),
          ),
        );
  }

  Future<void> _event(
    String title,
    String category,
    DateTime date,
    String location,
    String? organizer,
    bool reminder,
    String? description,
  ) {
    return _db
        .into(_db.events)
        .insert(
          EventsCompanion.insert(
            title: title,
            category: category,
            eventDate: date,
            location: location,
            organizer: Value(organizer),
            hasReminder: Value(reminder),
            description: Value(description),
          ),
        );
  }
}
