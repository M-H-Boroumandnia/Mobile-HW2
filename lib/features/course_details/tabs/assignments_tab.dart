import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../domain/enums.dart';
import '../../../domain/models.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/academic_cards.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/controls.dart';
import '../../../shared/widgets/feedback.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../forms/assignment_form.dart';
import '../../forms/extend_deadline_sheet.dart';

class AssignmentsTab extends ConsumerWidget {
  const AssignmentsTab({super.key, required this.view});

  final CourseView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final now = currentTime(ref);
    final items = [...view.assignments]
      ..sort((a, b) {
        if (a.assignment.isCompleted != b.assignment.isCompleted) return a.assignment.isCompleted ? 1 : -1;
        return a.deadline.compareTo(b.deadline);
      });
    if (items.isEmpty) {
      return SingleChildScrollView(
        child: EmptyState(
          icon: Icons.assignment_outlined,
          color: context.tokens.tertiary,
          title: l.noAssignmentsTitle,
          body: l.noAssignmentsBody,
          actionLabel: l.addAssignment,
          onAction: () => showAssignmentForm(context, ref, courseId: view.course.id),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, 96),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md12),
      itemBuilder: (context, i) => AssignmentDetailCard(view: items[i], now: now),
    );
  }
}

class AssignmentDetailCard extends ConsumerStatefulWidget {
  const AssignmentDetailCard({super.key, required this.view, required this.now});

  final AssignmentView view;
  final DateTime now;

  @override
  ConsumerState<AssignmentDetailCard> createState() => _AssignmentDetailCardState();
}

class _AssignmentDetailCardState extends ConsumerState<AssignmentDetailCard> {
  bool _showHistory = false;

  Future<void> _extend() async {
    final l = AppLocalizations.of(context);
    final fmt = ref.read(formatterProvider);
    final date = await showExtendDeadlineSheet(context, widget.view);
    if (date != null && mounted) showAppSnack(context, l.extendSuccess(fmt.dayMonth(date)));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final repo = ref.read(repositoryProvider);
    final c = context.colors;
    final t = c.tokens;
    final text = Theme.of(context).textTheme;
    final v = widget.view;
    final a = v.assignment;
    final status = v.statusAt(widget.now);
    final badge = switch (status) {
      ActivityStatus.extended => l.extendedUntil(fmt.dayMonth(v.deadline)),
      ActivityStatus.notStarted || ActivityStatus.inProgress => remainingLabel(l, widget.now, v.deadline),
      _ => null,
    };

    return AppCard(
      radius: AppRadius.lg,
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 14, AppSpacing.md, AppSpacing.md12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(a.title, style: text.titleMedium)),
              InkWell(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                onTap: () => showAssignmentForm(context, ref, existing: v, courseId: v.course.id),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(Icons.edit_outlined, size: 16, color: t.onSurfaceVariant),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(child: Text(l.officialDeadline(fmt.dayMonthTime(a.originalDeadline)), style: text.bodySmall)),
              StatusBadge(status: status, label: badge),
            ],
          ),
          if (a.description != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(a.description!, style: text.bodyMedium?.copyWith(color: t.onSurfaceVariant, height: 1.6)),
          ],
          if (v.checklist.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(l.checklistProgress(v.doneCount, v.checklist.length), style: text.labelMedium),
            const SizedBox(height: 4),
            for (final item in v.checklist)
              InkWell(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                onTap: a.isCompleted ? null : () => repo.toggleChecklistItem(item),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        child: item.isDone
                            ? Icon(
                                Icons.check_circle_outline_rounded,
                                key: const ValueKey(true),
                                color: t.success,
                                size: 22,
                              )
                            : Icon(
                                Icons.radio_button_unchecked_rounded,
                                key: const ValueKey(false),
                                color: t.disabled,
                                size: 22,
                              ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          item.title,
                          style: text.bodyMedium?.copyWith(color: item.isDone ? t.onSurface : t.onSurfaceVariant),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: AppSpacing.sm),
          ProgressTrack(
            value: v.progress,
            color: status == ActivityStatus.completed ? t.success : (status == ActivityStatus.overdue ? t.error : null),
          ),
          if (v.extensions.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            InkWell(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              onTap: () => setState(() => _showHistory = !_showHistory),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(Icons.history_rounded, size: 16, color: c.extended.foreground),
                    const SizedBox(width: 4),
                    Text(l.extensionHistory, style: text.labelMedium?.copyWith(color: c.extended.foreground)),
                    Icon(
                      _showHistory ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                      size: 18,
                      color: c.extended.foreground,
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              child: !_showHistory
                  ? const SizedBox(width: double.infinity)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final x in v.extensions)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(start: 20, bottom: 6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l.extensionEntry(
                                    fmt.dayMonthTime(x.previousDeadline),
                                    fmt.dayMonthTime(x.newDeadline),
                                  ),
                                  style: text.bodySmall?.copyWith(color: t.onSurface),
                                ),
                                if (x.reason != null) Text(x.reason!, style: text.bodySmall),
                              ],
                            ),
                          ),
                      ],
                    ),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              if (!a.isCompleted) ...[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _extend,
                    icon: const Icon(Icons.more_time_rounded, size: 18),
                    label: Text(l.extendAction),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: c.extended.foreground,
                      backgroundColor: c.extended.background,
                      side: BorderSide(color: c.extended.border),
                      minimumSize: const Size(0, 36),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => repo.setAssignmentCompleted(a.id, !a.isCompleted),
                  icon: Icon(a.isCompleted ? Icons.replay_rounded : Icons.task_alt_rounded, size: 18),
                  label: Text(a.isCompleted ? l.reopen : l.markComplete),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: a.isCompleted ? t.onSurfaceVariant : c.completed.foreground,
                    backgroundColor: a.isCompleted ? t.surface : c.completed.background,
                    side: BorderSide(color: a.isCompleted ? t.outlineVariant : c.completed.border),
                    minimumSize: const Size(0, 36),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
