import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../domain/academic_snapshot.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/top_bar.dart';
import '../forms/semester_form.dart';

class SemestersScreen extends ConsumerWidget {
  const SemestersScreen({super.key});

  Future<void> _startNew(BuildContext context, WidgetRef ref, AcademicSnapshot snapshot) async {
    final l = AppLocalizations.of(context);
    if (snapshot.activeSemester != null) {
      final ok = await showConfirmDialog(
        context,
        title: l.endSemesterTitle,
        message: l.endSemesterBody,
        confirmLabel: l.archiveAndStart,
      );
      if (!ok || !context.mounted) return;
    }
    final hadActive = snapshot.activeSemester != null;
    final created = await showSemesterForm(context, ref);
    if (created && context.mounted) showAppSnack(context, hadActive ? l.semesterArchived : l.semesterCreated);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final snapshot = ref.watch(snapshotProvider).value;
    final c = context.colors;
    final t = c.tokens;
    final text = Theme.of(context).textTheme;
    if (snapshot == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final active = snapshot.activeSemester;
    final archived = snapshot.archivedSemesters;

    return Scaffold(
      appBar: TopBar(title: l.semestersTitle, subtitle: l.semestersSubtitle, showBack: true),
      body: ContentWidth(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            if (active != null) ...[
              AppCard(
                radius: AppRadius.lg,
                color: t.primaryContainer,
                borderColor: t.primary,
                elevated: false,
                onTap: () => showSemesterForm(context, ref, semester: active),
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            active.title,
                            style: text.titleMedium?.copyWith(fontSize: 14, color: t.onPrimaryContainer),
                          ),
                        ),
                        AppTag(label: l.activeTag, foreground: t.onPrimary, background: t.primary, height: 20),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l.semesterStats(snapshot.courses.length, snapshot.activeCredits),
                      style: text.bodySmall?.copyWith(color: t.onPrimaryContainer),
                    ),
                    Text(
                      '${fmt.numericDate(active.startDate)} — ${fmt.numericDate(active.endDate)}',
                      style: text.bodySmall?.copyWith(color: t.onPrimaryContainer),
                    ),
                    const SizedBox(height: AppSpacing.md12),
                    SizedBox(
                      width: 200,
                      child: OutlinedButton.icon(
                        onPressed: () => _startNew(context, ref, snapshot),
                        icon: const Icon(Icons.archive_outlined, size: 18),
                        label: Text(l.endSemester),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: t.primary,
                          backgroundColor: t.surface,
                          side: BorderSide(color: t.outline),
                          minimumSize: const Size(0, 36),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
            Text(l.pastSemesters, style: text.titleMedium),
            const SizedBox(height: AppSpacing.md12),
            if (archived.isEmpty)
              AppCard(
                child: Text(l.noPastSemesters, style: text.bodyMedium?.copyWith(color: t.onSurfaceVariant)),
              )
            else
              for (final s in archived)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md12),
                  child: AppCard(
                    radius: AppRadius.md,
                    onTap: () => context.push(Routes.archivedSemester(s.id)),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.title, style: text.titleSmall),
                              const SizedBox(height: 3),
                              Text(
                                l.pastStats(
                                  s.gpa == null ? l.noGpa : fmt.number(s.gpa!, decimals: 2),
                                  s.totalCredits > 0 ? s.totalCredits : snapshot.creditsOf(s.id),
                                  snapshot.coursesOf(s.id).length,
                                ),
                                style: text.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded, color: t.onSurfaceVariant),
                      ],
                    ),
                  ),
                ),
            const SizedBox(height: AppSpacing.sm),
            FilledButton.icon(
              onPressed: () => _startNew(context, ref, snapshot),
              icon: const Icon(Icons.add_rounded),
              label: Text(l.newSemester),
            ),
          ],
        ),
      ),
    );
  }
}
