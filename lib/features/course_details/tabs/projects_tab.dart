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
import '../../../shared/widgets/controls.dart';
import '../../../shared/widgets/form_fields.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../forms/project_form.dart';

class ProjectsTab extends ConsumerWidget {
  const ProjectsTab({super.key, required this.view});

  final CourseView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    if (view.projects.isEmpty) {
      return SingleChildScrollView(
        child: EmptyState(
          icon: Icons.account_tree_outlined,
          color: context.tokens.secondary,
          title: l.noProjectsTitle,
          body: l.noProjectsBody,
          actionLabel: l.addProject,
          onAction: () => showProjectForm(context, ref, courseId: view.course.id),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, 96),
      itemCount: view.projects.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md12),
      itemBuilder: (context, i) => _ProjectCard(project: view.projects[i]),
    );
  }
}

class _ProjectCard extends ConsumerWidget {
  const _ProjectCard({required this.project});

  final ProjectView project;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final now = currentTime(ref);
    final c = context.colors;
    final t = c.tokens;
    final text = Theme.of(context).textTheme;
    final current = project.currentPhase;
    final status = project.statusAt(now);
    return AppCard(
      radius: AppRadius.lg,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppTag(
                label: l.kindProject,
                foreground: c.inProgress.foreground,
                background: c.inProgress.background,
                minWidth: 0,
                height: 22,
              ),
              const SizedBox(width: 6),
              AppTag(
                label: current == null ? l.allPhasesDone : l.phaseOf(current.phase.phaseNumber, project.phases.length),
                foreground: t.secondary,
                background: c.accentContainer(AppHues.project),
                borderColor: t.secondary.withValues(alpha: 0.35),
                minWidth: 0,
                height: 22,
              ),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                onTap: () => showProjectForm(context, ref, existing: project, courseId: project.course.id),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(Icons.edit_outlined, size: 16, color: t.onSurfaceVariant),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(project.project.title, style: text.titleMedium),
          if (project.project.description != null) ...[
            const SizedBox(height: 4),
            Text(project.project.description!, style: text.bodySmall),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ProgressTrack(value: project.progress, color: t.secondary),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                fmt.digits('${(project.progress * 100).round()}%'),
                style: text.labelMedium?.copyWith(color: t.secondary),
              ),
              const SizedBox(width: AppSpacing.sm),
              StatusBadge(status: status),
            ],
          ),
          const SizedBox(height: AppSpacing.md12),
          for (final phase in project.phases) _PhaseTile(phase: phase, isCurrent: phase == current),
        ],
      ),
    );
  }
}

class _PhaseTile extends ConsumerStatefulWidget {
  const _PhaseTile({required this.phase, required this.isCurrent});

  final PhaseView phase;
  final bool isCurrent;

  @override
  ConsumerState<_PhaseTile> createState() => _PhaseTileState();
}

class _PhaseTileState extends ConsumerState<_PhaseTile> {
  late bool _expanded = widget.isCurrent;
  final _task = TextEditingController();

  @override
  void dispose() {
    _task.dispose();
    super.dispose();
  }

  Future<void> _addTask() async {
    final title = _task.text.trim();
    if (title.isEmpty) return;
    _task.clear();
    await ref.read(repositoryProvider).addTask(widget.phase.phase.id, title);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final now = currentTime(ref);
    final repo = ref.read(repositoryProvider);
    final c = context.colors;
    final t = c.tokens;
    final text = Theme.of(context).textTheme;
    final ph = widget.phase.phase;
    final status = widget.phase.statusAt(now);
    final tone = c.tone(status);

    return Container(
      margin: const EdgeInsets.only(top: AppSpacing.sm),
      decoration: BoxDecoration(
        color: widget.isCurrent ? t.surfaceContainerLow : t.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: widget.isCurrent ? t.secondary.withValues(alpha: 0.4) : t.outlineVariant),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(AppRadius.md),
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 13,
                    backgroundColor: tone.background,
                    child: ph.isCompleted
                        ? Icon(Icons.check_rounded, size: 16, color: tone.foreground)
                        : Text(fmt.number(ph.phaseNumber), style: text.labelMedium?.copyWith(color: tone.foreground)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ph.title,
                          style: text.titleSmall?.copyWith(
                            decoration: ph.isCompleted ? TextDecoration.lineThrough : null,
                            color: ph.isCompleted ? t.onSurfaceVariant : t.onSurface,
                          ),
                        ),
                        Text(
                          '${l.phaseDeadline(fmt.dayMonthTime(ph.deadline))} • ${l.status(status)}',
                          style: text.bodySmall?.copyWith(color: status == ActivityStatus.overdue ? t.error : null),
                        ),
                      ],
                    ),
                  ),
                  Icon(_expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: t.onSurfaceVariant),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.topCenter,
            child: !_expanded
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                    child: Column(
                      children: [
                        for (final task in widget.phase.tasks)
                          Row(
                            children: [
                              Checkbox(
                                value: task.isCompleted,
                                activeColor: t.secondary,
                                visualDensity: VisualDensity.compact,
                                onChanged: (_) => repo.toggleTask(task),
                              ),
                              Expanded(
                                child: Text(
                                  task.title,
                                  style: text.bodyMedium?.copyWith(
                                    color: task.isCompleted ? t.onSurfaceVariant : t.onSurface,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: l.delete,
                                visualDensity: VisualDensity.compact,
                                onPressed: () => repo.deleteTask(task.id),
                                icon: Icon(Icons.close_rounded, size: 16, color: t.disabled),
                              ),
                            ],
                          ),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _task,
                                textDirection: directionOfText(_task.text),
                                onChanged: (_) => setState(() {}),
                                onSubmitted: (_) => _addTask(),
                                style: text.bodyMedium,
                                decoration: InputDecoration(
                                  hintText: l.taskHint,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            IconButton.filledTonal(
                              tooltip: l.addTask,
                              onPressed: _addTask,
                              icon: const Icon(Icons.add_rounded),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => repo.setPhaseCompleted(ph.id, !ph.isCompleted),
                            icon: Icon(ph.isCompleted ? Icons.replay_rounded : Icons.flag_outlined, size: 18),
                            label: Text(ph.isCompleted ? l.reopen : l.markPhaseDone),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: ph.isCompleted ? t.onSurfaceVariant : c.completed.foreground,
                              backgroundColor: ph.isCompleted ? t.surface : c.completed.background,
                              side: BorderSide(color: ph.isCompleted ? t.outlineVariant : c.completed.border),
                              minimumSize: const Size(0, 36),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
