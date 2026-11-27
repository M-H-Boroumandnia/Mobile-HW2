import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../domain/enums.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../labels.dart';
import 'app_card.dart';
import 'status_badge.dart';

String remainingLabel(AppLocalizations l, DateTime now, DateTime target) {
  final days = dateOnly(target).difference(dateOnly(now)).inDays;
  if (days <= 0) {
    final hours = target.difference(now).inHours;
    return hours > 0 ? l.hoursLeft(hours) : l.dueToday;
  }
  return l.daysLeft(days);
}

class ClassSessionCard extends ConsumerWidget {
  const ClassSessionCard({super.key, required this.session, this.onTap, this.onLongPress, this.highlight = false});

  final SessionView session;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool highlight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final fmt = ref.watch(formatterProvider);
    final text = Theme.of(context).textTheme;
    final color = c.accent(session.course.color);
    final s = session.session;
    return AppCard(
      onTap: onTap,
      onLongPress: onLongPress,
      borderColor: highlight ? color : null,
      padding: const EdgeInsets.all(AppSpacing.md12),
      child: IntrinsicHeight(
        child: Row(
          children: [
            AccentBar(color: color),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(session.course.title, style: text.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(
                    '${s.classroom} • ${session.course.instructor}',
                    style: text.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    AppLocalizations.of(context).sessionTime(fmt.clock(s.startTime), fmt.clock(s.endTime)),
                    style: text.labelSmall?.copyWith(color: color, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Center(
              child: AppTag(
                label: fmt.clock(s.startTime),
                foreground: color,
                background: c.accentContainer(session.course.color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AssignmentSummaryCard extends ConsumerWidget {
  const AssignmentSummaryCard({super.key, required this.view, required this.now, this.onTap, this.showCourse = true});

  final AssignmentView view;
  final DateTime now;
  final VoidCallback? onTap;
  final bool showCourse;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final text = Theme.of(context).textTheme;
    final status = view.statusAt(now);
    final badgeLabel = switch (status) {
      ActivityStatus.extended => l.extendedUntil(fmt.dayMonth(view.deadline)),
      ActivityStatus.completed || ActivityStatus.overdue => null,
      _ => remainingLabel(l, now, view.deadline),
    };
    final details = [
      if (showCourse) view.course.title,
      if (view.checklist.isNotEmpty)
        l.progressOf(view.doneCount, view.checklist.length)
      else
        l.dueOn(fmt.dayMonthTime(view.deadline)),
    ].join(' • ');
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  view.assignment.title,
                  style: text.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              StatusBadge(status: status, label: badgeLabel),
            ],
          ),
          const SizedBox(height: 6),
          Text(details, style: text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: AppSpacing.sm),
          ProgressTrack(
            value: view.progress,
            color: status == ActivityStatus.overdue
                ? c.overdue.foreground
                : (status == ActivityStatus.completed ? c.completed.foreground : null),
          ),
        ],
      ),
    );
  }
}

class AlertCard extends StatelessWidget {
  const AlertCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final text = Theme.of(context).textTheme;
    return AppCard(
      onTap: onTap,
      color: c.examCard,
      borderColor: c.examCardBorder,
      elevated: false,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: text.titleMedium?.copyWith(color: c.examCardText),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: text.bodySmall?.copyWith(color: c.examCardText),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: AppSpacing.sm),
            Text(trailing!, style: text.labelMedium?.copyWith(color: c.examCardText)),
          ],
          const SizedBox(width: AppSpacing.md12),
          Icon(icon, color: c.examCardText, size: 22),
        ],
      ),
    );
  }
}

class ExamAlertCard extends ConsumerWidget {
  const ExamAlertCard({super.key, required this.exam, required this.now, this.onTap});

  final ExamView exam;
  final DateTime now;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final title = exam.exam.title ?? l.examTitle(l.examType(exam.type), exam.course.title);
    return AlertCard(
      icon: Icons.star_outline_rounded,
      title: title,
      subtitle: '${fmt.dayMonthTime(exam.exam.examDate)} • ${exam.exam.classroom}',
      trailing: remainingLabel(l, now, exam.exam.examDate),
      onTap: onTap,
    );
  }
}
