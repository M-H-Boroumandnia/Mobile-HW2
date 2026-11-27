import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/labels.dart';
import '../../shared/widgets/feedback.dart';
import 'assignment_form.dart';
import 'course_form.dart';
import 'event_form.dart';
import 'exam_form.dart';
import 'project_form.dart';
import 'session_form.dart';

Future<void> showQuickAddSheet(BuildContext context, WidgetRef ref) {
  return showAppSheet<void>(context, (_) => _QuickAddSheet(parentRef: ref));
}

class _QuickAddSheet extends StatelessWidget {
  const _QuickAddSheet({required this.parentRef});

  final WidgetRef parentRef;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.colors;
    final options = <(IconData, String, Color, Future<void> Function(BuildContext))>[
      (
        kindIcon(AgendaKind.assignment),
        l.kindAssignment,
        c.kindColor(AgendaKind.assignment),
        (ctx) => showAssignmentForm(ctx, parentRef),
      ),
      (kindIcon(AgendaKind.exam), l.kindExam, c.kindColor(AgendaKind.exam), (ctx) => showExamForm(ctx, parentRef)),
      (
        kindIcon(AgendaKind.projectPhase),
        l.kindProject,
        c.kindColor(AgendaKind.projectPhase),
        (ctx) => showProjectForm(ctx, parentRef),
      ),
      (kindIcon(AgendaKind.event), l.kindEvent, c.kindColor(AgendaKind.event), (ctx) => showEventForm(ctx)),
      (Icons.menu_book_outlined, l.addCourse, c.tokens.primary, (ctx) => showCourseForm(ctx, parentRef)),
      (Icons.view_agenda_outlined, l.addSession, c.accent(AppHues.session), (ctx) => showSessionForm(ctx, parentRef)),
    ];
    return SheetScaffold(
      title: l.quickAddTitle,
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: AppSpacing.md12,
        crossAxisSpacing: AppSpacing.md12,
        childAspectRatio: 1.05,
        children: [
          for (final (icon, label, color, open) in options)
            Material(
              color: c.tokens.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.card),
                side: BorderSide(color: c.tokens.outlineVariant),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadius.card),
                onTap: () async {
                  final navigator = Navigator.of(context)..pop();
                  await open(navigator.context);
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(color: color.withValues(alpha: 0.14), shape: BoxShape.circle),
                      child: Icon(icon, color: color, size: 22),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(label, style: Theme.of(context).textTheme.titleSmall, textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
