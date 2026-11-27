import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('fa')];

  /// No description provided for @appName.
  ///
  /// In fa, this message translates to:
  /// **'کمپس‌لایف'**
  String get appName;

  /// No description provided for @appVersion.
  ///
  /// In fa, this message translates to:
  /// **'CampusLife v1.0'**
  String get appVersion;

  /// No description provided for @loading.
  ///
  /// In fa, this message translates to:
  /// **'در حال بارگذاری...'**
  String get loading;

  /// No description provided for @save.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In fa, this message translates to:
  /// **'انصراف'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In fa, this message translates to:
  /// **'حذف'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش'**
  String get edit;

  /// No description provided for @close.
  ///
  /// In fa, this message translates to:
  /// **'بستن'**
  String get close;

  /// No description provided for @back.
  ///
  /// In fa, this message translates to:
  /// **'بازگشت'**
  String get back;

  /// No description provided for @requiredField.
  ///
  /// In fa, this message translates to:
  /// **'این فیلد الزامی است'**
  String get requiredField;

  /// No description provided for @viewAction.
  ///
  /// In fa, this message translates to:
  /// **'مشاهده'**
  String get viewAction;

  /// No description provided for @saved.
  ///
  /// In fa, this message translates to:
  /// **'تغییرات ذخیره شد'**
  String get saved;

  /// No description provided for @deletedMessage.
  ///
  /// In fa, this message translates to:
  /// **'حذف شد'**
  String get deletedMessage;

  /// No description provided for @optionalSuffix.
  ///
  /// In fa, this message translates to:
  /// **'(اختیاری)'**
  String get optionalSuffix;

  /// No description provided for @navHome.
  ///
  /// In fa, this message translates to:
  /// **'خانه'**
  String get navHome;

  /// No description provided for @navTimetable.
  ///
  /// In fa, this message translates to:
  /// **'برنامه'**
  String get navTimetable;

  /// No description provided for @navCourses.
  ///
  /// In fa, this message translates to:
  /// **'دروس'**
  String get navCourses;

  /// No description provided for @navCalendar.
  ///
  /// In fa, this message translates to:
  /// **'تقویم'**
  String get navCalendar;

  /// No description provided for @navProfile.
  ///
  /// In fa, this message translates to:
  /// **'پروفایل'**
  String get navProfile;

  /// No description provided for @onboardingTagline.
  ///
  /// In fa, this message translates to:
  /// **'مدیریت هوشمند و کاملاً آفلاین زندگی دانشگاهی'**
  String get onboardingTagline;

  /// No description provided for @onboardingBody.
  ///
  /// In fa, this message translates to:
  /// **'کلاس‌ها، تکالیف، پروژه‌ها و امتحانات خود را بدون نیاز به اینترنت مدیریت کنید.'**
  String get onboardingBody;

  /// No description provided for @onboardingStart.
  ///
  /// In fa, this message translates to:
  /// **'شروع'**
  String get onboardingStart;

  /// No description provided for @onboardingSkip.
  ///
  /// In fa, this message translates to:
  /// **'ورود بدون تنظیمات'**
  String get onboardingSkip;

  /// No description provided for @setupTitle.
  ///
  /// In fa, this message translates to:
  /// **'زبان و پوسته'**
  String get setupTitle;

  /// No description provided for @setupSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'زبان و ظاهر برنامه را انتخاب کنید.'**
  String get setupSubtitle;

  /// No description provided for @languagePersian.
  ///
  /// In fa, this message translates to:
  /// **'فارسی'**
  String get languagePersian;

  /// No description provided for @languagePersianHint.
  ///
  /// In fa, this message translates to:
  /// **'تقویم شمسی • راست‌چین'**
  String get languagePersianHint;

  /// No description provided for @languageEnglish.
  ///
  /// In fa, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageEnglishHint.
  ///
  /// In fa, this message translates to:
  /// **'Gregorian Calendar • LTR'**
  String get languageEnglishHint;

  /// No description provided for @themeLabel.
  ///
  /// In fa, this message translates to:
  /// **'پوسته برنامه:'**
  String get themeLabel;

  /// No description provided for @themeLight.
  ///
  /// In fa, this message translates to:
  /// **'روشن'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In fa, this message translates to:
  /// **'تاریک'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In fa, this message translates to:
  /// **'سیستم'**
  String get themeSystem;

  /// No description provided for @setupSampleData.
  ///
  /// In fa, this message translates to:
  /// **'شروع با داده‌های نمونه'**
  String get setupSampleData;

  /// No description provided for @setupSampleDataHint.
  ///
  /// In fa, this message translates to:
  /// **'برای آشنایی با امکانات برنامه'**
  String get setupSampleDataHint;

  /// No description provided for @setupFinish.
  ///
  /// In fa, this message translates to:
  /// **'شروع استفاده'**
  String get setupFinish;

  /// No description provided for @lockTitle.
  ///
  /// In fa, this message translates to:
  /// **'ورود به کمپس‌لایف'**
  String get lockTitle;

  /// No description provided for @lockSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'پین ۴ رقمی را وارد کنید'**
  String get lockSubtitle;

  /// No description provided for @lockWrongPin.
  ///
  /// In fa, this message translates to:
  /// **'پین وارد شده اشتباه است'**
  String get lockWrongPin;

  /// No description provided for @lockBiometric.
  ///
  /// In fa, this message translates to:
  /// **'ورود با اثر انگشت'**
  String get lockBiometric;

  /// No description provided for @biometricReason.
  ///
  /// In fa, this message translates to:
  /// **'برای ورود به کمپس‌لایف هویت خود را تایید کنید'**
  String get biometricReason;

  /// No description provided for @pinSetupTitle.
  ///
  /// In fa, this message translates to:
  /// **'تعیین پین جدید'**
  String get pinSetupTitle;

  /// No description provided for @pinSetupSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'یک پین ۴ رقمی انتخاب کنید'**
  String get pinSetupSubtitle;

  /// No description provided for @pinConfirmTitle.
  ///
  /// In fa, this message translates to:
  /// **'تکرار پین'**
  String get pinConfirmTitle;

  /// No description provided for @pinConfirmSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'پین را دوباره وارد کنید'**
  String get pinConfirmSubtitle;

  /// No description provided for @pinMismatch.
  ///
  /// In fa, this message translates to:
  /// **'پین‌ها یکسان نیستند، دوباره تلاش کنید'**
  String get pinMismatch;

  /// No description provided for @pinEnabledMessage.
  ///
  /// In fa, this message translates to:
  /// **'ورود با پین فعال شد'**
  String get pinEnabledMessage;

  /// No description provided for @pinDisabledMessage.
  ///
  /// In fa, this message translates to:
  /// **'ورود با پین غیرفعال شد'**
  String get pinDisabledMessage;

  /// No description provided for @deleteDigit.
  ///
  /// In fa, this message translates to:
  /// **'حذف رقم'**
  String get deleteDigit;

  /// No description provided for @greeting.
  ///
  /// In fa, this message translates to:
  /// **'سلام، {name}'**
  String greeting(String name);

  /// No description provided for @greetingNoName.
  ///
  /// In fa, this message translates to:
  /// **'سلام!'**
  String get greetingNoName;

  /// No description provided for @kpiGpa.
  ///
  /// In fa, this message translates to:
  /// **'معدل کل'**
  String get kpiGpa;

  /// No description provided for @kpiCredits.
  ///
  /// In fa, this message translates to:
  /// **'واحدهای جاری'**
  String get kpiCredits;

  /// No description provided for @kpiCreditsValue.
  ///
  /// In fa, this message translates to:
  /// **'{count} واحد'**
  String kpiCreditsValue(int count);

  /// No description provided for @kpiTasks.
  ///
  /// In fa, this message translates to:
  /// **'تمرین‌های فعال'**
  String get kpiTasks;

  /// No description provided for @kpiTasksValue.
  ///
  /// In fa, this message translates to:
  /// **'{count} تمرین'**
  String kpiTasksValue(int count);

  /// No description provided for @todayClasses.
  ///
  /// In fa, this message translates to:
  /// **'کلاس‌های امروز ({count} جلسه)'**
  String todayClasses(int count);

  /// No description provided for @viewSchedule.
  ///
  /// In fa, this message translates to:
  /// **'مشاهده برنامه'**
  String get viewSchedule;

  /// No description provided for @deadlinesTitle.
  ///
  /// In fa, this message translates to:
  /// **'مهلت‌های نزدیک و تکالیف'**
  String get deadlinesTitle;

  /// No description provided for @allAssignments.
  ///
  /// In fa, this message translates to:
  /// **'همه تکالیف'**
  String get allAssignments;

  /// No description provided for @upcomingTitle.
  ///
  /// In fa, this message translates to:
  /// **'امتحان‌ها و رویدادهای نزدیک'**
  String get upcomingTitle;

  /// No description provided for @noClassesToday.
  ///
  /// In fa, this message translates to:
  /// **'امروز کلاسی ندارید'**
  String get noClassesToday;

  /// No description provided for @noClassesTodayBody.
  ///
  /// In fa, this message translates to:
  /// **'از فرصت امروز برای مرور درس‌ها و تکالیف استفاده کنید.'**
  String get noClassesTodayBody;

  /// No description provided for @noDeadlines.
  ///
  /// In fa, this message translates to:
  /// **'مهلت نزدیکی ندارید'**
  String get noDeadlines;

  /// No description provided for @daysLeft.
  ///
  /// In fa, this message translates to:
  /// **'{count} روز مانده'**
  String daysLeft(int count);

  /// No description provided for @hoursLeft.
  ///
  /// In fa, this message translates to:
  /// **'{count} ساعت مانده'**
  String hoursLeft(int count);

  /// No description provided for @dueToday.
  ///
  /// In fa, this message translates to:
  /// **'امروز'**
  String get dueToday;

  /// No description provided for @daysLeftUnit.
  ///
  /// In fa, this message translates to:
  /// **'روز مانده'**
  String get daysLeftUnit;

  /// No description provided for @progressOf.
  ///
  /// In fa, this message translates to:
  /// **'پیشرفت: {done} از {total}'**
  String progressOf(int done, int total);

  /// No description provided for @extendedUntil.
  ///
  /// In fa, this message translates to:
  /// **'تمدید تا {date}'**
  String extendedUntil(String date);

  /// No description provided for @dueOn.
  ///
  /// In fa, this message translates to:
  /// **'مهلت: {date}'**
  String dueOn(String date);

  /// No description provided for @quickAdd.
  ///
  /// In fa, this message translates to:
  /// **'ثبت سریع'**
  String get quickAdd;

  /// No description provided for @quickAddTitle.
  ///
  /// In fa, this message translates to:
  /// **'افزودن مورد جدید'**
  String get quickAddTitle;

  /// No description provided for @welcomeTitle.
  ///
  /// In fa, this message translates to:
  /// **'خوش‌آمدگویی به کمپس‌لایف'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In fa, this message translates to:
  /// **'مدیریت یکپارچه و آفلاین زندگی دانشگاهی. با افزودن اولین درس شروع کنید.'**
  String get welcomeBody;

  /// No description provided for @startAction.
  ///
  /// In fa, this message translates to:
  /// **'شروع'**
  String get startAction;

  /// No description provided for @noSemesterTitle.
  ///
  /// In fa, this message translates to:
  /// **'نیم‌سال فعالی ندارید'**
  String get noSemesterTitle;

  /// No description provided for @noSemesterBody.
  ///
  /// In fa, this message translates to:
  /// **'برای ثبت دروس و برنامه، ابتدا یک نیم‌سال تحصیلی تعریف کنید.'**
  String get noSemesterBody;

  /// No description provided for @notificationsTooltip.
  ///
  /// In fa, this message translates to:
  /// **'یادآورها و اعلان‌ها'**
  String get notificationsTooltip;

  /// No description provided for @searchTooltip.
  ///
  /// In fa, this message translates to:
  /// **'جستجوی سراسری'**
  String get searchTooltip;

  /// No description provided for @statusNotStarted.
  ///
  /// In fa, this message translates to:
  /// **'شروع‌نشده'**
  String get statusNotStarted;

  /// No description provided for @statusInProgress.
  ///
  /// In fa, this message translates to:
  /// **'در حال انجام'**
  String get statusInProgress;

  /// No description provided for @statusCompleted.
  ///
  /// In fa, this message translates to:
  /// **'تکمیل‌شده'**
  String get statusCompleted;

  /// No description provided for @statusOverdue.
  ///
  /// In fa, this message translates to:
  /// **'دیرکرده'**
  String get statusOverdue;

  /// No description provided for @statusExtended.
  ///
  /// In fa, this message translates to:
  /// **'دارای تمدید'**
  String get statusExtended;

  /// No description provided for @coursesTitle.
  ///
  /// In fa, this message translates to:
  /// **'دروس تحصیلی'**
  String get coursesTitle;

  /// No description provided for @coursesSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'{count} درس • {credits} واحد'**
  String coursesSubtitle(int count, int credits);

  /// No description provided for @searchCoursesHint.
  ///
  /// In fa, this message translates to:
  /// **'جستجوی نام درس، کد یا استاد...'**
  String get searchCoursesHint;

  /// No description provided for @filterAll.
  ///
  /// In fa, this message translates to:
  /// **'همه'**
  String get filterAll;

  /// No description provided for @filterToday.
  ///
  /// In fa, this message translates to:
  /// **'کلاس امروز'**
  String get filterToday;

  /// No description provided for @filterWithProject.
  ///
  /// In fa, this message translates to:
  /// **'دارای پروژه'**
  String get filterWithProject;

  /// No description provided for @filterWithExam.
  ///
  /// In fa, this message translates to:
  /// **'دارای آزمون'**
  String get filterWithExam;

  /// No description provided for @creditsValue.
  ///
  /// In fa, this message translates to:
  /// **'{count} واحد'**
  String creditsValue(int count);

  /// No description provided for @assignmentsCount.
  ///
  /// In fa, this message translates to:
  /// **'{count} تمرین'**
  String assignmentsCount(int count);

  /// No description provided for @projectsCount.
  ///
  /// In fa, this message translates to:
  /// **'{count} پروژه'**
  String projectsCount(int count);

  /// No description provided for @examsCount.
  ///
  /// In fa, this message translates to:
  /// **'{count} آزمون'**
  String examsCount(int count);

  /// No description provided for @noActivities.
  ///
  /// In fa, this message translates to:
  /// **'بدون فعالیت فعال'**
  String get noActivities;

  /// No description provided for @noCoursesTitle.
  ///
  /// In fa, this message translates to:
  /// **'فهرست دروس خالی'**
  String get noCoursesTitle;

  /// No description provided for @noCoursesBody.
  ///
  /// In fa, this message translates to:
  /// **'هنوز درسی برای این نیم‌سال تعریف نشده است.'**
  String get noCoursesBody;

  /// No description provided for @addCourse.
  ///
  /// In fa, this message translates to:
  /// **'افزودن درس'**
  String get addCourse;

  /// No description provided for @noResultsTitle.
  ///
  /// In fa, this message translates to:
  /// **'نتیجه‌ای یافت نشد'**
  String get noResultsTitle;

  /// No description provided for @noResultsBody.
  ///
  /// In fa, this message translates to:
  /// **'موردی مطابق با عبارت جستجو شده پیدا نشد.'**
  String get noResultsBody;

  /// No description provided for @courseFormNew.
  ///
  /// In fa, this message translates to:
  /// **'درس جدید'**
  String get courseFormNew;

  /// No description provided for @courseFormEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش درس'**
  String get courseFormEdit;

  /// No description provided for @fieldCourseTitle.
  ///
  /// In fa, this message translates to:
  /// **'نام درس'**
  String get fieldCourseTitle;

  /// No description provided for @fieldCourseTitleHint.
  ///
  /// In fa, this message translates to:
  /// **'مثال: ساختمان داده‌ها'**
  String get fieldCourseTitleHint;

  /// No description provided for @fieldCode.
  ///
  /// In fa, this message translates to:
  /// **'کد درس'**
  String get fieldCode;

  /// No description provided for @fieldInstructor.
  ///
  /// In fa, this message translates to:
  /// **'نام استاد'**
  String get fieldInstructor;

  /// No description provided for @fieldCredits.
  ///
  /// In fa, this message translates to:
  /// **'تعداد واحد'**
  String get fieldCredits;

  /// No description provided for @fieldRoom.
  ///
  /// In fa, this message translates to:
  /// **'محل برگزاری پیش‌فرض'**
  String get fieldRoom;

  /// No description provided for @fieldColor.
  ///
  /// In fa, this message translates to:
  /// **'رنگ اختصاصی درس'**
  String get fieldColor;

  /// No description provided for @deleteCourseTitle.
  ///
  /// In fa, this message translates to:
  /// **'حذف درس؟'**
  String get deleteCourseTitle;

  /// No description provided for @deleteCourseBody.
  ///
  /// In fa, this message translates to:
  /// **'تمام جلسات، تکالیف، پروژه‌ها و آزمون‌های این درس حذف خواهند شد.'**
  String get deleteCourseBody;

  /// No description provided for @tabOverview.
  ///
  /// In fa, this message translates to:
  /// **'نمای کلی'**
  String get tabOverview;

  /// No description provided for @tabAssignments.
  ///
  /// In fa, this message translates to:
  /// **'تمرین‌ها'**
  String get tabAssignments;

  /// No description provided for @tabProjects.
  ///
  /// In fa, this message translates to:
  /// **'پروژه‌ها'**
  String get tabProjects;

  /// No description provided for @tabExams.
  ///
  /// In fa, this message translates to:
  /// **'آزمون‌ها'**
  String get tabExams;

  /// No description provided for @courseCodeInstructor.
  ///
  /// In fa, this message translates to:
  /// **'کد درس {code} • {instructor}'**
  String courseCodeInstructor(String code, String instructor);

  /// No description provided for @overviewInstructor.
  ///
  /// In fa, this message translates to:
  /// **'استاد'**
  String get overviewInstructor;

  /// No description provided for @overviewCredits.
  ///
  /// In fa, this message translates to:
  /// **'تعداد واحد'**
  String get overviewCredits;

  /// No description provided for @overviewRoom.
  ///
  /// In fa, this message translates to:
  /// **'محل کلاس'**
  String get overviewRoom;

  /// No description provided for @overviewCode.
  ///
  /// In fa, this message translates to:
  /// **'کد درس'**
  String get overviewCode;

  /// No description provided for @overviewSessions.
  ///
  /// In fa, this message translates to:
  /// **'جلسات هفتگی'**
  String get overviewSessions;

  /// No description provided for @overviewActivity.
  ///
  /// In fa, this message translates to:
  /// **'خلاصه فعالیت‌ها'**
  String get overviewActivity;

  /// No description provided for @noSessions.
  ///
  /// In fa, this message translates to:
  /// **'جلسه‌ای برای این درس ثبت نشده است'**
  String get noSessions;

  /// No description provided for @addSession.
  ///
  /// In fa, this message translates to:
  /// **'افزودن جلسه'**
  String get addSession;

  /// No description provided for @officialDeadline.
  ///
  /// In fa, this message translates to:
  /// **'مهلت رسمی: {date}'**
  String officialDeadline(String date);

  /// No description provided for @checklistProgress.
  ///
  /// In fa, this message translates to:
  /// **'چک‌لیست سوالات ({done} از {total}):'**
  String checklistProgress(int done, int total);

  /// No description provided for @extendAction.
  ///
  /// In fa, this message translates to:
  /// **'تمدید مهلت'**
  String get extendAction;

  /// No description provided for @markComplete.
  ///
  /// In fa, this message translates to:
  /// **'تکمیل شد'**
  String get markComplete;

  /// No description provided for @reopen.
  ///
  /// In fa, this message translates to:
  /// **'بازگشایی مجدد'**
  String get reopen;

  /// No description provided for @extensionHistory.
  ///
  /// In fa, this message translates to:
  /// **'سابقه تمدید مهلت'**
  String get extensionHistory;

  /// No description provided for @extensionEntry.
  ///
  /// In fa, this message translates to:
  /// **'از {from} به {to}'**
  String extensionEntry(String from, String to);

  /// No description provided for @addAssignment.
  ///
  /// In fa, this message translates to:
  /// **'افزودن تمرین'**
  String get addAssignment;

  /// No description provided for @noAssignmentsTitle.
  ///
  /// In fa, this message translates to:
  /// **'تمرینی ثبت نشده'**
  String get noAssignmentsTitle;

  /// No description provided for @noAssignmentsBody.
  ///
  /// In fa, this message translates to:
  /// **'تکالیف این درس را با چک‌لیست سوالات ثبت و پیگیری کنید.'**
  String get noAssignmentsBody;

  /// No description provided for @assignmentFormNew.
  ///
  /// In fa, this message translates to:
  /// **'تمرین جدید'**
  String get assignmentFormNew;

  /// No description provided for @assignmentFormEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش تمرین'**
  String get assignmentFormEdit;

  /// No description provided for @fieldTitle.
  ///
  /// In fa, this message translates to:
  /// **'عنوان'**
  String get fieldTitle;

  /// No description provided for @fieldDescription.
  ///
  /// In fa, this message translates to:
  /// **'توضیحات'**
  String get fieldDescription;

  /// No description provided for @fieldDeadline.
  ///
  /// In fa, this message translates to:
  /// **'مهلت تحویل'**
  String get fieldDeadline;

  /// No description provided for @fieldCourse.
  ///
  /// In fa, this message translates to:
  /// **'درس'**
  String get fieldCourse;

  /// No description provided for @checklistItems.
  ///
  /// In fa, this message translates to:
  /// **'چک‌لیست سوالات'**
  String get checklistItems;

  /// No description provided for @addChecklistItem.
  ///
  /// In fa, this message translates to:
  /// **'افزودن سوال'**
  String get addChecklistItem;

  /// No description provided for @checklistItemHint.
  ///
  /// In fa, this message translates to:
  /// **'مثال: سوال ۱'**
  String get checklistItemHint;

  /// No description provided for @deleteAssignmentTitle.
  ///
  /// In fa, this message translates to:
  /// **'حذف تمرین؟'**
  String get deleteAssignmentTitle;

  /// No description provided for @deleteAssignmentBody.
  ///
  /// In fa, this message translates to:
  /// **'این تمرین به همراه چک‌لیست و سابقه تمدید آن حذف خواهد شد.'**
  String get deleteAssignmentBody;

  /// No description provided for @addProject.
  ///
  /// In fa, this message translates to:
  /// **'افزودن پروژه'**
  String get addProject;

  /// No description provided for @noProjectsTitle.
  ///
  /// In fa, this message translates to:
  /// **'پروژه‌ای ثبت نشده'**
  String get noProjectsTitle;

  /// No description provided for @noProjectsBody.
  ///
  /// In fa, this message translates to:
  /// **'پروژه‌های چندمرحله‌ای را به فازهای کوچک‌تر و قابل مدیریت تقسیم کنید.'**
  String get noProjectsBody;

  /// No description provided for @projectFormNew.
  ///
  /// In fa, this message translates to:
  /// **'پروژه جدید'**
  String get projectFormNew;

  /// No description provided for @projectFormEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش پروژه'**
  String get projectFormEdit;

  /// No description provided for @phases.
  ///
  /// In fa, this message translates to:
  /// **'فازهای پروژه'**
  String get phases;

  /// No description provided for @addPhase.
  ///
  /// In fa, this message translates to:
  /// **'افزودن فاز'**
  String get addPhase;

  /// No description provided for @phaseTitleHint.
  ///
  /// In fa, this message translates to:
  /// **'عنوان فاز {number}'**
  String phaseTitleHint(int number);

  /// No description provided for @phaseOf.
  ///
  /// In fa, this message translates to:
  /// **'فاز {current} از {total}'**
  String phaseOf(int current, int total);

  /// No description provided for @phaseDeadline.
  ///
  /// In fa, this message translates to:
  /// **'تحویل: {date}'**
  String phaseDeadline(String date);

  /// No description provided for @addTask.
  ///
  /// In fa, this message translates to:
  /// **'افزودن وظیفه'**
  String get addTask;

  /// No description provided for @taskHint.
  ///
  /// In fa, this message translates to:
  /// **'وظیفه جدید...'**
  String get taskHint;

  /// No description provided for @markPhaseDone.
  ///
  /// In fa, this message translates to:
  /// **'تکمیل فاز'**
  String get markPhaseDone;

  /// No description provided for @phaseCompleted.
  ///
  /// In fa, this message translates to:
  /// **'فاز تکمیل شد'**
  String get phaseCompleted;

  /// No description provided for @allPhasesDone.
  ///
  /// In fa, this message translates to:
  /// **'همه فازها تکمیل شده‌اند'**
  String get allPhasesDone;

  /// No description provided for @needOnePhase.
  ///
  /// In fa, this message translates to:
  /// **'حداقل یک فاز تعریف کنید'**
  String get needOnePhase;

  /// No description provided for @deleteProjectTitle.
  ///
  /// In fa, this message translates to:
  /// **'حذف پروژه؟'**
  String get deleteProjectTitle;

  /// No description provided for @deleteProjectBody.
  ///
  /// In fa, this message translates to:
  /// **'این پروژه با تمام فازها و وظایف آن حذف خواهد شد.'**
  String get deleteProjectBody;

  /// No description provided for @addExam.
  ///
  /// In fa, this message translates to:
  /// **'افزودن آزمون'**
  String get addExam;

  /// No description provided for @noExamsTitle.
  ///
  /// In fa, this message translates to:
  /// **'آزمونی ثبت نشده'**
  String get noExamsTitle;

  /// No description provided for @noExamsBody.
  ///
  /// In fa, this message translates to:
  /// **'میان‌ترم، پایان‌ترم و کوییزهای این درس را ثبت کنید.'**
  String get noExamsBody;

  /// No description provided for @examFormNew.
  ///
  /// In fa, this message translates to:
  /// **'آزمون جدید'**
  String get examFormNew;

  /// No description provided for @examFormEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش آزمون'**
  String get examFormEdit;

  /// No description provided for @examTypeMidterm.
  ///
  /// In fa, this message translates to:
  /// **'میان‌ترم'**
  String get examTypeMidterm;

  /// No description provided for @examTypeFinal.
  ///
  /// In fa, this message translates to:
  /// **'پایان‌ترم'**
  String get examTypeFinal;

  /// No description provided for @examTypeQuiz.
  ///
  /// In fa, this message translates to:
  /// **'کوییز'**
  String get examTypeQuiz;

  /// No description provided for @fieldExamType.
  ///
  /// In fa, this message translates to:
  /// **'نوع ارزیابی'**
  String get fieldExamType;

  /// No description provided for @fieldDate.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ'**
  String get fieldDate;

  /// No description provided for @fieldTime.
  ///
  /// In fa, this message translates to:
  /// **'ساعت'**
  String get fieldTime;

  /// No description provided for @fieldExamRoom.
  ///
  /// In fa, this message translates to:
  /// **'محل برگزاری'**
  String get fieldExamRoom;

  /// No description provided for @fieldSeat.
  ///
  /// In fa, this message translates to:
  /// **'شماره صندلی'**
  String get fieldSeat;

  /// No description provided for @fieldTopics.
  ///
  /// In fa, this message translates to:
  /// **'محدوده مطالب'**
  String get fieldTopics;

  /// No description provided for @fieldTopicsHint.
  ///
  /// In fa, this message translates to:
  /// **'مباحث را با ویرگول جدا کنید'**
  String get fieldTopicsHint;

  /// No description provided for @prepLevel.
  ///
  /// In fa, this message translates to:
  /// **'میزان آمادگی: {percent}٪'**
  String prepLevel(int percent);

  /// No description provided for @examTitle.
  ///
  /// In fa, this message translates to:
  /// **'{type} {course}'**
  String examTitle(String type, String course);

  /// No description provided for @seatValue.
  ///
  /// In fa, this message translates to:
  /// **'صندلی {seat}'**
  String seatValue(String seat);

  /// No description provided for @examHeld.
  ///
  /// In fa, this message translates to:
  /// **'برگزار شده'**
  String get examHeld;

  /// No description provided for @deleteExamTitle.
  ///
  /// In fa, this message translates to:
  /// **'حذف آزمون؟'**
  String get deleteExamTitle;

  /// No description provided for @deleteExamBody.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات این آزمون حذف خواهد شد.'**
  String get deleteExamBody;

  /// No description provided for @extendSheetTitle.
  ///
  /// In fa, this message translates to:
  /// **'تمدید مهلت تحویل'**
  String get extendSheetTitle;

  /// No description provided for @originalDeadline.
  ///
  /// In fa, this message translates to:
  /// **'مهلت اولیه: {date}'**
  String originalDeadline(String date);

  /// No description provided for @newDeadline.
  ///
  /// In fa, this message translates to:
  /// **'مهلت جدید: {date}'**
  String newDeadline(String date);

  /// No description provided for @pickNewDeadline.
  ///
  /// In fa, this message translates to:
  /// **'انتخاب مهلت جدید'**
  String get pickNewDeadline;

  /// No description provided for @extendReasonLabel.
  ///
  /// In fa, this message translates to:
  /// **'دلیل تمدید یا توضیحات تکمیلی:'**
  String get extendReasonLabel;

  /// No description provided for @extendReasonHint.
  ///
  /// In fa, this message translates to:
  /// **'مثال: هماهنگی با استاد جهت تکمیل پیاده‌سازی'**
  String get extendReasonHint;

  /// No description provided for @extendConfirm.
  ///
  /// In fa, this message translates to:
  /// **'ثبت تمدید مهلت'**
  String get extendConfirm;

  /// No description provided for @extendSuccess.
  ///
  /// In fa, this message translates to:
  /// **'مهلت تمرین با موفقیت تا {date} تمدید شد'**
  String extendSuccess(String date);

  /// No description provided for @extendMustBeLater.
  ///
  /// In fa, this message translates to:
  /// **'مهلت جدید باید بعد از مهلت فعلی باشد'**
  String get extendMustBeLater;

  /// No description provided for @timetableTitle.
  ///
  /// In fa, this message translates to:
  /// **'برنامه هفتگی کلاس‌ها'**
  String get timetableTitle;

  /// No description provided for @currentTime.
  ///
  /// In fa, this message translates to:
  /// **'زمان جاری {time}'**
  String currentTime(String time);

  /// No description provided for @noClassesDay.
  ///
  /// In fa, this message translates to:
  /// **'برای این روز کلاسی ثبت نشده است'**
  String get noClassesDay;

  /// No description provided for @sessionFormNew.
  ///
  /// In fa, this message translates to:
  /// **'جلسه جدید'**
  String get sessionFormNew;

  /// No description provided for @sessionFormEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش جلسه'**
  String get sessionFormEdit;

  /// No description provided for @fieldDay.
  ///
  /// In fa, this message translates to:
  /// **'روز هفته'**
  String get fieldDay;

  /// No description provided for @fieldStart.
  ///
  /// In fa, this message translates to:
  /// **'ساعت شروع'**
  String get fieldStart;

  /// No description provided for @fieldEnd.
  ///
  /// In fa, this message translates to:
  /// **'ساعت پایان'**
  String get fieldEnd;

  /// No description provided for @fieldClassroom.
  ///
  /// In fa, this message translates to:
  /// **'محل برگزاری'**
  String get fieldClassroom;

  /// No description provided for @sessionConflict.
  ///
  /// In fa, this message translates to:
  /// **'این جلسه با کلاس «{course}» تداخل زمانی دارد'**
  String sessionConflict(String course);

  /// No description provided for @endBeforeStart.
  ///
  /// In fa, this message translates to:
  /// **'ساعت پایان باید بعد از ساعت شروع باشد'**
  String get endBeforeStart;

  /// No description provided for @deleteSessionTitle.
  ///
  /// In fa, this message translates to:
  /// **'حذف جلسه؟'**
  String get deleteSessionTitle;

  /// No description provided for @deleteSessionBody.
  ///
  /// In fa, this message translates to:
  /// **'این جلسه از برنامه هفتگی حذف خواهد شد.'**
  String get deleteSessionBody;

  /// No description provided for @weekView.
  ///
  /// In fa, this message translates to:
  /// **'نمای کل هفته'**
  String get weekView;

  /// No description provided for @dayView.
  ///
  /// In fa, this message translates to:
  /// **'نمای روزانه'**
  String get dayView;

  /// No description provided for @emptyTimetableTitle.
  ///
  /// In fa, this message translates to:
  /// **'برنامه هفتگی خالی'**
  String get emptyTimetableTitle;

  /// No description provided for @emptyTimetableBody.
  ///
  /// In fa, this message translates to:
  /// **'با افزودن ساعات تشکیل کلاس‌ها، جدول زمانی خود را بسازید.'**
  String get emptyTimetableBody;

  /// No description provided for @needCourseFirst.
  ///
  /// In fa, this message translates to:
  /// **'ابتدا یک درس اضافه کنید'**
  String get needCourseFirst;

  /// No description provided for @sessionTime.
  ///
  /// In fa, this message translates to:
  /// **'{start} تا {end}'**
  String sessionTime(String start, String end);

  /// No description provided for @calendarTitle.
  ///
  /// In fa, this message translates to:
  /// **'تقویم دانشگاهی'**
  String get calendarTitle;

  /// No description provided for @calendarSystemName.
  ///
  /// In fa, this message translates to:
  /// **'هجری شمسی'**
  String get calendarSystemName;

  /// No description provided for @agendaFor.
  ///
  /// In fa, this message translates to:
  /// **'رویدادها و برنامه‌های {date}'**
  String agendaFor(String date);

  /// No description provided for @noAgenda.
  ///
  /// In fa, this message translates to:
  /// **'برای این روز موردی ثبت نشده است'**
  String get noAgenda;

  /// No description provided for @monthView.
  ///
  /// In fa, this message translates to:
  /// **'ماهانه'**
  String get monthView;

  /// No description provided for @weekViewShort.
  ///
  /// In fa, this message translates to:
  /// **'هفتگی'**
  String get weekViewShort;

  /// No description provided for @today.
  ///
  /// In fa, this message translates to:
  /// **'امروز'**
  String get today;

  /// No description provided for @previousPeriod.
  ///
  /// In fa, this message translates to:
  /// **'قبلی'**
  String get previousPeriod;

  /// No description provided for @nextPeriod.
  ///
  /// In fa, this message translates to:
  /// **'بعدی'**
  String get nextPeriod;

  /// No description provided for @kindClass.
  ///
  /// In fa, this message translates to:
  /// **'کلاس'**
  String get kindClass;

  /// No description provided for @kindAssignment.
  ///
  /// In fa, this message translates to:
  /// **'تمرین'**
  String get kindAssignment;

  /// No description provided for @kindExam.
  ///
  /// In fa, this message translates to:
  /// **'آزمون'**
  String get kindExam;

  /// No description provided for @kindProject.
  ///
  /// In fa, this message translates to:
  /// **'پروژه'**
  String get kindProject;

  /// No description provided for @kindEvent.
  ///
  /// In fa, this message translates to:
  /// **'رویداد'**
  String get kindEvent;

  /// No description provided for @classTitle.
  ///
  /// In fa, this message translates to:
  /// **'کلاس {course}'**
  String classTitle(String course);

  /// No description provided for @deadlineTitle.
  ///
  /// In fa, this message translates to:
  /// **'مهلت {title}'**
  String deadlineTitle(String title);

  /// No description provided for @allCourses.
  ///
  /// In fa, this message translates to:
  /// **'همه دروس'**
  String get allCourses;

  /// No description provided for @addEvent.
  ///
  /// In fa, this message translates to:
  /// **'افزودن رویداد'**
  String get addEvent;

  /// No description provided for @eventFormNew.
  ///
  /// In fa, this message translates to:
  /// **'رویداد جدید'**
  String get eventFormNew;

  /// No description provided for @eventFormEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش رویداد'**
  String get eventFormEdit;

  /// No description provided for @fieldCategory.
  ///
  /// In fa, this message translates to:
  /// **'دسته‌بندی'**
  String get fieldCategory;

  /// No description provided for @fieldLocation.
  ///
  /// In fa, this message translates to:
  /// **'مکان یا لینک'**
  String get fieldLocation;

  /// No description provided for @fieldOrganizer.
  ///
  /// In fa, this message translates to:
  /// **'برگزارکننده'**
  String get fieldOrganizer;

  /// No description provided for @fieldReminder.
  ///
  /// In fa, this message translates to:
  /// **'یادآوری قبل از رویداد'**
  String get fieldReminder;

  /// No description provided for @categoryAcademic.
  ///
  /// In fa, this message translates to:
  /// **'آموزشی'**
  String get categoryAcademic;

  /// No description provided for @categoryWorkshop.
  ///
  /// In fa, this message translates to:
  /// **'کارگاه'**
  String get categoryWorkshop;

  /// No description provided for @categorySeminar.
  ///
  /// In fa, this message translates to:
  /// **'سمینار'**
  String get categorySeminar;

  /// No description provided for @categoryCultural.
  ///
  /// In fa, this message translates to:
  /// **'فرهنگی'**
  String get categoryCultural;

  /// No description provided for @categorySports.
  ///
  /// In fa, this message translates to:
  /// **'ورزشی'**
  String get categorySports;

  /// No description provided for @categoryPersonal.
  ///
  /// In fa, this message translates to:
  /// **'شخصی'**
  String get categoryPersonal;

  /// No description provided for @categoryOther.
  ///
  /// In fa, this message translates to:
  /// **'سایر'**
  String get categoryOther;

  /// No description provided for @deleteEventTitle.
  ///
  /// In fa, this message translates to:
  /// **'حذف رویداد؟'**
  String get deleteEventTitle;

  /// No description provided for @deleteEventBody.
  ///
  /// In fa, this message translates to:
  /// **'این رویداد و یادآور آن حذف خواهد شد.'**
  String get deleteEventBody;

  /// No description provided for @reminderOn.
  ///
  /// In fa, this message translates to:
  /// **'یادآور فعال'**
  String get reminderOn;

  /// No description provided for @profileTitle.
  ///
  /// In fa, this message translates to:
  /// **'پروفایل دانشجو'**
  String get profileTitle;

  /// No description provided for @profileSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'حساب کاربری و تنظیمات'**
  String get profileSubtitle;

  /// No description provided for @profileNoName.
  ///
  /// In fa, this message translates to:
  /// **'دانشجوی کمپس‌لایف'**
  String get profileNoName;

  /// No description provided for @studentNumberValue.
  ///
  /// In fa, this message translates to:
  /// **'شماره دانشجویی: {number}'**
  String studentNumberValue(String number);

  /// No description provided for @gpaValue.
  ///
  /// In fa, this message translates to:
  /// **'معدل {gpa}'**
  String gpaValue(String gpa);

  /// No description provided for @entryYearValue.
  ///
  /// In fa, this message translates to:
  /// **'ورودی {year}'**
  String entryYearValue(String year);

  /// No description provided for @settingTheme.
  ///
  /// In fa, this message translates to:
  /// **'پوسته ظاهری'**
  String get settingTheme;

  /// No description provided for @settingSemesters.
  ///
  /// In fa, this message translates to:
  /// **'مدیریت نیم‌سال‌ها'**
  String get settingSemesters;

  /// No description provided for @settingLanguage.
  ///
  /// In fa, this message translates to:
  /// **'زبان و تقویم'**
  String get settingLanguage;

  /// No description provided for @languageValueFa.
  ///
  /// In fa, this message translates to:
  /// **'فارسی'**
  String get languageValueFa;

  /// No description provided for @languageValueEn.
  ///
  /// In fa, this message translates to:
  /// **'English'**
  String get languageValueEn;

  /// No description provided for @settingBackup.
  ///
  /// In fa, this message translates to:
  /// **'پشتیبان‌گیری آفلاین'**
  String get settingBackup;

  /// No description provided for @settingBackupValue.
  ///
  /// In fa, this message translates to:
  /// **'پشتیبان و بازیابی'**
  String get settingBackupValue;

  /// No description provided for @sectionSecurity.
  ///
  /// In fa, this message translates to:
  /// **'امنیت و ورود'**
  String get sectionSecurity;

  /// No description provided for @sectionPreferences.
  ///
  /// In fa, this message translates to:
  /// **'اعلان‌ها و تقویم'**
  String get sectionPreferences;

  /// No description provided for @settingPin.
  ///
  /// In fa, this message translates to:
  /// **'ورود با پین'**
  String get settingPin;

  /// No description provided for @settingBiometric.
  ///
  /// In fa, this message translates to:
  /// **'ورود با اثر انگشت'**
  String get settingBiometric;

  /// No description provided for @switchOn.
  ///
  /// In fa, this message translates to:
  /// **'فعال'**
  String get switchOn;

  /// No description provided for @switchOff.
  ///
  /// In fa, this message translates to:
  /// **'غیرفعال'**
  String get switchOff;

  /// No description provided for @settingNotifications.
  ///
  /// In fa, this message translates to:
  /// **'اعلان‌های یادآوری'**
  String get settingNotifications;

  /// No description provided for @settingReminder.
  ///
  /// In fa, this message translates to:
  /// **'زمان پیش‌فرض یادآوری'**
  String get settingReminder;

  /// No description provided for @reminderMinutesValue.
  ///
  /// In fa, this message translates to:
  /// **'{count} دقیقه قبل'**
  String reminderMinutesValue(int count);

  /// No description provided for @reminderHoursValue.
  ///
  /// In fa, this message translates to:
  /// **'{count} ساعت قبل'**
  String reminderHoursValue(int count);

  /// No description provided for @reminderDayValue.
  ///
  /// In fa, this message translates to:
  /// **'یک روز قبل'**
  String get reminderDayValue;

  /// No description provided for @settingWeekStart.
  ///
  /// In fa, this message translates to:
  /// **'روز آغاز هفته'**
  String get settingWeekStart;

  /// No description provided for @editProfile.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش پروفایل'**
  String get editProfile;

  /// No description provided for @fieldName.
  ///
  /// In fa, this message translates to:
  /// **'نام و نام خانوادگی'**
  String get fieldName;

  /// No description provided for @fieldMajor.
  ///
  /// In fa, this message translates to:
  /// **'رشته تحصیلی'**
  String get fieldMajor;

  /// No description provided for @fieldFaculty.
  ///
  /// In fa, this message translates to:
  /// **'دانشکده'**
  String get fieldFaculty;

  /// No description provided for @fieldStudentNumber.
  ///
  /// In fa, this message translates to:
  /// **'شماره دانشجویی'**
  String get fieldStudentNumber;

  /// No description provided for @fieldEntryYear.
  ///
  /// In fa, this message translates to:
  /// **'سال ورود'**
  String get fieldEntryYear;

  /// No description provided for @biometricUnavailable.
  ///
  /// In fa, this message translates to:
  /// **'حسگر اثر انگشت روی این دستگاه در دسترس یا تنظیم نشده است'**
  String get biometricUnavailable;

  /// No description provided for @biometricNeedsPin.
  ///
  /// In fa, this message translates to:
  /// **'ابتدا ورود با پین را فعال کنید'**
  String get biometricNeedsPin;

  /// No description provided for @notificationsDenied.
  ///
  /// In fa, this message translates to:
  /// **'اجازه نمایش اعلان داده نشد'**
  String get notificationsDenied;

  /// No description provided for @notificationsTitle.
  ///
  /// In fa, this message translates to:
  /// **'مرکز یادآورها و اعلان‌ها'**
  String get notificationsTitle;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'اعلان‌های محلی دستگاه'**
  String get notificationsSubtitle;

  /// No description provided for @classInMinutes.
  ///
  /// In fa, this message translates to:
  /// **'کلاس در {count} دقیقه آینده'**
  String classInMinutes(int count);

  /// No description provided for @classNow.
  ///
  /// In fa, this message translates to:
  /// **'کلاس در حال برگزاری'**
  String get classNow;

  /// No description provided for @classLaterToday.
  ///
  /// In fa, this message translates to:
  /// **'کلاس امروز ساعت {time}'**
  String classLaterToday(String time);

  /// No description provided for @deadlineTodayAt.
  ///
  /// In fa, this message translates to:
  /// **'مهلت تحویل امروز ساعت {time}'**
  String deadlineTodayAt(String time);

  /// No description provided for @deadlineTomorrowAt.
  ///
  /// In fa, this message translates to:
  /// **'مهلت تحویل فردا ساعت {time}'**
  String deadlineTomorrowAt(String time);

  /// No description provided for @deadlineInDays.
  ///
  /// In fa, this message translates to:
  /// **'مهلت تحویل تا {count} روز دیگر'**
  String deadlineInDays(int count);

  /// No description provided for @deadlinePassed.
  ///
  /// In fa, this message translates to:
  /// **'مهلت تحویل گذشته است'**
  String get deadlinePassed;

  /// No description provided for @examCountdown.
  ///
  /// In fa, this message translates to:
  /// **'یادآور آزمون {type}'**
  String examCountdown(String type);

  /// No description provided for @eventUpcoming.
  ///
  /// In fa, this message translates to:
  /// **'رویداد پیش رو'**
  String get eventUpcoming;

  /// No description provided for @backupDone.
  ///
  /// In fa, this message translates to:
  /// **'پشتیبان‌گیری موفق محلی'**
  String get backupDone;

  /// No description provided for @backupDoneBody.
  ///
  /// In fa, this message translates to:
  /// **'فایل پشتیبان با موفقیت در دستگاه ذخیره شد'**
  String get backupDoneBody;

  /// No description provided for @inMinutes.
  ///
  /// In fa, this message translates to:
  /// **'{count} دقیقه دیگر'**
  String inMinutes(int count);

  /// No description provided for @inHours.
  ///
  /// In fa, this message translates to:
  /// **'{count} ساعت دیگر'**
  String inHours(int count);

  /// No description provided for @inDays.
  ///
  /// In fa, this message translates to:
  /// **'{count} روز مانده'**
  String inDays(int count);

  /// No description provided for @nowLabel.
  ///
  /// In fa, this message translates to:
  /// **'هم‌اکنون'**
  String get nowLabel;

  /// No description provided for @yesterday.
  ///
  /// In fa, this message translates to:
  /// **'دیروز'**
  String get yesterday;

  /// No description provided for @daysAgo.
  ///
  /// In fa, this message translates to:
  /// **'{count} روز پیش'**
  String daysAgo(int count);

  /// No description provided for @noNotificationsTitle.
  ///
  /// In fa, this message translates to:
  /// **'اعلان تازه‌ای ندارید'**
  String get noNotificationsTitle;

  /// No description provided for @noNotificationsBody.
  ///
  /// In fa, this message translates to:
  /// **'یادآورهای کلاس‌ها، مهلت‌ها و آزمون‌ها اینجا نمایش داده می‌شوند.'**
  String get noNotificationsBody;

  /// No description provided for @notificationChannel.
  ///
  /// In fa, this message translates to:
  /// **'یادآورهای کمپس‌لایف'**
  String get notificationChannel;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In fa, this message translates to:
  /// **'یادآور کلاس‌ها، مهلت تکالیف، آزمون‌ها و رویدادها'**
  String get notificationChannelDescription;

  /// No description provided for @notifyClassTitle.
  ///
  /// In fa, this message translates to:
  /// **'کلاس {course}'**
  String notifyClassTitle(String course);

  /// No description provided for @notifyClassBody.
  ///
  /// In fa, this message translates to:
  /// **'ساعت {time} • {room}'**
  String notifyClassBody(String time, String room);

  /// No description provided for @notifyDeadlineTitle.
  ///
  /// In fa, this message translates to:
  /// **'مهلت تحویل: {title}'**
  String notifyDeadlineTitle(String title);

  /// No description provided for @notifyDeadlineBody.
  ///
  /// In fa, this message translates to:
  /// **'{course} • تا {date}'**
  String notifyDeadlineBody(String course, String date);

  /// No description provided for @notifyExamTitle.
  ///
  /// In fa, this message translates to:
  /// **'آزمون پیش رو: {title}'**
  String notifyExamTitle(String title);

  /// No description provided for @notifyEventTitle.
  ///
  /// In fa, this message translates to:
  /// **'رویداد: {title}'**
  String notifyEventTitle(String title);

  /// No description provided for @notifyAtPlace.
  ///
  /// In fa, this message translates to:
  /// **'{date} • {place}'**
  String notifyAtPlace(String date, String place);

  /// No description provided for @semestersTitle.
  ///
  /// In fa, this message translates to:
  /// **'مدیریت نیم‌سال‌های تحصیلی'**
  String get semestersTitle;

  /// No description provided for @semestersSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'آرشیو و انتقال ترم'**
  String get semestersSubtitle;

  /// No description provided for @activeTag.
  ///
  /// In fa, this message translates to:
  /// **'ترم جاری'**
  String get activeTag;

  /// No description provided for @semesterStats.
  ///
  /// In fa, this message translates to:
  /// **'تعداد دروس: {courses} درس • کل واحدها: {credits} واحد'**
  String semesterStats(int courses, int credits);

  /// No description provided for @endSemester.
  ///
  /// In fa, this message translates to:
  /// **'اتمام و آرشیو نیم‌سال'**
  String get endSemester;

  /// No description provided for @pastSemesters.
  ///
  /// In fa, this message translates to:
  /// **'نیم‌سال‌های آرشیو شده پیشین:'**
  String get pastSemesters;

  /// No description provided for @pastStats.
  ///
  /// In fa, this message translates to:
  /// **'معدل: {gpa} • {credits} واحد • {courses} درس'**
  String pastStats(String gpa, int credits, int courses);

  /// No description provided for @noGpa.
  ///
  /// In fa, this message translates to:
  /// **'ثبت نشده'**
  String get noGpa;

  /// No description provided for @newSemester.
  ///
  /// In fa, this message translates to:
  /// **'تعریف نیم‌سال تحصیلی جدید'**
  String get newSemester;

  /// No description provided for @noPastSemesters.
  ///
  /// In fa, this message translates to:
  /// **'هنوز نیم‌سالی آرشیو نشده است'**
  String get noPastSemesters;

  /// No description provided for @deleteSemesterTitle.
  ///
  /// In fa, this message translates to:
  /// **'حذف نیم‌سال آرشیو شده؟'**
  String get deleteSemesterTitle;

  /// No description provided for @deleteSemesterBody.
  ///
  /// In fa, this message translates to:
  /// **'این نیم‌سال به همراه تمام دروس و فعالیت‌های آن برای همیشه حذف می‌شود.'**
  String get deleteSemesterBody;

  /// No description provided for @endSemesterTitle.
  ///
  /// In fa, this message translates to:
  /// **'اتمام و آرشیو نیم‌سال تحصیلی؟'**
  String get endSemesterTitle;

  /// No description provided for @endSemesterBody.
  ///
  /// In fa, this message translates to:
  /// **'دروس و فعالیت‌های این ترم در حافظه دستگاه آرشیو شده و ترم جدید با اطلاعات خالی آغاز می‌شود. فعالیت‌های ناتمام به ترم جدید منتقل نمی‌شوند.'**
  String get endSemesterBody;

  /// No description provided for @archiveAndStart.
  ///
  /// In fa, this message translates to:
  /// **'آرشیو و شروع ترم جدید'**
  String get archiveAndStart;

  /// No description provided for @semesterFormTitle.
  ///
  /// In fa, this message translates to:
  /// **'نیم‌سال جدید'**
  String get semesterFormTitle;

  /// No description provided for @semesterEditTitle.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش نیم‌سال'**
  String get semesterEditTitle;

  /// No description provided for @fieldSemesterTitle.
  ///
  /// In fa, this message translates to:
  /// **'عنوان نیم‌سال'**
  String get fieldSemesterTitle;

  /// No description provided for @fieldSemesterTitleHint.
  ///
  /// In fa, this message translates to:
  /// **'مثال: نیم‌سال دوم ۱۴۰۵-۱۴۰۶'**
  String get fieldSemesterTitleHint;

  /// No description provided for @fieldStartDate.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ شروع'**
  String get fieldStartDate;

  /// No description provided for @fieldEndDate.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ پایان'**
  String get fieldEndDate;

  /// No description provided for @fieldTermGpa.
  ///
  /// In fa, this message translates to:
  /// **'معدل این ترم'**
  String get fieldTermGpa;

  /// No description provided for @invalidGpa.
  ///
  /// In fa, this message translates to:
  /// **'معدل باید عددی بین ۰ تا ۲۰ باشد'**
  String get invalidGpa;

  /// No description provided for @endAfterStart.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ پایان باید بعد از تاریخ شروع باشد'**
  String get endAfterStart;

  /// No description provided for @archivedTag.
  ///
  /// In fa, this message translates to:
  /// **'آرشیو'**
  String get archivedTag;

  /// No description provided for @semesterArchived.
  ///
  /// In fa, this message translates to:
  /// **'نیم‌سال آرشیو شد و ترم جدید آغاز شد'**
  String get semesterArchived;

  /// No description provided for @semesterCreated.
  ///
  /// In fa, this message translates to:
  /// **'نیم‌سال جدید ایجاد شد'**
  String get semesterCreated;

  /// No description provided for @archivedReadOnly.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات این نیم‌سال برای مراجعه نگهداری می‌شود.'**
  String get archivedReadOnly;

  /// No description provided for @replaceActiveWarning.
  ///
  /// In fa, this message translates to:
  /// **'نیم‌سال جاری پیش از ایجاد ترم جدید آرشیو خواهد شد.'**
  String get replaceActiveWarning;

  /// No description provided for @dataTitle.
  ///
  /// In fa, this message translates to:
  /// **'مدیریت پایگاه داده و داده‌ها'**
  String get dataTitle;

  /// No description provided for @dataSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره‌سازی کاملاً آفلاین SQLite'**
  String get dataSubtitle;

  /// No description provided for @privacyTitle.
  ///
  /// In fa, this message translates to:
  /// **'حریم خصوصی ۱۰۰٪ و بدون سرور'**
  String get privacyTitle;

  /// No description provided for @privacyBody.
  ///
  /// In fa, this message translates to:
  /// **'تمام اطلاعات در پایگاه داده SQLite گوشی شما ذخیره شده و هیچ داده‌ای به سرور ارسال نمی‌شود.'**
  String get privacyBody;

  /// No description provided for @storageTitle.
  ///
  /// In fa, this message translates to:
  /// **'وضعیت حافظه محلی:'**
  String get storageTitle;

  /// No description provided for @storageStats.
  ///
  /// In fa, this message translates to:
  /// **'حجم دیتابیس: {size} • {courses} درس • {assignments} تمرین'**
  String storageStats(String size, int courses, int assignments);

  /// No description provided for @sizeKilobytes.
  ///
  /// In fa, this message translates to:
  /// **'{size} کیلوبایت'**
  String sizeKilobytes(String size);

  /// No description provided for @sizeMegabytes.
  ///
  /// In fa, this message translates to:
  /// **'{size} مگابایت'**
  String sizeMegabytes(String size);

  /// No description provided for @lastBackup.
  ///
  /// In fa, this message translates to:
  /// **'آخرین پشتیبان: {date}'**
  String lastBackup(String date);

  /// No description provided for @exportTitle.
  ///
  /// In fa, this message translates to:
  /// **'پشتیبان‌گیری (Export JSON):'**
  String get exportTitle;

  /// No description provided for @exportAction.
  ///
  /// In fa, this message translates to:
  /// **'دریافت فایل پشتیبان JSON'**
  String get exportAction;

  /// No description provided for @importTitle.
  ///
  /// In fa, this message translates to:
  /// **'بازیابی اطلاعات (Restore Backup):'**
  String get importTitle;

  /// No description provided for @importAction.
  ///
  /// In fa, this message translates to:
  /// **'انتخاب فایل پشتیبان JSON'**
  String get importAction;

  /// No description provided for @importConfirmTitle.
  ///
  /// In fa, this message translates to:
  /// **'بازیابی اطلاعات؟'**
  String get importConfirmTitle;

  /// No description provided for @importConfirmBody.
  ///
  /// In fa, this message translates to:
  /// **'تمام داده‌های فعلی با محتوای فایل پشتیبان جایگزین می‌شوند.'**
  String get importConfirmBody;

  /// No description provided for @importAction2.
  ///
  /// In fa, this message translates to:
  /// **'بازیابی'**
  String get importAction2;

  /// No description provided for @importSuccess.
  ///
  /// In fa, this message translates to:
  /// **'{count} رکورد با موفقیت بازیابی شد'**
  String importSuccess(int count);

  /// No description provided for @importInvalid.
  ///
  /// In fa, this message translates to:
  /// **'فایل انتخاب‌شده یک پشتیبان معتبر کمپس‌لایف نیست'**
  String get importInvalid;

  /// No description provided for @exportSuccess.
  ///
  /// In fa, this message translates to:
  /// **'فایل پشتیبان ذخیره شد'**
  String get exportSuccess;

  /// No description provided for @resetTitle.
  ///
  /// In fa, this message translates to:
  /// **'بازنشانی داده‌ها:'**
  String get resetTitle;

  /// No description provided for @loadSample.
  ///
  /// In fa, this message translates to:
  /// **'بارگذاری داده‌های نمونه'**
  String get loadSample;

  /// No description provided for @loadSampleBody.
  ///
  /// In fa, this message translates to:
  /// **'داده‌های فعلی حذف و داده‌های نمونه جایگزین می‌شوند.'**
  String get loadSampleBody;

  /// No description provided for @clearData.
  ///
  /// In fa, this message translates to:
  /// **'حذف همه داده‌ها'**
  String get clearData;

  /// No description provided for @clearDataBody.
  ///
  /// In fa, this message translates to:
  /// **'تمام نیم‌سال‌ها، دروس، تکالیف و رویدادها برای همیشه حذف می‌شوند.'**
  String get clearDataBody;

  /// No description provided for @dataCleared.
  ///
  /// In fa, this message translates to:
  /// **'همه داده‌ها حذف شدند'**
  String get dataCleared;

  /// No description provided for @sampleLoaded.
  ///
  /// In fa, this message translates to:
  /// **'داده‌های نمونه بارگذاری شد'**
  String get sampleLoaded;

  /// No description provided for @confirmAction.
  ///
  /// In fa, this message translates to:
  /// **'تایید'**
  String get confirmAction;

  /// No description provided for @searchTitle.
  ///
  /// In fa, this message translates to:
  /// **'جستجوی سراسری'**
  String get searchTitle;

  /// No description provided for @searchSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'دروس، تمارین، پروژه‌ها و آزمون‌ها'**
  String get searchSubtitle;

  /// No description provided for @searchHint.
  ///
  /// In fa, this message translates to:
  /// **'جستجوی درس، تمرین یا رویداد...'**
  String get searchHint;

  /// No description provided for @searchFilterCount.
  ///
  /// In fa, this message translates to:
  /// **'{label} ({count})'**
  String searchFilterCount(String label, int count);

  /// No description provided for @searchStartTitle.
  ///
  /// In fa, this message translates to:
  /// **'جستجو در همه بخش‌ها'**
  String get searchStartTitle;

  /// No description provided for @searchStartBody.
  ///
  /// In fa, this message translates to:
  /// **'نام درس، عنوان تمرین، پروژه، آزمون یا رویداد را وارد کنید.'**
  String get searchStartBody;

  /// No description provided for @clearSearch.
  ///
  /// In fa, this message translates to:
  /// **'پاک کردن'**
  String get clearSearch;

  /// No description provided for @assignmentsTitle.
  ///
  /// In fa, this message translates to:
  /// **'همه تکالیف'**
  String get assignmentsTitle;

  /// No description provided for @assignmentsSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'{count} تمرین فعال'**
  String assignmentsSubtitle(int count);

  /// No description provided for @filterActive.
  ///
  /// In fa, this message translates to:
  /// **'فعال'**
  String get filterActive;

  /// No description provided for @filterOverdue.
  ///
  /// In fa, this message translates to:
  /// **'دیرکرده'**
  String get filterOverdue;

  /// No description provided for @filterDone.
  ///
  /// In fa, this message translates to:
  /// **'تکمیل‌شده'**
  String get filterDone;

  /// No description provided for @profilePhoto.
  ///
  /// In fa, this message translates to:
  /// **'تصویر پروفایل'**
  String get profilePhoto;

  /// No description provided for @choosePhoto.
  ///
  /// In fa, this message translates to:
  /// **'انتخاب تصویر'**
  String get choosePhoto;

  /// No description provided for @removePhoto.
  ///
  /// In fa, this message translates to:
  /// **'حذف تصویر'**
  String get removePhoto;

  /// No description provided for @imageSourceTitle.
  ///
  /// In fa, this message translates to:
  /// **'انتخاب تصویر از'**
  String get imageSourceTitle;

  /// No description provided for @fromGallery.
  ///
  /// In fa, this message translates to:
  /// **'گالری'**
  String get fromGallery;

  /// No description provided for @fromCamera.
  ///
  /// In fa, this message translates to:
  /// **'دوربین'**
  String get fromCamera;

  /// No description provided for @eventPoster.
  ///
  /// In fa, this message translates to:
  /// **'پوستر رویداد (اختیاری)'**
  String get eventPoster;

  /// No description provided for @addPoster.
  ///
  /// In fa, this message translates to:
  /// **'افزودن پوستر'**
  String get addPoster;

  /// No description provided for @changePoster.
  ///
  /// In fa, this message translates to:
  /// **'تغییر پوستر'**
  String get changePoster;

  /// No description provided for @removePoster.
  ///
  /// In fa, this message translates to:
  /// **'حذف پوستر'**
  String get removePoster;

  /// No description provided for @imagePickFailed.
  ///
  /// In fa, this message translates to:
  /// **'دسترسی به تصویر ممکن نشد'**
  String get imagePickFailed;

  /// No description provided for @pickDate.
  ///
  /// In fa, this message translates to:
  /// **'انتخاب تاریخ'**
  String get pickDate;

  /// No description provided for @pickTime.
  ///
  /// In fa, this message translates to:
  /// **'انتخاب ساعت'**
  String get pickTime;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'fa'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
