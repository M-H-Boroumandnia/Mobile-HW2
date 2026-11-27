import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../core/utils/formatters.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/form_fields.dart';
import '../../shared/widgets/top_bar.dart';
import '../forms/course_form.dart';

enum _CourseFilter { all, today, withProject, withExam }

class CoursesScreen extends ConsumerStatefulWidget {
  const CoursesScreen({super.key});

  @override
  ConsumerState<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends ConsumerState<CoursesScreen> {
  final _query = TextEditingController();
  _CourseFilter _filter = _CourseFilter.all;

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  bool _matches(CourseView cv, DateTime now) {
    final q = _query.text.trim().toLowerCase();
    final c = cv.course;
    final textOk =
        q.isEmpty ||
        c.title.toLowerCase().contains(q) ||
        c.code.toLowerCase().contains(q) ||
        c.instructor.toLowerCase().contains(q);
    final filterOk = switch (_filter) {
      _CourseFilter.all => true,
      _CourseFilter.today => cv.meetsOn(Weekdays.fromDateTime(now)),
      _CourseFilter.withProject => cv.projects.isNotEmpty,
      _CourseFilter.withExam => cv.exams.any((e) => !e.isPast(now)),
    };
    return textOk && filterOk;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final now = currentTime(ref);
    final snapshot = ref.watch(snapshotProvider).value;
    final courses = snapshot?.courses ?? const <CourseView>[];
    final visible = courses.where((c) => _matches(c, now)).toList();
    final labels = {
      _CourseFilter.all: l.filterAll,
      _CourseFilter.today: l.filterToday,
      _CourseFilter.withProject: l.filterWithProject,
      _CourseFilter.withExam: l.filterWithExam,
    };

    return Scaffold(
      appBar: TopBar(
        title: l.coursesTitle,
        subtitle: snapshot == null ? null : l.coursesSubtitle(courses.length, snapshot.activeCredits),
        actions: [
          CircleIconButton(
            icon: Icons.manage_search_rounded,
            tooltip: l.searchTooltip,
            onPressed: () => context.push(Routes.search),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l.addCourse,
        onPressed: () => showCourseForm(context, ref),
        child: const Icon(Icons.add_rounded),
      ),
      body: ContentWidth(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md12, AppSpacing.md, 0),
              sliver: SliverList.list(
                children: [
                  TextField(
                    controller: _query,
                    textDirection: directionOfText(_query.text),
                    onChanged: (_) => setState(() {}),
                    textInputAction: TextInputAction.search,
                    style: Theme.of(context).textTheme.bodyLarge,
                    decoration: InputDecoration(
                      hintText: l.searchCoursesHint,
                      prefixIcon: Icon(Icons.search_rounded, color: t.onSurfaceVariant),
                      suffixIcon: _query.text.isEmpty
                          ? null
                          : IconButton(
                              tooltip: l.clearSearch,
                              icon: const Icon(Icons.close_rounded),
                              onPressed: () => setState(_query.clear),
                            ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(color: t.outlineVariant),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(color: t.outlineVariant),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(color: t.primary, width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md12),
                  ChipBar(
                    children: [
                      for (final f in _CourseFilter.values)
                        AppChip(label: labels[f]!, selected: _filter == f, onTap: () => setState(() => _filter = f)),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md12),
                ],
              ),
            ),
            if (snapshot == null)
              const SliverFillRemaining(child: Center(child: CircularProgressIndicator()))
            else if (courses.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyState(
                  icon: Icons.assignment_outlined,
                  color: t.tertiary,
                  title: l.noCoursesTitle,
                  body: l.noCoursesBody,
                  actionLabel: l.addCourse,
                  onAction: () => showCourseForm(context, ref),
                ),
              )
            else if (visible.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyState(
                  icon: Icons.search_off_rounded,
                  color: AppHues.assignment,
                  title: l.noResultsTitle,
                  body: l.noResultsBody,
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, 96),
                sliver: SliverList.separated(
                  itemCount: visible.length,
                  separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md12),
                  itemBuilder: (context, i) => CourseCard(
                    view: visible[i],
                    now: now,
                    onTap: () => context.push(Routes.course(visible[i].course.id)),
                    onLongPress: () => showCourseForm(context, ref, course: visible[i].course),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

String scheduleSummary(CourseView cv, AppFormatter fmt, AppLocalizations l) {
  if (cv.sessions.isEmpty) return cv.course.instructor;
  final days = cv.sessions.map((s) => s.session.dayOfWeek).toSet().toList()..sort();
  final joiner = fmt.isPersian ? ' و ' : ' & ';
  final dayText = days.map(fmt.isPersian ? fmt.weekday : fmt.weekdayCompact).join(joiner);
  return '${cv.course.instructor} • $dayText ${fmt.clock(cv.sessions.first.session.startTime)}';
}

class CourseCard extends ConsumerWidget {
  const CourseCard({super.key, required this.view, required this.now, this.onTap, this.onLongPress});

  final CourseView view;
  final DateTime now;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final c = context.colors;
    final text = Theme.of(context).textTheme;
    final color = c.accent(view.course.color);
    final activeAssignments = view.activeAssignments.length;
    final upcomingExams = view.exams.where((e) => !e.isPast(now)).length;
    final summary = [
      if (activeAssignments > 0) l.assignmentsCount(activeAssignments),
      if (view.projects.isNotEmpty) l.projectsCount(view.projects.length),
      if (upcomingExams > 0) l.examsCount(upcomingExams),
    ];
    return AppCard(
      onTap: onTap,
      onLongPress: onLongPress,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: IntrinsicHeight(
        child: Row(
          children: [
            AccentBar(color: color),
            const SizedBox(width: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(view.course.title, style: text.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text(
                      scheduleSummary(view, fmt, l),
                      style: text.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      summary.isEmpty ? l.noActivities : summary.join(' • '),
                      style: text.labelSmall?.copyWith(color: color, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Center(
              child: AppTag(
                label: l.creditsValue(view.course.credits),
                foreground: color,
                background: c.accentContainer(view.course.color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
