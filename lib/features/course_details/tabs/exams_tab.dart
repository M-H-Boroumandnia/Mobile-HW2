import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/calendar_system.dart';
import '../../../domain/enums.dart';
import '../../../domain/models.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/labels.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/controls.dart';
import '../../forms/exam_form.dart';

class ExamsTab extends ConsumerWidget {
  const ExamsTab({super.key, required this.view});

  final CourseView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    if (view.exams.isEmpty) {
      return SingleChildScrollView(
        child: EmptyState(
          icon: Icons.star_outline_rounded,
          color: context.tokens.tertiary,
          title: l.noExamsTitle,
          body: l.noExamsBody,
          actionLabel: l.addExam,
          onAction: () => showExamForm(context, ref, courseId: view.course.id),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, 96),
      itemCount: view.exams.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md12),
      itemBuilder: (context, i) => _ExamCard(exam: view.exams[i]),
    );
  }
}

class _ExamCard extends ConsumerStatefulWidget {
  const _ExamCard({required this.exam});

  final ExamView exam;

  @override
  ConsumerState<_ExamCard> createState() => _ExamCardState();
}

class _ExamCardState extends ConsumerState<_ExamCard> {
  double? _dragPrep;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final now = currentTime(ref);
    final c = context.colors;
    final t = c.tokens;
    final text = Theme.of(context).textTheme;
    final e = widget.exam;
    final past = e.isPast(now);
    final days = dateOnly(e.exam.examDate).difference(dateOnly(now)).inDays;
    final prep = _dragPrep ?? e.exam.prepPercent.toDouble();
    final urgent = !past && days <= 7;
    final countdown = urgent ? c.overdue : c.notStarted;
    final topics = (e.exam.topics ?? '').split(RegExp('[,،]')).map((s) => s.trim()).where((s) => s.isNotEmpty).toList();

    return AppCard(
      radius: AppRadius.lg,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        AppTag(
                          label: l.examType(e.type),
                          foreground: c.overdue.foreground,
                          background: c.overdue.background,
                          minWidth: 0,
                          height: 22,
                        ),
                        if (past)
                          AppTag(
                            label: l.examHeld,
                            foreground: c.completed.foreground,
                            background: c.completed.background,
                            minWidth: 0,
                            height: 22,
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(e.exam.title ?? l.examTitle(l.examType(e.type), e.course.title), style: text.titleMedium),
                    const SizedBox(height: 2),
                    Text('${fmt.fullDate(e.exam.examDate)} • ${fmt.time(e.exam.examDate)}', style: text.bodySmall),
                    Text(
                      [
                        e.exam.classroom,
                        if (e.exam.seatNumber != null) l.seatValue(fmt.digits(e.exam.seatNumber!)),
                      ].join(' • '),
                      style: text.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    onTap: () => showExamForm(context, ref, existing: e, courseId: e.course.id),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Icon(Icons.edit_outlined, size: 16, color: t.onSurfaceVariant),
                    ),
                  ),
                  if (!past) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      width: 76,
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: countdown.background,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(color: countdown.border),
                      ),
                      child: Column(
                        children: [
                          Text(
                            fmt.number(days),
                            style: text.headlineSmall?.copyWith(color: countdown.foreground, height: 1.1),
                          ),
                          Text(
                            l.daysLeftUnit,
                            textAlign: TextAlign.center,
                            style: text.labelSmall?.copyWith(color: countdown.foreground, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          if (topics.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(l.fieldTopics, style: text.labelMedium),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final topic in topics)
                  AppTag(
                    label: topic,
                    foreground: t.onSurfaceVariant,
                    background: t.surfaceContainerHigh,
                    minWidth: 0,
                    height: 22,
                  ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(kindIcon(AgendaKind.exam), size: 16, color: t.tertiary),
              const SizedBox(width: 4),
              Text(l.prepLevel(prep.round()), style: text.labelMedium?.copyWith(color: t.tertiary)),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: t.tertiary,
              thumbColor: t.tertiary,
              overlayShape: SliderComponentShape.noOverlay,
            ),
            child: Slider(
              value: prep,
              max: 100,
              divisions: 10,
              label: fmt.digits('${prep.round()}%'),
              onChanged: (v) => setState(() => _dragPrep = v),
              onChangeEnd: (v) async {
                await ref.read(repositoryProvider).setExamPrep(e.exam.id, v.round());
                if (mounted) setState(() => _dragPrep = null);
              },
            ),
          ),
        ],
      ),
    );
  }
}
