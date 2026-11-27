import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/top_bar.dart';
import '../courses/courses_screen.dart';

class ArchivedSemesterScreen extends ConsumerWidget {
  const ArchivedSemesterScreen({super.key, required this.semesterId});

  final int semesterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final now = currentTime(ref);
    final snapshot = ref.watch(snapshotProvider).value;
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    final semester = snapshot?.semesters.where((s) => s.id == semesterId).firstOrNull;
    if (snapshot == null || semester == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final courses = snapshot.coursesOf(semesterId);

    return Scaffold(
      appBar: TopBar(
        title: semester.title,
        subtitle: l.pastStats(
          semester.gpa == null ? l.noGpa : fmt.number(semester.gpa!, decimals: 2),
          semester.totalCredits > 0 ? semester.totalCredits : snapshot.creditsOf(semesterId),
          courses.length,
        ),
        showBack: true,
        actions: [
          SquareIconButton(
            icon: Icons.delete_outline_rounded,
            color: t.error,
            tooltip: l.delete,
            onPressed: () async {
              final ok = await showConfirmDialog(
                context,
                title: l.deleteSemesterTitle,
                message: l.deleteSemesterBody,
                confirmLabel: l.delete,
              );
              if (!ok) return;
              await ref.read(repositoryProvider).deleteSemester(semesterId);
              if (context.mounted) context.pop();
            },
          ),
        ],
      ),
      body: ContentWidth(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            AppCard(
              color: t.surfaceContainerHigh,
              elevated: false,
              child: Row(
                children: [
                  Icon(Icons.inventory_2_outlined, color: t.onSurfaceVariant),
                  const SizedBox(width: AppSpacing.md12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.archivedTag, style: text.titleSmall),
                        Text(
                          '${l.archivedReadOnly} ${fmt.numericDate(semester.startDate)} — ${fmt.numericDate(semester.endDate)}',
                          style: text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            for (final cv in courses)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md12),
                child: CourseCard(view: cv, now: now, onTap: () => context.push(Routes.course(cv.course.id))),
              ),
          ],
        ),
      ),
    );
  }
}
