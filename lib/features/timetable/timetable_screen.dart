import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../domain/academic_snapshot.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/academic_cards.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/top_bar.dart';
import '../forms/session_form.dart';

class TimetableScreen extends ConsumerStatefulWidget {
  const TimetableScreen({super.key});

  @override
  ConsumerState<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends ConsumerState<TimetableScreen> {
  late int _day = Weekdays.fromDateTime(DateTime.now());
  bool _weekView = false;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final snapshot = ref.watch(snapshotProvider).value;
    final weekStart = ref.watch(settingsProvider.select((s) => s.weekStart));
    final now = currentTime(ref);
    final hasSessions = snapshot != null && snapshot.sessions.isNotEmpty;

    return Scaffold(
      appBar: TopBar(
        title: l.timetableTitle,
        subtitle: snapshot?.activeSemester?.title,
        actions: [
          CircleIconButton(
            icon: _weekView ? Icons.view_day_outlined : Icons.calendar_view_week_rounded,
            tooltip: _weekView ? l.dayView : l.weekView,
            onPressed: () => setState(() => _weekView = !_weekView),
          ),
        ],
      ),
      floatingActionButton: snapshot?.activeSemester == null
          ? null
          : FloatingActionButton(
              tooltip: l.addSession,
              onPressed: () => showSessionForm(context, ref, dayOfWeek: _day),
              child: const Icon(Icons.add_rounded),
            ),
      body: snapshot == null
          ? const Center(child: CircularProgressIndicator())
          : !hasSessions
          ? Center(
              child: SingleChildScrollView(
                child: EmptyState(
                  icon: Icons.calendar_today_outlined,
                  color: context.tokens.secondary,
                  title: l.emptyTimetableTitle,
                  body: l.emptyTimetableBody,
                  actionLabel: l.addSession,
                  onAction: () => showSessionForm(context, ref, dayOfWeek: _day),
                ),
              ),
            )
          : ContentWidth(
              child: _weekView
                  ? _WeekList(snapshot: snapshot, weekStart: weekStart, now: now)
                  : Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md12, AppSpacing.md, 0),
                          child: _DaySelector(
                            weekStart: weekStart,
                            selected: _day,
                            today: Weekdays.fromDateTime(now),
                            busyDays: snapshot.sessions.map((s) => s.session.dayOfWeek).toSet(),
                            onSelect: (d) => setState(() => _day = d),
                          ),
                        ),
                        Expanded(
                          child: _DayList(
                            sessions: snapshot.sessionsOn(_day),
                            now: now,
                            isToday: _day == Weekdays.fromDateTime(now),
                          ),
                        ),
                      ],
                    ),
            ),
    );
  }
}

class _DaySelector extends ConsumerWidget {
  const _DaySelector({
    required this.weekStart,
    required this.selected,
    required this.today,
    required this.busyDays,
    required this.onSelect,
  });

  final int weekStart;
  final int selected;
  final int today;
  final Set<int> busyDays;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fmt = ref.watch(formatterProvider);
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    return SizedBox(
      height: 44,
      child: Row(
        children: [
          for (final (i, day) in Weekdays.ordered(weekStart).indexed) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
              child: Semantics(
                selected: day == selected,
                button: true,
                child: Material(
                  color: day == selected ? t.primary : t.surfaceContainerLow,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(
                      color: day == selected
                          ? t.primary
                          : (day == today ? t.primary.withValues(alpha: 0.5) : t.outlineVariant),
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => onSelect(day),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Text(
                              fmt.weekdayCompact(day),
                              style: text.bodySmall?.copyWith(
                                color: day == selected ? t.onPrimary : t.onSurfaceVariant,
                                fontWeight: day == selected ? FontWeight.w700 : FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 4,
                          height: 4,
                          margin: const EdgeInsets.only(top: 2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: busyDays.contains(day)
                                ? (day == selected ? t.onPrimary : t.primary)
                                : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DayList extends ConsumerWidget {
  const _DayList({required this.sessions, required this.now, required this.isToday});

  final List<SessionView> sessions;
  final DateTime now;
  final bool isToday;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    if (sessions.isEmpty) {
      return Center(
        child: EmptyState(
          compact: true,
          icon: Icons.event_available_outlined,
          color: context.tokens.secondary,
          title: l.noClassesDay,
          body: l.emptyTimetableBody,
        ),
      );
    }
    final nowMinutes = now.hour * 60 + now.minute;
    final lineIndex = isToday ? sessions.indexWhere((s) => s.startMinutes > nowMinutes) : -2;
    final children = <Widget>[];
    for (final (i, s) in sessions.indexed) {
      if (i == lineIndex) children.add(_NowLine(now: now));
      children.add(
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md12),
          child: ClassSessionCard(
            session: s,
            highlight: isToday && nowMinutes >= s.startMinutes && nowMinutes < s.endMinutes,
            onTap: () => context.push(Routes.course(s.course.id)),
            onLongPress: () => showSessionForm(context, ref, session: s.session),
          ),
        ),
      );
    }
    if (isToday && lineIndex == -1) children.add(_NowLine(now: now));
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md12, AppSpacing.md, 96),
      children: children,
    );
  }
}

class _NowLine extends ConsumerWidget {
  const _NowLine({required this.now});

  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fmt = ref.watch(formatterProvider);
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md12),
      child: Row(
        children: [
          Text(
            AppLocalizations.of(context).currentTime(fmt.time(now)),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: t.error, fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: AppSpacing.sm),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: t.error, shape: BoxShape.circle),
          ),
          Expanded(child: Container(height: 2, color: t.error)),
        ],
      ),
    );
  }
}

class _WeekList extends ConsumerWidget {
  const _WeekList({required this.snapshot, required this.weekStart, required this.now});

  final AcademicSnapshot snapshot;
  final int weekStart;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fmt = ref.watch(formatterProvider);
    final l = AppLocalizations.of(context);
    final c = context.colors;
    final text = Theme.of(context).textTheme;
    final today = Weekdays.fromDateTime(now);
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md12, AppSpacing.md, 96),
      children: [
        for (final day in Weekdays.ordered(weekStart)) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm, top: AppSpacing.xs),
            child: Row(
              children: [
                Text(
                  fmt.weekday(day),
                  style: text.titleMedium?.copyWith(color: day == today ? c.tokens.primary : null),
                ),
                if (day == today) ...[
                  const SizedBox(width: 6),
                  Text('• ${l.today}', style: text.labelMedium?.copyWith(color: c.tokens.primary)),
                ],
              ],
            ),
          ),
          if (snapshot.sessionsOn(day).isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md12),
              child: Text(l.noClassesDay, style: text.bodySmall),
            )
          else
            for (final s in snapshot.sessionsOn(day))
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: ClassSessionCard(
                  session: s,
                  onTap: () => context.push(Routes.course(s.course.id)),
                  onLongPress: () => showSessionForm(context, ref, session: s.session),
                ),
              ),
          Divider(color: c.tokens.outlineVariant, height: AppSpacing.lg),
        ],
      ],
    );
  }
}
