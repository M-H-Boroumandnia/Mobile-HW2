// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'CampusLife';

  @override
  String get appVersion => 'CampusLife v1.0';

  @override
  String get loading => 'Loading...';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get requiredField => 'This field is required';

  @override
  String get viewAction => 'View';

  @override
  String get saved => 'Changes saved';

  @override
  String get deletedMessage => 'Deleted';

  @override
  String get optionalSuffix => '(optional)';

  @override
  String get navHome => 'Home';

  @override
  String get navTimetable => 'Timetable';

  @override
  String get navCourses => 'Courses';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navProfile => 'Profile';

  @override
  String get onboardingTagline => 'Your offline university life, organized';

  @override
  String get onboardingBody => 'Manage your classes, assignments, projects and exams without an internet connection.';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingSkip => 'Skip setup';

  @override
  String get setupTitle => 'Language & theme';

  @override
  String get setupSubtitle => 'Choose the app language and appearance.';

  @override
  String get languagePersian => 'فارسی';

  @override
  String get languagePersianHint => 'Jalali calendar • RTL';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishHint => 'Gregorian Calendar • LTR';

  @override
  String get themeLabel => 'App theme:';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get setupSampleData => 'Start with sample data';

  @override
  String get setupSampleDataHint => 'A quick way to explore the app';

  @override
  String get setupFinish => 'Start using';

  @override
  String get lockTitle => 'Unlock CampusLife';

  @override
  String get lockSubtitle => 'Enter your 4-digit PIN';

  @override
  String get lockWrongPin => 'Incorrect PIN';

  @override
  String get lockBiometric => 'Unlock with fingerprint';

  @override
  String get biometricReason => 'Confirm your identity to open CampusLife';

  @override
  String get pinSetupTitle => 'Set a new PIN';

  @override
  String get pinSetupSubtitle => 'Choose a 4-digit PIN';

  @override
  String get pinConfirmTitle => 'Confirm your PIN';

  @override
  String get pinConfirmSubtitle => 'Enter the PIN again';

  @override
  String get pinMismatch => 'PINs do not match, try again';

  @override
  String get pinEnabledMessage => 'PIN lock enabled';

  @override
  String get pinDisabledMessage => 'PIN lock disabled';

  @override
  String get deleteDigit => 'Delete digit';

  @override
  String greeting(String name) {
    return 'Welcome, $name';
  }

  @override
  String get greetingNoName => 'Welcome!';

  @override
  String get kpiGpa => 'Cumulative GPA';

  @override
  String get kpiCredits => 'Active Credits';

  @override
  String kpiCreditsValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Cr';
  }

  @override
  String get kpiTasks => 'Pending Tasks';

  @override
  String kpiTasksValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString Tasks', one: '1 Task');
    return '$_temp0';
  }

  @override
  String todayClasses(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Today\'s Timetable ($countString)';
  }

  @override
  String get viewSchedule => 'Full Schedule';

  @override
  String get deadlinesTitle => 'Deadlines';

  @override
  String get allAssignments => 'All tasks';

  @override
  String get upcomingTitle => 'Upcoming exams & events';

  @override
  String get noClassesToday => 'No classes today';

  @override
  String get noClassesTodayBody => 'A good day to catch up on assignments.';

  @override
  String get noDeadlines => 'No upcoming deadlines';

  @override
  String daysLeft(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String hoursLeft(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours left',
      one: '1 hour left',
    );
    return '$_temp0';
  }

  @override
  String get dueToday => 'Today';

  @override
  String get daysLeftUnit => 'days left';

  @override
  String progressOf(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Progress: $doneString of $totalString';
  }

  @override
  String extendedUntil(String date) {
    return 'Extended to $date';
  }

  @override
  String dueOn(String date) {
    return 'Due: $date';
  }

  @override
  String get quickAdd => 'Quick add';

  @override
  String get quickAddTitle => 'Add new';

  @override
  String get welcomeTitle => 'Welcome to CampusLife';

  @override
  String get welcomeBody => 'Your academic life in one offline place. Start by adding your first course.';

  @override
  String get startAction => 'Start';

  @override
  String get noSemesterTitle => 'No active semester';

  @override
  String get noSemesterBody => 'Create a semester to start adding courses and classes.';

  @override
  String get notificationsTooltip => 'Reminders';

  @override
  String get searchTooltip => 'Search';

  @override
  String get statusNotStarted => 'Not started';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusOverdue => 'Overdue';

  @override
  String get statusExtended => 'Extended';

  @override
  String get coursesTitle => 'Courses';

  @override
  String coursesSubtitle(int count, int credits) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat creditsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String creditsString = creditsNumberFormat.format(credits);

    return '$countString courses • $creditsString credits';
  }

  @override
  String get searchCoursesHint => 'Search course, code or instructor...';

  @override
  String get filterAll => 'All';

  @override
  String get filterToday => 'Today';

  @override
  String get filterWithProject => 'Has project';

  @override
  String get filterWithExam => 'Has exam';

  @override
  String creditsValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString Credits', one: '1 Credit');
    return '$_temp0';
  }

  @override
  String assignmentsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString assignments',
      one: '1 assignment',
    );
    return '$_temp0';
  }

  @override
  String projectsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString projects', one: '1 project');
    return '$_temp0';
  }

  @override
  String examsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString exams', one: '1 exam');
    return '$_temp0';
  }

  @override
  String get noActivities => 'No active work';

  @override
  String get noCoursesTitle => 'No courses yet';

  @override
  String get noCoursesBody => 'No courses have been added to this semester yet.';

  @override
  String get addCourse => 'Add course';

  @override
  String get noResultsTitle => 'No results';

  @override
  String get noResultsBody => 'Nothing matches your search.';

  @override
  String get courseFormNew => 'New course';

  @override
  String get courseFormEdit => 'Edit course';

  @override
  String get fieldCourseTitle => 'Course name';

  @override
  String get fieldCourseTitleHint => 'e.g. Data Structures';

  @override
  String get fieldCode => 'Course code';

  @override
  String get fieldInstructor => 'Instructor';

  @override
  String get fieldCredits => 'Credits';

  @override
  String get fieldRoom => 'Default room';

  @override
  String get fieldColor => 'Course color';

  @override
  String get deleteCourseTitle => 'Delete course?';

  @override
  String get deleteCourseBody => 'All sessions, assignments, projects and exams of this course will be deleted.';

  @override
  String get tabOverview => 'Overview';

  @override
  String get tabAssignments => 'Assignments';

  @override
  String get tabProjects => 'Projects';

  @override
  String get tabExams => 'Exams';

  @override
  String courseCodeInstructor(String code, String instructor) {
    return '$code • $instructor';
  }

  @override
  String get overviewInstructor => 'Instructor';

  @override
  String get overviewCredits => 'Credits';

  @override
  String get overviewRoom => 'Room';

  @override
  String get overviewCode => 'Code';

  @override
  String get overviewSessions => 'Weekly sessions';

  @override
  String get overviewActivity => 'Activity summary';

  @override
  String get noSessions => 'No sessions for this course yet';

  @override
  String get addSession => 'Add session';

  @override
  String officialDeadline(String date) {
    return 'Official deadline: $date';
  }

  @override
  String checklistProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Checklist ($doneString of $totalString):';
  }

  @override
  String get extendAction => 'Extend';

  @override
  String get markComplete => 'Mark done';

  @override
  String get reopen => 'Reopen';

  @override
  String get extensionHistory => 'Extension history';

  @override
  String extensionEntry(String from, String to) {
    return '$from to $to';
  }

  @override
  String get addAssignment => 'Add assignment';

  @override
  String get noAssignmentsTitle => 'No assignments yet';

  @override
  String get noAssignmentsBody => 'Track this course\'s assignments with a question checklist.';

  @override
  String get assignmentFormNew => 'New assignment';

  @override
  String get assignmentFormEdit => 'Edit assignment';

  @override
  String get fieldTitle => 'Title';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldDeadline => 'Deadline';

  @override
  String get fieldCourse => 'Course';

  @override
  String get checklistItems => 'Checklist';

  @override
  String get addChecklistItem => 'Add item';

  @override
  String get checklistItemHint => 'e.g. Question 1';

  @override
  String get deleteAssignmentTitle => 'Delete assignment?';

  @override
  String get deleteAssignmentBody => 'This assignment, its checklist and extension history will be deleted.';

  @override
  String get addProject => 'Add project';

  @override
  String get noProjectsTitle => 'No projects yet';

  @override
  String get noProjectsBody => 'Split multi-step projects into smaller, manageable phases.';

  @override
  String get projectFormNew => 'New project';

  @override
  String get projectFormEdit => 'Edit project';

  @override
  String get phases => 'Phases';

  @override
  String get addPhase => 'Add phase';

  @override
  String phaseTitleHint(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Phase $numberString title';
  }

  @override
  String phaseOf(int current, int total) {
    final intl.NumberFormat currentNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Phase $currentString of $totalString';
  }

  @override
  String phaseDeadline(String date) {
    return 'Due $date';
  }

  @override
  String get addTask => 'Add task';

  @override
  String get taskHint => 'New task...';

  @override
  String get markPhaseDone => 'Complete phase';

  @override
  String get phaseCompleted => 'Phase completed';

  @override
  String get allPhasesDone => 'All phases completed';

  @override
  String get needOnePhase => 'Add at least one phase';

  @override
  String get deleteProjectTitle => 'Delete project?';

  @override
  String get deleteProjectBody => 'This project with all of its phases and tasks will be deleted.';

  @override
  String get addExam => 'Add exam';

  @override
  String get noExamsTitle => 'No exams yet';

  @override
  String get noExamsBody => 'Record midterms, finals and quizzes for this course.';

  @override
  String get examFormNew => 'New exam';

  @override
  String get examFormEdit => 'Edit exam';

  @override
  String get examTypeMidterm => 'Midterm';

  @override
  String get examTypeFinal => 'Final';

  @override
  String get examTypeQuiz => 'Quiz';

  @override
  String get fieldExamType => 'Type';

  @override
  String get fieldDate => 'Date';

  @override
  String get fieldTime => 'Time';

  @override
  String get fieldExamRoom => 'Location';

  @override
  String get fieldSeat => 'Seat number';

  @override
  String get fieldTopics => 'Topics';

  @override
  String get fieldTopicsHint => 'Separate topics with commas';

  @override
  String prepLevel(int percent) {
    final intl.NumberFormat percentNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Preparation: $percentString%';
  }

  @override
  String examTitle(String type, String course) {
    return '$course $type';
  }

  @override
  String seatValue(String seat) {
    return 'Seat $seat';
  }

  @override
  String get examHeld => 'Held';

  @override
  String get deleteExamTitle => 'Delete exam?';

  @override
  String get deleteExamBody => 'This exam will be deleted.';

  @override
  String get extendSheetTitle => 'Extend deadline';

  @override
  String originalDeadline(String date) {
    return 'Original: $date';
  }

  @override
  String newDeadline(String date) {
    return 'New: $date';
  }

  @override
  String get pickNewDeadline => 'Choose new deadline';

  @override
  String get extendReasonLabel => 'Reason or notes:';

  @override
  String get extendReasonHint => 'e.g. Agreed with the instructor';

  @override
  String get extendConfirm => 'Confirm extension';

  @override
  String extendSuccess(String date) {
    return 'Deadline extended to $date';
  }

  @override
  String get extendMustBeLater => 'The new deadline must be after the current one';

  @override
  String get timetableTitle => 'Weekly Timetable';

  @override
  String currentTime(String time) {
    return 'Now $time';
  }

  @override
  String get noClassesDay => 'No classes on this day';

  @override
  String get sessionFormNew => 'New session';

  @override
  String get sessionFormEdit => 'Edit session';

  @override
  String get fieldDay => 'Day';

  @override
  String get fieldStart => 'Starts';

  @override
  String get fieldEnd => 'Ends';

  @override
  String get fieldClassroom => 'Room';

  @override
  String sessionConflict(String course) {
    return 'This overlaps with \"$course\"';
  }

  @override
  String get endBeforeStart => 'The end time must be after the start time';

  @override
  String get deleteSessionTitle => 'Delete session?';

  @override
  String get deleteSessionBody => 'This session will be removed from your timetable.';

  @override
  String get weekView => 'Whole week';

  @override
  String get dayView => 'Day view';

  @override
  String get emptyTimetableTitle => 'Empty timetable';

  @override
  String get emptyTimetableBody => 'Add your class hours to build your weekly timetable.';

  @override
  String get needCourseFirst => 'Add a course first';

  @override
  String sessionTime(String start, String end) {
    return '$start – $end';
  }

  @override
  String get calendarTitle => 'Academic Calendar';

  @override
  String get calendarSystemName => 'Gregorian';

  @override
  String agendaFor(String date) {
    return 'Agenda for $date';
  }

  @override
  String get noAgenda => 'Nothing scheduled for this day';

  @override
  String get monthView => 'Month';

  @override
  String get weekViewShort => 'Week';

  @override
  String get today => 'Today';

  @override
  String get previousPeriod => 'Previous';

  @override
  String get nextPeriod => 'Next';

  @override
  String get kindClass => 'Class';

  @override
  String get kindAssignment => 'Assignment';

  @override
  String get kindExam => 'Exam';

  @override
  String get kindProject => 'Project';

  @override
  String get kindEvent => 'Event';

  @override
  String classTitle(String course) {
    return '$course class';
  }

  @override
  String deadlineTitle(String title) {
    return 'Due: $title';
  }

  @override
  String get allCourses => 'All courses';

  @override
  String get addEvent => 'Add event';

  @override
  String get eventFormNew => 'New event';

  @override
  String get eventFormEdit => 'Edit event';

  @override
  String get fieldCategory => 'Category';

  @override
  String get fieldLocation => 'Location or link';

  @override
  String get fieldOrganizer => 'Organizer';

  @override
  String get fieldReminder => 'Remind me before the event';

  @override
  String get categoryAcademic => 'Academic';

  @override
  String get categoryWorkshop => 'Workshop';

  @override
  String get categorySeminar => 'Seminar';

  @override
  String get categoryCultural => 'Cultural';

  @override
  String get categorySports => 'Sports';

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryOther => 'Other';

  @override
  String get deleteEventTitle => 'Delete event?';

  @override
  String get deleteEventBody => 'This event and its reminder will be deleted.';

  @override
  String get reminderOn => 'Reminder on';

  @override
  String get profileTitle => 'Student Profile';

  @override
  String get profileSubtitle => 'Account & settings';

  @override
  String get profileNoName => 'CampusLife student';

  @override
  String studentNumberValue(String number) {
    return 'Student ID: $number';
  }

  @override
  String gpaValue(String gpa) {
    return 'GPA $gpa';
  }

  @override
  String entryYearValue(String year) {
    return 'Class of $year';
  }

  @override
  String get settingTheme => 'Appearance';

  @override
  String get settingSemesters => 'Semesters';

  @override
  String get settingLanguage => 'Language & calendar';

  @override
  String get languageValueFa => 'فارسی';

  @override
  String get languageValueEn => 'English';

  @override
  String get settingBackup => 'Offline backup';

  @override
  String get settingBackupValue => 'Backup & restore';

  @override
  String get sectionSecurity => 'Security';

  @override
  String get sectionPreferences => 'Notifications & calendar';

  @override
  String get settingPin => 'PIN lock';

  @override
  String get settingBiometric => 'Fingerprint unlock';

  @override
  String get switchOn => 'On';

  @override
  String get switchOff => 'Off';

  @override
  String get settingNotifications => 'Reminder notifications';

  @override
  String get settingReminder => 'Default reminder';

  @override
  String reminderMinutesValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString min before';
  }

  @override
  String reminderHoursValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours before',
      one: '1 hour before',
    );
    return '$_temp0';
  }

  @override
  String get reminderDayValue => '1 day before';

  @override
  String get settingWeekStart => 'First day of week';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get fieldName => 'Full name';

  @override
  String get fieldMajor => 'Major';

  @override
  String get fieldFaculty => 'Faculty';

  @override
  String get fieldStudentNumber => 'Student ID';

  @override
  String get fieldEntryYear => 'Entry year';

  @override
  String get biometricUnavailable => 'Fingerprint is not available or not enrolled on this device';

  @override
  String get biometricNeedsPin => 'Enable the PIN lock first';

  @override
  String get notificationsDenied => 'Notification permission was denied';

  @override
  String get notificationsTitle => 'Reminders & Notifications';

  @override
  String get notificationsSubtitle => 'Local device notifications';

  @override
  String classInMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Class in $countString minutes';
  }

  @override
  String get classNow => 'Class in progress';

  @override
  String classLaterToday(String time) {
    return 'Class today at $time';
  }

  @override
  String deadlineTodayAt(String time) {
    return 'Due today at $time';
  }

  @override
  String deadlineTomorrowAt(String time) {
    return 'Due tomorrow at $time';
  }

  @override
  String deadlineInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Due in $countString days';
  }

  @override
  String get deadlinePassed => 'Deadline has passed';

  @override
  String examCountdown(String type) {
    return '$type reminder';
  }

  @override
  String get eventUpcoming => 'Upcoming event';

  @override
  String get backupDone => 'Backup completed';

  @override
  String get backupDoneBody => 'The backup file was saved on this device';

  @override
  String inMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'in $countString min';
  }

  @override
  String inHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'in $countString h';
  }

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String get nowLabel => 'Now';

  @override
  String get yesterday => 'Yesterday';

  @override
  String daysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString days ago', one: '1 day ago');
    return '$_temp0';
  }

  @override
  String get noNotificationsTitle => 'You\'re all caught up';

  @override
  String get noNotificationsBody => 'Class, deadline and exam reminders will appear here.';

  @override
  String get notificationChannel => 'CampusLife reminders';

  @override
  String get notificationChannelDescription => 'Reminders for classes, deadlines, exams and events';

  @override
  String notifyClassTitle(String course) {
    return '$course class';
  }

  @override
  String notifyClassBody(String time, String room) {
    return 'At $time • $room';
  }

  @override
  String notifyDeadlineTitle(String title) {
    return 'Deadline: $title';
  }

  @override
  String notifyDeadlineBody(String course, String date) {
    return '$course • by $date';
  }

  @override
  String notifyExamTitle(String title) {
    return 'Upcoming exam: $title';
  }

  @override
  String notifyEventTitle(String title) {
    return 'Event: $title';
  }

  @override
  String notifyAtPlace(String date, String place) {
    return '$date • $place';
  }

  @override
  String get semestersTitle => 'Semester Management';

  @override
  String get semestersSubtitle => 'Archive & start a new term';

  @override
  String get activeTag => 'Current';

  @override
  String semesterStats(int courses, int credits) {
    final intl.NumberFormat coursesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String coursesString = coursesNumberFormat.format(courses);
    final intl.NumberFormat creditsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String creditsString = creditsNumberFormat.format(credits);

    return '$coursesString courses • $creditsString credits';
  }

  @override
  String get endSemester => 'End & archive semester';

  @override
  String get pastSemesters => 'Archived semesters:';

  @override
  String pastStats(String gpa, int credits, int courses) {
    final intl.NumberFormat creditsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String creditsString = creditsNumberFormat.format(credits);
    final intl.NumberFormat coursesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String coursesString = coursesNumberFormat.format(courses);

    return 'GPA $gpa • $creditsString credits • $coursesString courses';
  }

  @override
  String get noGpa => 'n/a';

  @override
  String get newSemester => 'Create a new semester';

  @override
  String get noPastSemesters => 'No archived semesters yet';

  @override
  String get deleteSemesterTitle => 'Delete archived semester?';

  @override
  String get deleteSemesterBody => 'This semester and all of its courses and activities will be permanently deleted.';

  @override
  String get endSemesterTitle => 'End and archive this semester?';

  @override
  String get endSemesterBody =>
      'Courses and activities of this term will be archived on the device and the new term starts empty. Unfinished work stays in the archive.';

  @override
  String get archiveAndStart => 'Archive & start new';

  @override
  String get semesterFormTitle => 'New semester';

  @override
  String get semesterEditTitle => 'Edit semester';

  @override
  String get fieldSemesterTitle => 'Semester title';

  @override
  String get fieldSemesterTitleHint => 'e.g. Spring 2027';

  @override
  String get fieldStartDate => 'Start date';

  @override
  String get fieldEndDate => 'End date';

  @override
  String get fieldTermGpa => 'Term GPA';

  @override
  String get invalidGpa => 'GPA must be a number between 0 and 20';

  @override
  String get endAfterStart => 'The end date must be after the start date';

  @override
  String get archivedTag => 'Archived';

  @override
  String get semesterArchived => 'Semester archived, new term started';

  @override
  String get semesterCreated => 'Semester created';

  @override
  String get archivedReadOnly => 'This semester is kept for reference.';

  @override
  String get replaceActiveWarning => 'The current semester will be archived first.';

  @override
  String get dataTitle => 'Data Management';

  @override
  String get dataSubtitle => 'Fully offline SQLite storage';

  @override
  String get privacyTitle => '100% private, no server';

  @override
  String get privacyBody => 'Everything is stored in an SQLite database on your phone. Nothing is sent to a server.';

  @override
  String get storageTitle => 'Local storage:';

  @override
  String storageStats(String size, int courses, int assignments) {
    final intl.NumberFormat coursesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String coursesString = coursesNumberFormat.format(courses);
    final intl.NumberFormat assignmentsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String assignmentsString = assignmentsNumberFormat.format(assignments);

    return 'Database: $size • $coursesString courses • $assignmentsString assignments';
  }

  @override
  String sizeKilobytes(String size) {
    return '$size KB';
  }

  @override
  String sizeMegabytes(String size) {
    return '$size MB';
  }

  @override
  String lastBackup(String date) {
    return 'Last backup: $date';
  }

  @override
  String get exportTitle => 'Backup (Export JSON):';

  @override
  String get exportAction => 'Download JSON backup';

  @override
  String get importTitle => 'Restore backup:';

  @override
  String get importAction => 'Choose a JSON backup';

  @override
  String get importConfirmTitle => 'Restore from backup?';

  @override
  String get importConfirmBody => 'All current data will be replaced with the backup content.';

  @override
  String get importAction2 => 'Restore';

  @override
  String importSuccess(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString records restored';
  }

  @override
  String get importInvalid => 'This file is not a valid CampusLife backup';

  @override
  String get exportSuccess => 'Backup saved';

  @override
  String get resetTitle => 'Reset data:';

  @override
  String get loadSample => 'Load sample data';

  @override
  String get loadSampleBody => 'Current data will be replaced with sample data.';

  @override
  String get clearData => 'Erase all data';

  @override
  String get clearDataBody => 'All semesters, courses, assignments and events will be permanently deleted.';

  @override
  String get dataCleared => 'All data erased';

  @override
  String get sampleLoaded => 'Sample data loaded';

  @override
  String get confirmAction => 'Confirm';

  @override
  String get searchTitle => 'Global Search';

  @override
  String get searchSubtitle => 'Courses, assignments, projects and exams';

  @override
  String get searchHint => 'Search courses, tasks or events...';

  @override
  String searchFilterCount(String label, int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get searchStartTitle => 'Search everything';

  @override
  String get searchStartBody => 'Type a course, assignment, project, exam or event name.';

  @override
  String get clearSearch => 'Clear';

  @override
  String get assignmentsTitle => 'All Assignments';

  @override
  String assignmentsSubtitle(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString active';
  }

  @override
  String get filterActive => 'Active';

  @override
  String get filterOverdue => 'Overdue';

  @override
  String get filterDone => 'Completed';

  @override
  String get profilePhoto => 'Profile photo';

  @override
  String get choosePhoto => 'Choose photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get imageSourceTitle => 'Choose image from';

  @override
  String get fromGallery => 'Gallery';

  @override
  String get fromCamera => 'Camera';

  @override
  String get eventPoster => 'Event poster (optional)';

  @override
  String get addPoster => 'Add poster';

  @override
  String get changePoster => 'Change poster';

  @override
  String get removePoster => 'Remove poster';

  @override
  String get imagePickFailed => 'Could not access the image';

  @override
  String get pickDate => 'Pick a date';

  @override
  String get pickTime => 'Pick a time';
}
