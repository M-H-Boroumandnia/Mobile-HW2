import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../domain/enums.dart';
import '../../../domain/models.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/labels.dart';
import '../../../shared/widgets/app_card.dart';
import '../../forms/session_form.dart';

class OverviewTab extends ConsumerWidget {
  const OverviewTab({super.key, required this.view, this.readOnly = false});

  final CourseView view;
  final bool readOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final now = currentTime(ref);
    final c = context.colors;
    final t = c.tokens;
    final text = Theme.of(context).textTheme;
    final color = c.accent(view.course.color);
    final course = view.course;

    Widget info(IconData icon, String label, String value) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: t.onSurfaceVariant),
              const SizedBox(width: 4),
              Text(label, style: text.bodySmall),
            ],
          ),
          const SizedBox(height: 2),
          Text(value, style: text.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
        ],
      ),
    );

    final statusCounts = <ActivityStatus, int>{};
    for (final a in view.assignments) {
      statusCounts.update(a.statusAt(now), (v) => v + 1, ifAbsent: () => 1);
    }
    final nextExam = view.exams.where((e) => !e.isPast(now)).firstOrNull;

    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, 96),
      children: [
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Container(height: 6, color: color),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Row(
                      children: [
                        info(Icons.person_outline_rounded, l.overviewInstructor, course.instructor),
                        info(Icons.tag_rounded, l.overviewCode, course.code),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md12),
                    Row(
                      children: [
                        info(Icons.layers_outlined, l.overviewCredits, l.creditsValue(course.credits)),
                        info(Icons.place_outlined, l.overviewRoom, course.defaultRoom ?? '—'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(l.overviewSessions, style: text.titleMedium?.copyWith(fontSize: 14)),
        const SizedBox(height: AppSpacing.sm),
        if (view.sessions.isEmpty)
          AppCard(
            child: Text(l.noSessions, style: text.bodyMedium?.copyWith(color: t.onSurfaceVariant)),
          )
        else
          for (final s in view.sessions)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: AppCard(
                onTap: readOnly ? null : () => showSessionForm(context, ref, session: s.session),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: [
                    IconCircle(
                      icon: Icons.schedule_rounded,
                      color: color,
                      background: c.accentContainer(course.color),
                      size: 34,
                      iconSize: 18,
                    ),
                    const SizedBox(width: AppSpacing.md12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(fmt.weekday(s.session.dayOfWeek), style: text.titleSmall),
                          Text(s.session.classroom, style: text.bodySmall),
                        ],
                      ),
                    ),
                    Text(
                      l.sessionTime(fmt.clock(s.session.startTime), fmt.clock(s.session.endTime)),
                      style: text.labelMedium?.copyWith(color: color),
                    ),
                  ],
                ),
              ),
            ),
        const SizedBox(height: AppSpacing.md),
        Text(l.overviewActivity, style: text.titleMedium?.copyWith(fontSize: 14)),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(kindIcon(AgendaKind.assignment), size: 18, color: c.kindColor(AgendaKind.assignment)),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(l.assignmentsCount(view.assignments.length), style: text.titleSmall)),
                ],
              ),
              if (statusCounts.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final entry in statusCounts.entries)
                      AppTag(
                        label: '${l.status(entry.key)} ${fmt.number(entry.value)}',
                        foreground: c.tone(entry.key).foreground,
                        background: c.tone(entry.key).background,
                        borderColor: c.tone(entry.key).border,
                        minWidth: 0,
                        height: 22,
                      ),
                  ],
                ),
              ],
              const Divider(height: 24),
              for (final p in view.projects) ...[
                Row(
                  children: [
                    Icon(kindIcon(AgendaKind.projectPhase), size: 18, color: c.kindColor(AgendaKind.projectPhase)),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        p.project.title,
                        style: text.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      fmt.digits('${(p.progress * 100).round()}%'),
                      style: text.labelMedium?.copyWith(color: t.secondary),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ProgressTrack(value: p.progress, color: t.secondary),
                const SizedBox(height: AppSpacing.md12),
              ],
              Row(
                children: [
                  Icon(kindIcon(AgendaKind.exam), size: 18, color: t.tertiary),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      nextExam == null
                          ? l.examsCount(0)
                          : '${nextExam.exam.title ?? l.examType(nextExam.type)} • ${fmt.shortDate(nextExam.exam.examDate)}',
                      style: text.titleSmall,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
