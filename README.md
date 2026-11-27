# CampusLife

An offline-first Android app for organizing a student's academic life: weekly timetable, courses, assignments with question checklists, multi-phase projects, exams, events, a Jalali calendar and local reminders. It implements the approved Figcraft design, the product overview and the proposed database schema from the [course documents](https://github.com/sahrif-mp-ir/14051-HW2).

| Item | Value |
|---|---|
| App display name | `401170531` |
| Package name | `ir.sharif.mp.std401170531` (see [Package name](#package-name)) |
| Installable APK | `dist/CampusLife-401170531.apk` |
| Platform | Android 9 (API 28) and newer |

## Features

Every main section in the product overview is implemented, and data is stored only on the device.

- **Home**: today's date (Jalali) and active semester; cumulative GPA, active credits and open-assignment KPIs; today's classes; nearest deadlines with computed status; upcoming exams and events; a quick-add button for any new item; empty states when there is no semester or no course.
- **Timetable**: a Saturday-to-Friday day selector, with a dot on days that have classes. It shows a live "current time" line between sessions and has a whole-week view. Sessions can be added, edited and deleted, and time overlaps are detected.
- **Courses**: search by name, code or instructor; filters (all, today, has project, has exam); course color, credits and activity summary. Long-press a course to edit it.
- **Course details**: four tabs.
  - Overview: course info, weekly sessions and an activity summary.
  - Assignments: question checklist, progress, official vs. extended deadline, extension history, deadline extension, mark complete or reopen.
  - Projects: phases with deadlines, tasks per phase and phase completion.
  - Exams: type, date, location, seat, topics, countdown and a preparation slider.
- **Calendar**: Jalali month and week views with colored markers per activity type. It highlights today and the selected day, filters by activity type and by course, and lists the selected day's agenda. Each agenda item opens its source item.
- **Events**: academic, workshop, seminar, cultural, sports, personal and other categories. Each event has date, time, location, organizer, description, an optional poster image (overview section 5) and an optional reminder. Tapping the poster opens it full screen with pinch-to-zoom.
- **Reminders**: real local notifications (scheduled with the device's notification system) for assignment deadlines, project phases, exams, events and weekly classes. They are rescheduled automatically when data changes, and nothing is scheduled for completed items. An in-app reminder center lists what is coming up.
- **Profile and settings**: student info with an optional profile photo (overview section 7) from the gallery or camera; light, dark or system theme; Persian or English; default reminder time; first day of the week; PIN lock and fingerprint unlock.
- **Semester management**: the active semester, an end-and-archive flow (with an optional term GPA), archived semesters kept read-only for reference, and the cumulative GPA computed from archived terms.
- **Data management**: storage statistics, JSON backup export in the schema's nested format, restore with validation, load sample data and erase all data.
- **Global search**: across courses, assignments, projects and phases, exams and events, with per-type counts.
- **Localization**: Persian (RTL, Jalali calendar, Persian digits, Vazirmatn) is the default. English (LTR, Gregorian calendar, Inter) is also available. Switching language changes direction, dates, digits and every label at once.
- **Onboarding**: splash screen, welcome screen, and a language and theme step with optional sample data.

### Rules from the product overview

- **Activity status** (overview 9.1, schema 2.4) is derived at runtime and never stored. A task is completed if marked done. Otherwise it is overdue if past its effective deadline, extended if it has an extended deadline, in progress if any checklist item is done, and not started if none is. A completed item is never counted as overdue.
- **Deadline extension** (9.2): the original deadline is kept. Every extension is stored as its own record with an optional reason and is shown as a history.
- **Dates** (9.3): stored as Gregorian timestamps, displayed as Jalali in Persian.
- **Semester archive** (8): archiving keeps all data. Unfinished work stays in the archived semester and is not carried over.

## Technology

The stack follows the design's developer handoff board ("Flutter / Riverpod / Drift").

| Concern | Choice |
|---|---|
| UI | Flutter 3.50 with Material 3 (`material_ui`) |
| State management | Riverpod 3 |
| Local database | Drift on SQLite |
| Navigation | go_router, with a stateful shell for the five tabs |
| Jalali dates | shamsi_date |
| Notifications | flutter_local_notifications and timezone |
| Biometrics | local_auth |
| Backup files | file_picker (system save and open dialogs) |
| Images | image_picker (Android photo picker; no storage permission needed) |
| Localization | Flutter gen-l10n with ARB files (`lib/l10n/app_fa.arb`, `lib/l10n/app_en.arb`) |

## Project structure

```
lib/
  main.dart, app.dart          entry point, MaterialApp, theme and locale wiring
  core/
    theme/                     design tokens (colors, spacing, radius), ThemeData, status colors
    utils/                     Jalali/Gregorian calendar abstraction, digit and date formatting
    router/                    route table
    providers.dart             Riverpod providers and the settings controller
  data/
    database/                  Drift tables and database
    repositories/              all write operations
    services/                  backup (JSON), notifications, biometric auth, media (images)
    settings/                  preferences model and storage
    seed/                      sample data matching the design content
  domain/                      view models, status rules, enums, the academic snapshot
  features/                    one folder per screen (home, timetable, courses, course_details,
                               calendar, profile, semesters, data_management, search,
                               notifications, assignments, lock, onboarding, splash, forms)
  shared/                      reusable widgets (cards, tags, top bar, sheets, pickers, month grid)
  l10n/                        ARB files and generated localizations
test/                          unit tests for status rules, calendar and formatting
```

Data flow: the repository exposes one reactive snapshot of the database. It is rebuilt whenever any table changes, and every screen derives its view from it, so all screens stay consistent after an edit. Writes go through `AcademicRepository`.

## Build and run

Requirements: Flutter 3.50 or newer and an Android SDK with platform 37 installed.

```bash
flutter pub get
dart run build_runner build      # Drift code generation (generated files are included)
flutter gen-l10n                 # localizations (generated files are included)
flutter test
flutter run                      # on an emulator or device
flutter build apk --release      # output: build/app/outputs/flutter-apk/app-release.apk
```

The release build is signed with the debug key so it can be installed directly.

## Deviations from the design and their reasons

The brief allows fixing real problems in the design if the reason is explained. These are the deliberate changes.

### Package name

The brief asks for `ir.sharif.mp.{std_id}`, but `ir.sharif.mp.401170531` cannot exist on Android. Both the build tools (aapt2: "not a valid Android package name") and the device installer require every segment of a package name to start with a letter. The ID is therefore prefixed with `std`, mirroring the `{std_id}` placeholder: `ir.sharif.mp.std401170531`. The display name is exactly `401170531`.

### Design corrections

1. **Truncated text.** Many text layers in the design are clipped, for example "مهلت‌ها و" or "ورود با". The intended full strings exist in the layer names, such as "مهلت‌های نزدیک و تکالیف" and "ورود با پین". The app uses those, and long text ends with an ellipsis instead of clipping.
2. **Timetable and calendar icons.** These two tabs used the same calendar icon in the bottom navigation, so they now have distinct icons.
3. **Course filters.** The course filter chip "شنبه/دوشنبه" was hardcoded to specific days. It became "کلاس امروز" (classes today), and a "دارای آزمون" (has exam) filter was added.
4. **Reminder wording.** A reminder for a class starting in 15 minutes was labeled "۱۵ دقیقه قبل" (15 minutes ago). It now reads "۱۵ دقیقه دیگر" (in 15 minutes).
5. **Unchecked checklist icon.** Unchecked questions were drawn with an X, which reads as "failed". They now use an empty circle.
6. **Search entry point.** The global search screen had no entry point in the design. A search button was added to the home and courses headers, following the "Top App Bar Standard" component, which has a search icon.
7. **Calendar views.** The calendar card in the design shows a single week inside a month-sized card, while the overview requires both month and week views. The card now shows the full month with a month/week toggle.
8. **Quick add.** A quick-add button was added to the home screen, as the overview asks for shortcuts to add new activities. It follows the FAB in the design's button matrix.
9. **Sample data.** A "start with sample data" switch was added to the setup step, so the app can be explored immediately or started empty.

### Database schema

These additions are required by the overview:

- a `deadline_extensions` table for the extension history (9.2);
- `events.description` (section 5);
- `exams.title` (3.4.3);
- `project_phases.description` (3.4.2);
- `events.poster_path` (section 5), added in schema version 2 with a migration so existing installs keep their data.

Picked images are copied into the app's private storage, so they keep working even if the original gallery file is deleted. JSON backups store the image path, not the image itself.

Reminders are computed from the data and scheduled with the device's notification system instead of being stored in a separate table. This means they are always rescheduled when a deadline changes (overview section 6).

### Platform settings

- **minSdk 28**: the biometric prompt crashes on Android 8 and below unless the whole app uses an AppCompat theme.
- **compileSdk 37**: required by the current notifications plugin.

### Visual refinements after device testing

- **Persian typeface.** The design system specifies B Nazanin. On a real phone, B Nazanin at the design's 10 to 13 sp sizes was too small to read comfortably. The app uses Vazirmatn instead: it is designed for screen UI, legible at small sizes, and open-source. The type scale keeps the design's hierarchy, with a global readability factor (1.12 for Persian, 1.1 for English) applied on top of the user's system font size.
- **Time picker.** The Material clock dial packed the 24 hours too tightly. It was replaced with a two-column hour/minute wheel with localized digits and larger buttons.
- **Text direction in inputs.** Text fields take their direction from the first strong character typed, so Persian text is right-to-left even in the English UI. Long entries wrap onto more lines instead of scrolling sideways, which used to hide the start of Persian text behind the field border.
- **Calendar cells.** Day numbers are centered in their highlight, with the activity dots drawn below it.
- **Overscroll.** Android's "stretch" overscroll effect distorted the cards at the ends of lists, so it is disabled.

## Bonus work

The brief offers up to 10 bonus points for new useful features, optimizations, and technical or UX improvements that keep the design's identity. This is what the app adds for each.

### New features

- Real scheduled notifications for deadlines, project phases, exams, events and weekly classes, with a configurable lead time. The overview only required this conceptually.
- JSON backup and restore in the schema document's nested format, with validation and an all-or-nothing import (a failed restore leaves the data unchanged).
- PIN lock (stored as a SHA-256 hash, never in plain text) and fingerprint unlock.
- Global search across courses, assignments, projects and phases, exams and events.
- Overlap detection when adding class sessions.
- Quick add from the home screen, and an all-assignments screen with status filters.
- Browsing archived semesters and their courses.
- Profile photo and event posters, picked from the gallery or camera.
- Full English mode (LTR, Gregorian calendar) alongside Persian.
- Built-in sample data, plus "load sample data" and "erase all data" tools.

### Optimizations

- One reactive data snapshot: each database change triggers a single batch of queries, and all screens derive their views in memory instead of running their own queries.
- Notification sync compares a signature of the planned reminders and only reschedules when something actually changed.
- Picked images are resized (at most 1600 px, 85% quality), and every image is decoded at the size it is displayed (`cacheWidth`).
- Material icon font tree-shaking (99% smaller), and cascading foreign keys so deleting a course removes its children in one statement.
- A versioned database schema with migrations.

### Technical and UX improvements

- Text fields detect their direction from the typed text, so Persian stays right-to-left even in English mode.
- A custom Jalali date picker, since Flutter's built-in picker is Gregorian-only, and a wheel time picker with large localized digits.
- Empty states on every list, haptic feedback and a shake animation on a wrong PIN, and accessibility labels on custom controls.
- Content width is capped on tablets so layouts don't stretch.
- Strict analyzer settings with zero warnings, and unit tests for the status rules, calendar math and formatting.
