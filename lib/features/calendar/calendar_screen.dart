import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../data/database/app_database.dart';
import '../../domain/academic_snapshot.dart';
import '../../domain/enums.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/labels.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/month_grid.dart';
import '../../shared/widgets/top_bar.dart';
import '../course_details/course_details_screen.dart';
import '../forms/event_form.dart';
import 'agenda.dart';

enum _CalendarMode { month, week }

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _selected = dateOnly(DateTime.now());
  DateTime? _month;
  _CalendarMode _mode = _CalendarMode.month;
  AgendaKind? _kind;
  int? _courseId;

  void _shift(int delta) {
    final calendar = ref.read(formatterProvider).calendar;
    setState(() {
      if (_mode == _CalendarMode.month) {
        _month = calendar.addMonths(calendar.monthStart(_month ?? _selected), delta);
        final length = calendar.monthLength(_month!);
        final day = calendar.dayOfMonth(_selected).clamp(1, length);
        _selected = dateOnly(_month!.add(Duration(days: day - 1)));
      } else {
        _selected = dateOnly(DateTime(_selected.year, _selected.month, _selected.day + 7 * delta));
        _month = calendar.monthStart(_selected);
      }
    });
  }

  void _openItem(AgendaItem item, AcademicSnapshot snapshot) {
    if (item.kind == AgendaKind.event) {
      final event = snapshot.events.where((e) => e.id == item.targetId).firstOrNull;
      if (event != null) showEventDetails(context, event);
      return;
    }
    final tab = switch (item.kind) {
      AgendaKind.assignment => CourseTab.assignments,
      AgendaKind.exam => CourseTab.exams,
      AgendaKind.projectPhase => CourseTab.projects,
      _ => CourseTab.overview,
    };
    context.push(Routes.course(item.course!.id, tab: tab));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final weekStart = ref.watch(settingsProvider.select((s) => s.weekStart));
    final snapshot = ref.watch(snapshotProvider).value;
    final colors = context.colors;
    final t = colors.tokens;
    final text = Theme.of(context).textTheme;
    final month = fmt.calendar.monthStart(_month ?? _selected);

    if (snapshot == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    final filter = AgendaFilter(kind: _kind, courseId: _courseId);
    final days = _mode == _CalendarMode.month
        ? MonthGrid.monthDays(month, fmt.calendar, weekStart)
        : MonthGrid.weekDays(_selected, weekStart);
    final monthEnd = fmt.calendar.addMonths(month, 1);
    final markers = agendaMarkers(snapshot, days, l, colors, filter);
    final agenda = agendaForDay(snapshot, _selected, l, colors, filter: filter);
    final kinds = {
      null: l.filterAll,
      AgendaKind.classSession: l.kindClass,
      AgendaKind.assignment: l.kindAssignment,
      AgendaKind.exam: l.kindExam,
      AgendaKind.projectPhase: l.kindProject,
      AgendaKind.event: l.kindEvent,
    };

    return Scaffold(
      appBar: TopBar(
        title: l.calendarTitle,
        subtitle: '${fmt.monthYear(_selected)} • ${l.calendarSystemName}',
        actions: [
          CircleIconButton(
            icon: Icons.today_rounded,
            tooltip: l.today,
            onPressed: () => setState(() {
              _selected = dateOnly(DateTime.now());
              _month = fmt.calendar.monthStart(_selected);
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l.addEvent,
        onPressed: () => showEventForm(context, initialDate: _selected),
        child: const Icon(Icons.add_rounded),
      ),
      body: ContentWidth(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md12, AppSpacing.md, 96),
          children: [
            AppCard(
              radius: AppRadius.lg,
              padding: const EdgeInsets.fromLTRB(AppSpacing.md12, AppSpacing.sm, AppSpacing.md12, AppSpacing.sm),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        tooltip: l.previousPeriod,
                        onPressed: () => _shift(-1),
                        icon: const Icon(Icons.chevron_left_rounded),
                      ),
                      Expanded(
                        child: Text(
                          fmt.monthYear(_mode == _CalendarMode.month ? month : _selected),
                          style: text.titleMedium?.copyWith(fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      IconButton(
                        tooltip: l.nextPeriod,
                        onPressed: () => _shift(1),
                        icon: const Icon(Icons.chevron_right_rounded),
                      ),
                      SizedBox(
                        width: 120,
                        child: SegmentedTabs<_CalendarMode>(
                          values: _CalendarMode.values,
                          selected: _mode,
                          dense: true,
                          height: 32,
                          labelOf: (m) => m == _CalendarMode.month ? l.monthView : l.weekViewShort,
                          onChanged: (m) => setState(() {
                            _mode = m;
                            _month = fmt.calendar.monthStart(_selected);
                          }),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    alignment: Alignment.topCenter,
                    child: MonthGrid(
                      days: days,
                      selected: _selected,
                      formatter: fmt,
                      weekStart: weekStart,
                      markers: markers,
                      outsideMonth: _mode == _CalendarMode.month
                          ? {
                              for (final d in days)
                                if (d.isBefore(month) || !d.isBefore(monthEnd)) d,
                            }
                          : const {},
                      onSelect: (d) => setState(() {
                        _selected = d;
                        if (_mode == _CalendarMode.month && (d.isBefore(month) || !d.isBefore(monthEnd))) {
                          _month = fmt.calendar.monthStart(d);
                        }
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md12),
            ChipBar(
              children: [
                for (final entry in kinds.entries)
                  AppChip(
                    label: entry.value,
                    selected: _kind == entry.key,
                    onTap: () => setState(() => _kind = entry.key),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            _CourseFilterChip(
              courses: snapshot.courses.map((c) => c.course).toList(),
              selected: _courseId,
              onChanged: (id) => setState(() => _courseId = id),
            ),
            const SizedBox(height: AppSpacing.md12),
            Text(l.agendaFor(fmt.shortDate(_selected)), style: text.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            if (agenda.isEmpty)
              AppCard(
                child: Row(
                  children: [
                    Icon(Icons.event_available_outlined, color: t.onSurfaceVariant),
                    const SizedBox(width: AppSpacing.md12),
                    Expanded(
                      child: Text(l.noAgenda, style: text.bodyMedium?.copyWith(color: t.onSurfaceVariant)),
                    ),
                  ],
                ),
              )
            else
              for (final item in agenda)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md12),
                  child: _AgendaCard(item: item, onTap: () => _openItem(item, snapshot)),
                ),
          ],
        ),
      ),
    );
  }
}

class _CourseFilterChip extends ConsumerWidget {
  const _CourseFilterChip({required this.courses, required this.selected, required this.onChanged});

  final List<Course> courses;
  final int? selected;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final course = courses.where((c) => c.id == selected).firstOrNull;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: PopupMenuButton<int>(
        tooltip: l.fieldCourse,
        initialValue: selected ?? -1,
        onSelected: (id) => onChanged(id == -1 ? null : id),
        itemBuilder: (_) => [
          PopupMenuItem(value: -1, child: Text(l.allCourses)),
          for (final c in courses)
            PopupMenuItem(
              value: c.id,
              child: Row(
                children: [
                  CircleAvatar(radius: 5, backgroundColor: c.color),
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(child: Text(c.title, overflow: TextOverflow.ellipsis)),
                ],
              ),
            ),
        ],
        child: Container(
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: ShapeDecoration(
            color: course == null ? t.surfaceContainerLow : t.primaryContainer,
            shape: StadiumBorder(side: BorderSide(color: course == null ? t.outlineVariant : t.primary)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.filter_list_rounded, size: 16, color: course == null ? t.onSurfaceVariant : t.primary),
              const SizedBox(width: 6),
              Text(
                course?.title ?? l.allCourses,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: course == null ? t.onSurfaceVariant : t.primary, fontWeight: FontWeight.w700),
              ),
              Icon(Icons.arrow_drop_down_rounded, color: course == null ? t.onSurfaceVariant : t.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _AgendaCard extends ConsumerWidget {
  const _AgendaCard({required this.item, required this.onTap});

  final AgendaItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fmt = ref.watch(formatterProvider);
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md12, vertical: 10),
      child: IntrinsicHeight(
        child: Row(
          children: [
            AccentBar(color: item.color, width: 4),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(item.title, style: text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(
                    [l.agendaKind(item.kind), ?item.subtitle].join(' • '),
                    style: text.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Icon(kindIcon(item.kind), size: 16, color: item.color),
            const SizedBox(width: 6),
            Text(fmt.time(item.time), style: text.labelMedium?.copyWith(color: item.color)),
          ],
        ),
      ),
    );
  }
}
