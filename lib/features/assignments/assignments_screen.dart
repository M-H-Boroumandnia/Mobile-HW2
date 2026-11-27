import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../domain/enums.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/academic_cards.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/top_bar.dart';
import '../course_details/course_details_screen.dart';
import '../forms/assignment_form.dart';

enum _Filter { active, overdue, done, all }

class AssignmentsScreen extends ConsumerStatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  ConsumerState<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends ConsumerState<AssignmentsScreen> {
  _Filter _filter = _Filter.active;

  bool _accept(AssignmentView a, DateTime now) => switch (_filter) {
    _Filter.active => !a.assignment.isCompleted,
    _Filter.overdue => a.statusAt(now) == ActivityStatus.overdue,
    _Filter.done => a.assignment.isCompleted,
    _Filter.all => true,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final now = currentTime(ref);
    final snapshot = ref.watch(snapshotProvider).value;
    final all = snapshot?.assignments ?? const <AssignmentView>[];
    final visible = all.where((a) => _accept(a, now)).toList();
    final labels = {
      _Filter.active: l.filterActive,
      _Filter.overdue: l.filterOverdue,
      _Filter.done: l.filterDone,
      _Filter.all: l.filterAll,
    };

    return Scaffold(
      appBar: TopBar(
        title: l.assignmentsTitle,
        subtitle: l.assignmentsSubtitle(all.where((a) => !a.assignment.isCompleted).length),
        showBack: true,
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l.addAssignment,
        onPressed: () => showAssignmentForm(context, ref),
        child: const Icon(Icons.add_rounded),
      ),
      body: ContentWidth(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md12, AppSpacing.md, AppSpacing.md12),
              child: ChipBar(
                children: [
                  for (final f in _Filter.values)
                    AppChip(label: labels[f]!, selected: _filter == f, onTap: () => setState(() => _filter = f)),
                ],
              ),
            ),
            Expanded(
              child: visible.isEmpty
                  ? SingleChildScrollView(
                      child: EmptyState(
                        icon: Icons.task_alt_rounded,
                        color: context.tokens.success,
                        title: l.noDeadlines,
                        body: l.noAssignmentsBody,
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, 96),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md12),
                      itemBuilder: (context, i) => AssignmentSummaryCard(
                        view: visible[i],
                        now: now,
                        onTap: () => context.push(Routes.course(visible[i].course.id, tab: CourseTab.assignments)),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
