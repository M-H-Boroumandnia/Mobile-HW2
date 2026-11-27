import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../domain/academic_snapshot.dart';
import '../../domain/enums.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/labels.dart';
import '../../shared/widgets/academic_cards.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/top_bar.dart';
import '../course_details/course_details_screen.dart';
import '../forms/course_form.dart';
import '../forms/event_form.dart';
import '../forms/quick_add_sheet.dart';
import '../forms/semester_form.dart';
import '../notifications/notification_feed.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);
    final fmt = ref.watch(formatterProvider);
    final now = currentTime(ref);
    final snapshot = ref.watch(snapshotProvider).value;
    final name = settings.profile.firstName;
    final hasAlerts =
        snapshot != null && buildNotificationFeed(snapshot, l, fmt, now, settings.lastBackupAt).isNotEmpty;

    return Scaffold(
      appBar: TopBar(
        title: name.isEmpty ? l.greetingNoName : l.greeting(settings.profile.name),
        subtitle: [fmt.fullDate(now), ?snapshot?.activeSemester?.title].join(' • '),
        actions: [
          CircleIconButton(
            icon: Icons.search_rounded,
            tooltip: l.searchTooltip,
            onPressed: () => context.push(Routes.search),
          ),
          CircleIconButton(
            icon: Icons.notifications_none_rounded,
            tooltip: l.notificationsTooltip,
            badge: hasAlerts,
            onPressed: () => context.push(Routes.notifications),
          ),
        ],
      ),
      floatingActionButton: snapshot?.activeSemester == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => showQuickAddSheet(context, ref),
              icon: const Icon(Icons.add_rounded),
              label: Text(l.quickAdd),
            ),
      body: snapshot == null
          ? const Center(child: CircularProgressIndicator())
          : _HomeBody(snapshot: snapshot, now: now),
    );
  }
}

class _HomeBody extends ConsumerWidget {
  const _HomeBody({required this.snapshot, required this.now});

  final AcademicSnapshot snapshot;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.colors;

    if (snapshot.activeSemester == null) {
      return Center(
        child: SingleChildScrollView(
          child: EmptyState(
            icon: Icons.school_outlined,
            title: l.noSemesterTitle,
            body: l.noSemesterBody,
            actionLabel: l.newSemester,
            onAction: () => showSemesterForm(context, ref),
          ),
        ),
      );
    }
    if (snapshot.courses.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          child: EmptyState(
            icon: Icons.menu_book_outlined,
            title: l.welcomeTitle,
            body: l.welcomeBody,
            actionLabel: l.startAction,
            onAction: () => showCourseForm(context, ref),
          ),
        ),
      );
    }

    final today = Weekdays.fromDateTime(now);
    final todaySessions = snapshot.sessionsOn(today);
    final deadlines = _deadlines(snapshot);
    final soon = now.add(const Duration(days: 14));
    final exams = snapshot.exams.where((e) => e.exam.examDate.isAfter(now) && e.exam.examDate.isBefore(soon)).take(2);
    final events = snapshot.events
        .where((e) => e.eventDate.isAfter(now) && e.eventDate.isBefore(now.add(const Duration(days: 7))))
        .take(2);
    final fmt = ref.watch(formatterProvider);

    return ContentWidth(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 96),
        children: [
          _KpiRow(snapshot: snapshot),
          const SizedBox(height: 14),
          SectionHeader(
            title: l.todayClasses(todaySessions.length),
            actionLabel: l.viewSchedule,
            onAction: () => context.go(Routes.timetable),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (todaySessions.isEmpty)
            AppCard(
              child: Row(
                children: [
                  Icon(Icons.wb_sunny_outlined, color: c.tokens.secondary),
                  const SizedBox(width: AppSpacing.md12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.noClassesToday, style: Theme.of(context).textTheme.titleMedium),
                        Text(l.noClassesTodayBody, style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            )
          else
            for (final s in todaySessions)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md12),
                child: ClassSessionCard(
                  session: s,
                  highlight: now.isAfter(s.startOn(now)) && now.isBefore(s.endOn(now)),
                  onTap: () => context.push(Routes.course(s.course.id)),
                ),
              ),
          const SizedBox(height: AppSpacing.xs),
          SectionHeader(
            title: l.deadlinesTitle,
            actionLabel: l.allAssignments,
            onAction: () => context.push(Routes.assignments),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (deadlines.isEmpty)
            AppCard(child: Text(l.noDeadlines, style: Theme.of(context).textTheme.bodyMedium))
          else
            for (final a in deadlines)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md12),
                child: AssignmentSummaryCard(
                  view: a,
                  now: now,
                  onTap: () => context.push(Routes.course(a.course.id, tab: CourseTab.assignments)),
                ),
              ),
          if (exams.isNotEmpty || events.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            SectionHeader(title: l.upcomingTitle),
            const SizedBox(height: AppSpacing.sm),
            for (final e in exams)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md12),
                child: ExamAlertCard(
                  exam: e,
                  now: now,
                  onTap: () => context.push(Routes.course(e.course.id, tab: CourseTab.exams)),
                ),
              ),
            for (final e in events)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md12),
                child: AppCard(
                  onTap: () => showEventDetails(context, e),
                  child: Row(
                    children: [
                      IconCircle(
                        icon: categoryIcon(EventCategory.parse(e.category)),
                        color: c.kindColor(AgendaKind.event),
                        background: c.accentContainer(AppHues.event),
                      ),
                      const SizedBox(width: AppSpacing.md12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              e.title,
                              style: Theme.of(context).textTheme.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '${fmt.shortDate(e.eventDate)} • ${fmt.time(e.eventDate)} • ${e.location}',
                              style: Theme.of(context).textTheme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  List<AssignmentView> _deadlines(AcademicSnapshot snapshot) {
    final open = snapshot.assignments.where((a) => !a.assignment.isCompleted).toList()
      ..sort((a, b) {
        final aLate = a.statusAt(now) == ActivityStatus.overdue;
        final bLate = b.statusAt(now) == ActivityStatus.overdue;
        if (aLate != bLate) return aLate ? -1 : 1;
        return a.deadline.compareTo(b.deadline);
      });
    return open.take(3).toList();
  }
}

class _KpiRow extends ConsumerWidget {
  const _KpiRow({required this.snapshot});

  final AcademicSnapshot snapshot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final t = context.tokens;
    final gpa = snapshot.cumulativeGpa;
    final active = snapshot.assignments.where((a) => !a.assignment.isCompleted).length;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Kpi(label: l.kpiGpa, value: gpa == null ? '—' : fmt.number(gpa, decimals: 2), color: t.primary),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: _Kpi(label: l.kpiCredits, value: l.kpiCreditsValue(snapshot.activeCredits), color: t.secondary),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: _Kpi(label: l.kpiTasks, value: l.kpiTasksValue(active), color: t.tertiary),
          ),
        ],
      ),
    );
  }
}

class _Kpi extends StatelessWidget {
  const _Kpi({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppCard(
      color: context.tokens.surfaceContainer,
      radius: AppRadius.md,
      elevated: false,
      padding: const EdgeInsets.fromLTRB(AppSpacing.md12, AppSpacing.md12, AppSpacing.md12, AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: text.labelMedium?.copyWith(color: context.tokens.onSurfaceVariant),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(value, style: text.titleLarge?.copyWith(color: color, fontSize: 18)),
          ),
        ],
      ),
    );
  }
}
