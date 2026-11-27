import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/assignments/assignments_screen.dart';
import '../../features/calendar/calendar_screen.dart';
import '../../features/course_details/course_details_screen.dart';
import '../../features/courses/courses_screen.dart';
import '../../features/data_management/data_management_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/lock/lock_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/setup_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/search/search_screen.dart';
import '../../features/semesters/archived_semester_screen.dart';
import '../../features/semesters/semesters_screen.dart';
import '../../features/shell/app_shell.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/timetable/timetable_screen.dart';

abstract final class Routes {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const setup = '/onboarding/setup';
  static const lock = '/lock';
  static const pinSetup = '/pin-setup';
  static const home = '/home';
  static const timetable = '/timetable';
  static const courses = '/courses';
  static const calendar = '/calendar';
  static const profile = '/profile';
  static const assignments = '/assignments';
  static const notifications = '/notifications';
  static const search = '/search';
  static const semesters = '/semesters';
  static const data = '/data';

  static String course(int id, {CourseTab tab = CourseTab.overview}) => '/course/$id?tab=${tab.name}';

  static String archivedSemester(int id) => '/semesters/$id';
}

final rootNavigatorKey = GlobalKey<NavigatorState>();

GoRouter buildRouter() {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.splash,
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: Routes.onboarding, builder: (_, _) => const OnboardingScreen()),
      GoRoute(path: Routes.setup, builder: (_, _) => const SetupScreen()),
      GoRoute(path: Routes.lock, builder: (_, _) => const LockScreen()),
      GoRoute(path: Routes.pinSetup, builder: (_, _) => const LockScreen(setupMode: true)),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.timetable, builder: (_, _) => const TimetableScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.courses, builder: (_, _) => const CoursesScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.calendar, builder: (_, _) => const CalendarScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.profile, builder: (_, _) => const ProfileScreen())],
          ),
        ],
      ),
      GoRoute(
        path: '/course/:id',
        builder: (_, state) => CourseDetailsScreen(
          courseId: int.parse(state.pathParameters['id']!),
          initialTab: CourseTab.values.asNameMap()[state.uri.queryParameters['tab']] ?? CourseTab.overview,
        ),
      ),
      GoRoute(path: Routes.assignments, builder: (_, _) => const AssignmentsScreen()),
      GoRoute(path: Routes.notifications, builder: (_, _) => const NotificationsScreen()),
      GoRoute(path: Routes.search, builder: (_, _) => const SearchScreen()),
      GoRoute(path: Routes.semesters, builder: (_, _) => const SemestersScreen()),
      GoRoute(
        path: '/semesters/:id',
        builder: (_, state) => ArchivedSemesterScreen(semesterId: int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(path: Routes.data, builder: (_, _) => const DataManagementScreen()),
    ],
  );
}
