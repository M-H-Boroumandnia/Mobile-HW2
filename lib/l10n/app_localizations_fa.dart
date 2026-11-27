// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appName => 'کمپس‌لایف';

  @override
  String get appVersion => 'CampusLife v1.0';

  @override
  String get loading => 'در حال بارگذاری...';

  @override
  String get save => 'ذخیره';

  @override
  String get cancel => 'انصراف';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'ویرایش';

  @override
  String get close => 'بستن';

  @override
  String get back => 'بازگشت';

  @override
  String get requiredField => 'این فیلد الزامی است';

  @override
  String get viewAction => 'مشاهده';

  @override
  String get saved => 'تغییرات ذخیره شد';

  @override
  String get deletedMessage => 'حذف شد';

  @override
  String get optionalSuffix => '(اختیاری)';

  @override
  String get navHome => 'خانه';

  @override
  String get navTimetable => 'برنامه';

  @override
  String get navCourses => 'دروس';

  @override
  String get navCalendar => 'تقویم';

  @override
  String get navProfile => 'پروفایل';

  @override
  String get onboardingTagline => 'مدیریت هوشمند و کاملاً آفلاین زندگی دانشگاهی';

  @override
  String get onboardingBody => 'کلاس‌ها، تکالیف، پروژه‌ها و امتحانات خود را بدون نیاز به اینترنت مدیریت کنید.';

  @override
  String get onboardingStart => 'شروع';

  @override
  String get onboardingSkip => 'ورود بدون تنظیمات';

  @override
  String get setupTitle => 'زبان و پوسته';

  @override
  String get setupSubtitle => 'زبان و ظاهر برنامه را انتخاب کنید.';

  @override
  String get languagePersian => 'فارسی';

  @override
  String get languagePersianHint => 'تقویم شمسی • راست‌چین';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishHint => 'Gregorian Calendar • LTR';

  @override
  String get themeLabel => 'پوسته برنامه:';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get setupSampleData => 'شروع با داده‌های نمونه';

  @override
  String get setupSampleDataHint => 'برای آشنایی با امکانات برنامه';

  @override
  String get setupFinish => 'شروع استفاده';

  @override
  String get lockTitle => 'ورود به کمپس‌لایف';

  @override
  String get lockSubtitle => 'پین ۴ رقمی را وارد کنید';

  @override
  String get lockWrongPin => 'پین وارد شده اشتباه است';

  @override
  String get lockBiometric => 'ورود با اثر انگشت';

  @override
  String get biometricReason => 'برای ورود به کمپس‌لایف هویت خود را تایید کنید';

  @override
  String get pinSetupTitle => 'تعیین پین جدید';

  @override
  String get pinSetupSubtitle => 'یک پین ۴ رقمی انتخاب کنید';

  @override
  String get pinConfirmTitle => 'تکرار پین';

  @override
  String get pinConfirmSubtitle => 'پین را دوباره وارد کنید';

  @override
  String get pinMismatch => 'پین‌ها یکسان نیستند، دوباره تلاش کنید';

  @override
  String get pinEnabledMessage => 'ورود با پین فعال شد';

  @override
  String get pinDisabledMessage => 'ورود با پین غیرفعال شد';

  @override
  String get deleteDigit => 'حذف رقم';

  @override
  String greeting(String name) {
    return 'سلام، $name';
  }

  @override
  String get greetingNoName => 'سلام!';

  @override
  String get kpiGpa => 'معدل کل';

  @override
  String get kpiCredits => 'واحدهای جاری';

  @override
  String kpiCreditsValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString واحد';
  }

  @override
  String get kpiTasks => 'تمرین‌های فعال';

  @override
  String kpiTasksValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString تمرین';
  }

  @override
  String todayClasses(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'کلاس‌های امروز ($countString جلسه)';
  }

  @override
  String get viewSchedule => 'مشاهده برنامه';

  @override
  String get deadlinesTitle => 'مهلت‌های نزدیک و تکالیف';

  @override
  String get allAssignments => 'همه تکالیف';

  @override
  String get upcomingTitle => 'امتحان‌ها و رویدادهای نزدیک';

  @override
  String get noClassesToday => 'امروز کلاسی ندارید';

  @override
  String get noClassesTodayBody => 'از فرصت امروز برای مرور درس‌ها و تکالیف استفاده کنید.';

  @override
  String get noDeadlines => 'مهلت نزدیکی ندارید';

  @override
  String daysLeft(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString روز مانده';
  }

  @override
  String hoursLeft(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ساعت مانده';
  }

  @override
  String get dueToday => 'امروز';

  @override
  String get daysLeftUnit => 'روز مانده';

  @override
  String progressOf(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'پیشرفت: $doneString از $totalString';
  }

  @override
  String extendedUntil(String date) {
    return 'تمدید تا $date';
  }

  @override
  String dueOn(String date) {
    return 'مهلت: $date';
  }

  @override
  String get quickAdd => 'ثبت سریع';

  @override
  String get quickAddTitle => 'افزودن مورد جدید';

  @override
  String get welcomeTitle => 'خوش‌آمدگویی به کمپس‌لایف';

  @override
  String get welcomeBody => 'مدیریت یکپارچه و آفلاین زندگی دانشگاهی. با افزودن اولین درس شروع کنید.';

  @override
  String get startAction => 'شروع';

  @override
  String get noSemesterTitle => 'نیم‌سال فعالی ندارید';

  @override
  String get noSemesterBody => 'برای ثبت دروس و برنامه، ابتدا یک نیم‌سال تحصیلی تعریف کنید.';

  @override
  String get notificationsTooltip => 'یادآورها و اعلان‌ها';

  @override
  String get searchTooltip => 'جستجوی سراسری';

  @override
  String get statusNotStarted => 'شروع‌نشده';

  @override
  String get statusInProgress => 'در حال انجام';

  @override
  String get statusCompleted => 'تکمیل‌شده';

  @override
  String get statusOverdue => 'دیرکرده';

  @override
  String get statusExtended => 'دارای تمدید';

  @override
  String get coursesTitle => 'دروس تحصیلی';

  @override
  String coursesSubtitle(int count, int credits) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat creditsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String creditsString = creditsNumberFormat.format(credits);

    return '$countString درس • $creditsString واحد';
  }

  @override
  String get searchCoursesHint => 'جستجوی نام درس، کد یا استاد...';

  @override
  String get filterAll => 'همه';

  @override
  String get filterToday => 'کلاس امروز';

  @override
  String get filterWithProject => 'دارای پروژه';

  @override
  String get filterWithExam => 'دارای آزمون';

  @override
  String creditsValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString واحد';
  }

  @override
  String assignmentsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString تمرین';
  }

  @override
  String projectsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString پروژه';
  }

  @override
  String examsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString آزمون';
  }

  @override
  String get noActivities => 'بدون فعالیت فعال';

  @override
  String get noCoursesTitle => 'فهرست دروس خالی';

  @override
  String get noCoursesBody => 'هنوز درسی برای این نیم‌سال تعریف نشده است.';

  @override
  String get addCourse => 'افزودن درس';

  @override
  String get noResultsTitle => 'نتیجه‌ای یافت نشد';

  @override
  String get noResultsBody => 'موردی مطابق با عبارت جستجو شده پیدا نشد.';

  @override
  String get courseFormNew => 'درس جدید';

  @override
  String get courseFormEdit => 'ویرایش درس';

  @override
  String get fieldCourseTitle => 'نام درس';

  @override
  String get fieldCourseTitleHint => 'مثال: ساختمان داده‌ها';

  @override
  String get fieldCode => 'کد درس';

  @override
  String get fieldInstructor => 'نام استاد';

  @override
  String get fieldCredits => 'تعداد واحد';

  @override
  String get fieldRoom => 'محل برگزاری پیش‌فرض';

  @override
  String get fieldColor => 'رنگ اختصاصی درس';

  @override
  String get deleteCourseTitle => 'حذف درس؟';

  @override
  String get deleteCourseBody => 'تمام جلسات، تکالیف، پروژه‌ها و آزمون‌های این درس حذف خواهند شد.';

  @override
  String get tabOverview => 'نمای کلی';

  @override
  String get tabAssignments => 'تمرین‌ها';

  @override
  String get tabProjects => 'پروژه‌ها';

  @override
  String get tabExams => 'آزمون‌ها';

  @override
  String courseCodeInstructor(String code, String instructor) {
    return 'کد درس $code • $instructor';
  }

  @override
  String get overviewInstructor => 'استاد';

  @override
  String get overviewCredits => 'تعداد واحد';

  @override
  String get overviewRoom => 'محل کلاس';

  @override
  String get overviewCode => 'کد درس';

  @override
  String get overviewSessions => 'جلسات هفتگی';

  @override
  String get overviewActivity => 'خلاصه فعالیت‌ها';

  @override
  String get noSessions => 'جلسه‌ای برای این درس ثبت نشده است';

  @override
  String get addSession => 'افزودن جلسه';

  @override
  String officialDeadline(String date) {
    return 'مهلت رسمی: $date';
  }

  @override
  String checklistProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'چک‌لیست سوالات ($doneString از $totalString):';
  }

  @override
  String get extendAction => 'تمدید مهلت';

  @override
  String get markComplete => 'تکمیل شد';

  @override
  String get reopen => 'بازگشایی مجدد';

  @override
  String get extensionHistory => 'سابقه تمدید مهلت';

  @override
  String extensionEntry(String from, String to) {
    return 'از $from به $to';
  }

  @override
  String get addAssignment => 'افزودن تمرین';

  @override
  String get noAssignmentsTitle => 'تمرینی ثبت نشده';

  @override
  String get noAssignmentsBody => 'تکالیف این درس را با چک‌لیست سوالات ثبت و پیگیری کنید.';

  @override
  String get assignmentFormNew => 'تمرین جدید';

  @override
  String get assignmentFormEdit => 'ویرایش تمرین';

  @override
  String get fieldTitle => 'عنوان';

  @override
  String get fieldDescription => 'توضیحات';

  @override
  String get fieldDeadline => 'مهلت تحویل';

  @override
  String get fieldCourse => 'درس';

  @override
  String get checklistItems => 'چک‌لیست سوالات';

  @override
  String get addChecklistItem => 'افزودن سوال';

  @override
  String get checklistItemHint => 'مثال: سوال ۱';

  @override
  String get deleteAssignmentTitle => 'حذف تمرین؟';

  @override
  String get deleteAssignmentBody => 'این تمرین به همراه چک‌لیست و سابقه تمدید آن حذف خواهد شد.';

  @override
  String get addProject => 'افزودن پروژه';

  @override
  String get noProjectsTitle => 'پروژه‌ای ثبت نشده';

  @override
  String get noProjectsBody => 'پروژه‌های چندمرحله‌ای را به فازهای کوچک‌تر و قابل مدیریت تقسیم کنید.';

  @override
  String get projectFormNew => 'پروژه جدید';

  @override
  String get projectFormEdit => 'ویرایش پروژه';

  @override
  String get phases => 'فازهای پروژه';

  @override
  String get addPhase => 'افزودن فاز';

  @override
  String phaseTitleHint(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'عنوان فاز $numberString';
  }

  @override
  String phaseOf(int current, int total) {
    final intl.NumberFormat currentNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'فاز $currentString از $totalString';
  }

  @override
  String phaseDeadline(String date) {
    return 'تحویل: $date';
  }

  @override
  String get addTask => 'افزودن وظیفه';

  @override
  String get taskHint => 'وظیفه جدید...';

  @override
  String get markPhaseDone => 'تکمیل فاز';

  @override
  String get phaseCompleted => 'فاز تکمیل شد';

  @override
  String get allPhasesDone => 'همه فازها تکمیل شده‌اند';

  @override
  String get needOnePhase => 'حداقل یک فاز تعریف کنید';

  @override
  String get deleteProjectTitle => 'حذف پروژه؟';

  @override
  String get deleteProjectBody => 'این پروژه با تمام فازها و وظایف آن حذف خواهد شد.';

  @override
  String get addExam => 'افزودن آزمون';

  @override
  String get noExamsTitle => 'آزمونی ثبت نشده';

  @override
  String get noExamsBody => 'میان‌ترم، پایان‌ترم و کوییزهای این درس را ثبت کنید.';

  @override
  String get examFormNew => 'آزمون جدید';

  @override
  String get examFormEdit => 'ویرایش آزمون';

  @override
  String get examTypeMidterm => 'میان‌ترم';

  @override
  String get examTypeFinal => 'پایان‌ترم';

  @override
  String get examTypeQuiz => 'کوییز';

  @override
  String get fieldExamType => 'نوع ارزیابی';

  @override
  String get fieldDate => 'تاریخ';

  @override
  String get fieldTime => 'ساعت';

  @override
  String get fieldExamRoom => 'محل برگزاری';

  @override
  String get fieldSeat => 'شماره صندلی';

  @override
  String get fieldTopics => 'محدوده مطالب';

  @override
  String get fieldTopicsHint => 'مباحث را با ویرگول جدا کنید';

  @override
  String prepLevel(int percent) {
    final intl.NumberFormat percentNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'میزان آمادگی: $percentString٪';
  }

  @override
  String examTitle(String type, String course) {
    return '$type $course';
  }

  @override
  String seatValue(String seat) {
    return 'صندلی $seat';
  }

  @override
  String get examHeld => 'برگزار شده';

  @override
  String get deleteExamTitle => 'حذف آزمون؟';

  @override
  String get deleteExamBody => 'اطلاعات این آزمون حذف خواهد شد.';

  @override
  String get extendSheetTitle => 'تمدید مهلت تحویل';

  @override
  String originalDeadline(String date) {
    return 'مهلت اولیه: $date';
  }

  @override
  String newDeadline(String date) {
    return 'مهلت جدید: $date';
  }

  @override
  String get pickNewDeadline => 'انتخاب مهلت جدید';

  @override
  String get extendReasonLabel => 'دلیل تمدید یا توضیحات تکمیلی:';

  @override
  String get extendReasonHint => 'مثال: هماهنگی با استاد جهت تکمیل پیاده‌سازی';

  @override
  String get extendConfirm => 'ثبت تمدید مهلت';

  @override
  String extendSuccess(String date) {
    return 'مهلت تمرین با موفقیت تا $date تمدید شد';
  }

  @override
  String get extendMustBeLater => 'مهلت جدید باید بعد از مهلت فعلی باشد';

  @override
  String get timetableTitle => 'برنامه هفتگی کلاس‌ها';

  @override
  String currentTime(String time) {
    return 'زمان جاری $time';
  }

  @override
  String get noClassesDay => 'برای این روز کلاسی ثبت نشده است';

  @override
  String get sessionFormNew => 'جلسه جدید';

  @override
  String get sessionFormEdit => 'ویرایش جلسه';

  @override
  String get fieldDay => 'روز هفته';

  @override
  String get fieldStart => 'ساعت شروع';

  @override
  String get fieldEnd => 'ساعت پایان';

  @override
  String get fieldClassroom => 'محل برگزاری';

  @override
  String sessionConflict(String course) {
    return 'این جلسه با کلاس «$course» تداخل زمانی دارد';
  }

  @override
  String get endBeforeStart => 'ساعت پایان باید بعد از ساعت شروع باشد';

  @override
  String get deleteSessionTitle => 'حذف جلسه؟';

  @override
  String get deleteSessionBody => 'این جلسه از برنامه هفتگی حذف خواهد شد.';

  @override
  String get weekView => 'نمای کل هفته';

  @override
  String get dayView => 'نمای روزانه';

  @override
  String get emptyTimetableTitle => 'برنامه هفتگی خالی';

  @override
  String get emptyTimetableBody => 'با افزودن ساعات تشکیل کلاس‌ها، جدول زمانی خود را بسازید.';

  @override
  String get needCourseFirst => 'ابتدا یک درس اضافه کنید';

  @override
  String sessionTime(String start, String end) {
    return '$start تا $end';
  }

  @override
  String get calendarTitle => 'تقویم دانشگاهی';

  @override
  String get calendarSystemName => 'هجری شمسی';

  @override
  String agendaFor(String date) {
    return 'رویدادها و برنامه‌های $date';
  }

  @override
  String get noAgenda => 'برای این روز موردی ثبت نشده است';

  @override
  String get monthView => 'ماهانه';

  @override
  String get weekViewShort => 'هفتگی';

  @override
  String get today => 'امروز';

  @override
  String get previousPeriod => 'قبلی';

  @override
  String get nextPeriod => 'بعدی';

  @override
  String get kindClass => 'کلاس';

  @override
  String get kindAssignment => 'تمرین';

  @override
  String get kindExam => 'آزمون';

  @override
  String get kindProject => 'پروژه';

  @override
  String get kindEvent => 'رویداد';

  @override
  String classTitle(String course) {
    return 'کلاس $course';
  }

  @override
  String deadlineTitle(String title) {
    return 'مهلت $title';
  }

  @override
  String get allCourses => 'همه دروس';

  @override
  String get addEvent => 'افزودن رویداد';

  @override
  String get eventFormNew => 'رویداد جدید';

  @override
  String get eventFormEdit => 'ویرایش رویداد';

  @override
  String get fieldCategory => 'دسته‌بندی';

  @override
  String get fieldLocation => 'مکان یا لینک';

  @override
  String get fieldOrganizer => 'برگزارکننده';

  @override
  String get fieldReminder => 'یادآوری قبل از رویداد';

  @override
  String get categoryAcademic => 'آموزشی';

  @override
  String get categoryWorkshop => 'کارگاه';

  @override
  String get categorySeminar => 'سمینار';

  @override
  String get categoryCultural => 'فرهنگی';

  @override
  String get categorySports => 'ورزشی';

  @override
  String get categoryPersonal => 'شخصی';

  @override
  String get categoryOther => 'سایر';

  @override
  String get deleteEventTitle => 'حذف رویداد؟';

  @override
  String get deleteEventBody => 'این رویداد و یادآور آن حذف خواهد شد.';

  @override
  String get reminderOn => 'یادآور فعال';

  @override
  String get profileTitle => 'پروفایل دانشجو';

  @override
  String get profileSubtitle => 'حساب کاربری و تنظیمات';

  @override
  String get profileNoName => 'دانشجوی کمپس‌لایف';

  @override
  String studentNumberValue(String number) {
    return 'شماره دانشجویی: $number';
  }

  @override
  String gpaValue(String gpa) {
    return 'معدل $gpa';
  }

  @override
  String entryYearValue(String year) {
    return 'ورودی $year';
  }

  @override
  String get settingTheme => 'پوسته ظاهری';

  @override
  String get settingSemesters => 'مدیریت نیم‌سال‌ها';

  @override
  String get settingLanguage => 'زبان و تقویم';

  @override
  String get languageValueFa => 'فارسی';

  @override
  String get languageValueEn => 'English';

  @override
  String get settingBackup => 'پشتیبان‌گیری آفلاین';

  @override
  String get settingBackupValue => 'پشتیبان و بازیابی';

  @override
  String get sectionSecurity => 'امنیت و ورود';

  @override
  String get sectionPreferences => 'اعلان‌ها و تقویم';

  @override
  String get settingPin => 'ورود با پین';

  @override
  String get settingBiometric => 'ورود با اثر انگشت';

  @override
  String get switchOn => 'فعال';

  @override
  String get switchOff => 'غیرفعال';

  @override
  String get settingNotifications => 'اعلان‌های یادآوری';

  @override
  String get settingReminder => 'زمان پیش‌فرض یادآوری';

  @override
  String reminderMinutesValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString دقیقه قبل';
  }

  @override
  String reminderHoursValue(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ساعت قبل';
  }

  @override
  String get reminderDayValue => 'یک روز قبل';

  @override
  String get settingWeekStart => 'روز آغاز هفته';

  @override
  String get editProfile => 'ویرایش پروفایل';

  @override
  String get fieldName => 'نام و نام خانوادگی';

  @override
  String get fieldMajor => 'رشته تحصیلی';

  @override
  String get fieldFaculty => 'دانشکده';

  @override
  String get fieldStudentNumber => 'شماره دانشجویی';

  @override
  String get fieldEntryYear => 'سال ورود';

  @override
  String get biometricUnavailable => 'حسگر اثر انگشت روی این دستگاه در دسترس یا تنظیم نشده است';

  @override
  String get biometricNeedsPin => 'ابتدا ورود با پین را فعال کنید';

  @override
  String get notificationsDenied => 'اجازه نمایش اعلان داده نشد';

  @override
  String get notificationsTitle => 'مرکز یادآورها و اعلان‌ها';

  @override
  String get notificationsSubtitle => 'اعلان‌های محلی دستگاه';

  @override
  String classInMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'کلاس در $countString دقیقه آینده';
  }

  @override
  String get classNow => 'کلاس در حال برگزاری';

  @override
  String classLaterToday(String time) {
    return 'کلاس امروز ساعت $time';
  }

  @override
  String deadlineTodayAt(String time) {
    return 'مهلت تحویل امروز ساعت $time';
  }

  @override
  String deadlineTomorrowAt(String time) {
    return 'مهلت تحویل فردا ساعت $time';
  }

  @override
  String deadlineInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'مهلت تحویل تا $countString روز دیگر';
  }

  @override
  String get deadlinePassed => 'مهلت تحویل گذشته است';

  @override
  String examCountdown(String type) {
    return 'یادآور آزمون $type';
  }

  @override
  String get eventUpcoming => 'رویداد پیش رو';

  @override
  String get backupDone => 'پشتیبان‌گیری موفق محلی';

  @override
  String get backupDoneBody => 'فایل پشتیبان با موفقیت در دستگاه ذخیره شد';

  @override
  String inMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString دقیقه دیگر';
  }

  @override
  String inHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ساعت دیگر';
  }

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString روز مانده';
  }

  @override
  String get nowLabel => 'هم‌اکنون';

  @override
  String get yesterday => 'دیروز';

  @override
  String daysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString روز پیش';
  }

  @override
  String get noNotificationsTitle => 'اعلان تازه‌ای ندارید';

  @override
  String get noNotificationsBody => 'یادآورهای کلاس‌ها، مهلت‌ها و آزمون‌ها اینجا نمایش داده می‌شوند.';

  @override
  String get notificationChannel => 'یادآورهای کمپس‌لایف';

  @override
  String get notificationChannelDescription => 'یادآور کلاس‌ها، مهلت تکالیف، آزمون‌ها و رویدادها';

  @override
  String notifyClassTitle(String course) {
    return 'کلاس $course';
  }

  @override
  String notifyClassBody(String time, String room) {
    return 'ساعت $time • $room';
  }

  @override
  String notifyDeadlineTitle(String title) {
    return 'مهلت تحویل: $title';
  }

  @override
  String notifyDeadlineBody(String course, String date) {
    return '$course • تا $date';
  }

  @override
  String notifyExamTitle(String title) {
    return 'آزمون پیش رو: $title';
  }

  @override
  String notifyEventTitle(String title) {
    return 'رویداد: $title';
  }

  @override
  String notifyAtPlace(String date, String place) {
    return '$date • $place';
  }

  @override
  String get semestersTitle => 'مدیریت نیم‌سال‌های تحصیلی';

  @override
  String get semestersSubtitle => 'آرشیو و انتقال ترم';

  @override
  String get activeTag => 'ترم جاری';

  @override
  String semesterStats(int courses, int credits) {
    final intl.NumberFormat coursesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String coursesString = coursesNumberFormat.format(courses);
    final intl.NumberFormat creditsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String creditsString = creditsNumberFormat.format(credits);

    return 'تعداد دروس: $coursesString درس • کل واحدها: $creditsString واحد';
  }

  @override
  String get endSemester => 'اتمام و آرشیو نیم‌سال';

  @override
  String get pastSemesters => 'نیم‌سال‌های آرشیو شده پیشین:';

  @override
  String pastStats(String gpa, int credits, int courses) {
    final intl.NumberFormat creditsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String creditsString = creditsNumberFormat.format(credits);
    final intl.NumberFormat coursesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String coursesString = coursesNumberFormat.format(courses);

    return 'معدل: $gpa • $creditsString واحد • $coursesString درس';
  }

  @override
  String get noGpa => 'ثبت نشده';

  @override
  String get newSemester => 'تعریف نیم‌سال تحصیلی جدید';

  @override
  String get noPastSemesters => 'هنوز نیم‌سالی آرشیو نشده است';

  @override
  String get deleteSemesterTitle => 'حذف نیم‌سال آرشیو شده؟';

  @override
  String get deleteSemesterBody => 'این نیم‌سال به همراه تمام دروس و فعالیت‌های آن برای همیشه حذف می‌شود.';

  @override
  String get endSemesterTitle => 'اتمام و آرشیو نیم‌سال تحصیلی؟';

  @override
  String get endSemesterBody =>
      'دروس و فعالیت‌های این ترم در حافظه دستگاه آرشیو شده و ترم جدید با اطلاعات خالی آغاز می‌شود. فعالیت‌های ناتمام به ترم جدید منتقل نمی‌شوند.';

  @override
  String get archiveAndStart => 'آرشیو و شروع ترم جدید';

  @override
  String get semesterFormTitle => 'نیم‌سال جدید';

  @override
  String get semesterEditTitle => 'ویرایش نیم‌سال';

  @override
  String get fieldSemesterTitle => 'عنوان نیم‌سال';

  @override
  String get fieldSemesterTitleHint => 'مثال: نیم‌سال دوم ۱۴۰۵-۱۴۰۶';

  @override
  String get fieldStartDate => 'تاریخ شروع';

  @override
  String get fieldEndDate => 'تاریخ پایان';

  @override
  String get fieldTermGpa => 'معدل این ترم';

  @override
  String get invalidGpa => 'معدل باید عددی بین ۰ تا ۲۰ باشد';

  @override
  String get endAfterStart => 'تاریخ پایان باید بعد از تاریخ شروع باشد';

  @override
  String get archivedTag => 'آرشیو';

  @override
  String get semesterArchived => 'نیم‌سال آرشیو شد و ترم جدید آغاز شد';

  @override
  String get semesterCreated => 'نیم‌سال جدید ایجاد شد';

  @override
  String get archivedReadOnly => 'اطلاعات این نیم‌سال برای مراجعه نگهداری می‌شود.';

  @override
  String get replaceActiveWarning => 'نیم‌سال جاری پیش از ایجاد ترم جدید آرشیو خواهد شد.';

  @override
  String get dataTitle => 'مدیریت پایگاه داده و داده‌ها';

  @override
  String get dataSubtitle => 'ذخیره‌سازی کاملاً آفلاین SQLite';

  @override
  String get privacyTitle => 'حریم خصوصی ۱۰۰٪ و بدون سرور';

  @override
  String get privacyBody =>
      'تمام اطلاعات در پایگاه داده SQLite گوشی شما ذخیره شده و هیچ داده‌ای به سرور ارسال نمی‌شود.';

  @override
  String get storageTitle => 'وضعیت حافظه محلی:';

  @override
  String storageStats(String size, int courses, int assignments) {
    final intl.NumberFormat coursesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String coursesString = coursesNumberFormat.format(courses);
    final intl.NumberFormat assignmentsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String assignmentsString = assignmentsNumberFormat.format(assignments);

    return 'حجم دیتابیس: $size • $coursesString درس • $assignmentsString تمرین';
  }

  @override
  String sizeKilobytes(String size) {
    return '$size کیلوبایت';
  }

  @override
  String sizeMegabytes(String size) {
    return '$size مگابایت';
  }

  @override
  String lastBackup(String date) {
    return 'آخرین پشتیبان: $date';
  }

  @override
  String get exportTitle => 'پشتیبان‌گیری (Export JSON):';

  @override
  String get exportAction => 'دریافت فایل پشتیبان JSON';

  @override
  String get importTitle => 'بازیابی اطلاعات (Restore Backup):';

  @override
  String get importAction => 'انتخاب فایل پشتیبان JSON';

  @override
  String get importConfirmTitle => 'بازیابی اطلاعات؟';

  @override
  String get importConfirmBody => 'تمام داده‌های فعلی با محتوای فایل پشتیبان جایگزین می‌شوند.';

  @override
  String get importAction2 => 'بازیابی';

  @override
  String importSuccess(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString رکورد با موفقیت بازیابی شد';
  }

  @override
  String get importInvalid => 'فایل انتخاب‌شده یک پشتیبان معتبر کمپس‌لایف نیست';

  @override
  String get exportSuccess => 'فایل پشتیبان ذخیره شد';

  @override
  String get resetTitle => 'بازنشانی داده‌ها:';

  @override
  String get loadSample => 'بارگذاری داده‌های نمونه';

  @override
  String get loadSampleBody => 'داده‌های فعلی حذف و داده‌های نمونه جایگزین می‌شوند.';

  @override
  String get clearData => 'حذف همه داده‌ها';

  @override
  String get clearDataBody => 'تمام نیم‌سال‌ها، دروس، تکالیف و رویدادها برای همیشه حذف می‌شوند.';

  @override
  String get dataCleared => 'همه داده‌ها حذف شدند';

  @override
  String get sampleLoaded => 'داده‌های نمونه بارگذاری شد';

  @override
  String get confirmAction => 'تایید';

  @override
  String get searchTitle => 'جستجوی سراسری';

  @override
  String get searchSubtitle => 'دروس، تمارین، پروژه‌ها و آزمون‌ها';

  @override
  String get searchHint => 'جستجوی درس، تمرین یا رویداد...';

  @override
  String searchFilterCount(String label, int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get searchStartTitle => 'جستجو در همه بخش‌ها';

  @override
  String get searchStartBody => 'نام درس، عنوان تمرین، پروژه، آزمون یا رویداد را وارد کنید.';

  @override
  String get clearSearch => 'پاک کردن';

  @override
  String get assignmentsTitle => 'همه تکالیف';

  @override
  String assignmentsSubtitle(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString تمرین فعال';
  }

  @override
  String get filterActive => 'فعال';

  @override
  String get filterOverdue => 'دیرکرده';

  @override
  String get filterDone => 'تکمیل‌شده';

  @override
  String get profilePhoto => 'تصویر پروفایل';

  @override
  String get choosePhoto => 'انتخاب تصویر';

  @override
  String get removePhoto => 'حذف تصویر';

  @override
  String get imageSourceTitle => 'انتخاب تصویر از';

  @override
  String get fromGallery => 'گالری';

  @override
  String get fromCamera => 'دوربین';

  @override
  String get eventPoster => 'پوستر رویداد (اختیاری)';

  @override
  String get addPoster => 'افزودن پوستر';

  @override
  String get changePoster => 'تغییر پوستر';

  @override
  String get removePoster => 'حذف پوستر';

  @override
  String get imagePickFailed => 'دسترسی به تصویر ممکن نشد';

  @override
  String get pickDate => 'انتخاب تاریخ';

  @override
  String get pickTime => 'انتخاب ساعت';
}
