import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/top_bar.dart';
import '../forms/assignment_form.dart';
import '../forms/course_form.dart';
import '../forms/exam_form.dart';
import '../forms/project_form.dart';
import '../forms/session_form.dart';
import 'tabs/assignments_tab.dart';
import 'tabs/exams_tab.dart';
import 'tabs/overview_tab.dart';
import 'tabs/projects_tab.dart';

enum CourseTab { overview, assignments, projects, exams }

class CourseDetailsScreen extends ConsumerStatefulWidget {
  const CourseDetailsScreen({super.key, required this.courseId, this.initialTab = CourseTab.overview});

  final int courseId;
  final CourseTab initialTab;

  @override
  ConsumerState<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends ConsumerState<CourseDetailsScreen> {
  late CourseTab _tab = widget.initialTab;

  String _tabLabel(AppLocalizations l, CourseTab tab) => switch (tab) {
    CourseTab.overview => l.tabOverview,
    CourseTab.assignments => l.tabAssignments,
    CourseTab.projects => l.tabProjects,
    CourseTab.exams => l.tabExams,
  };

  Future<void> _add(CourseView view) => switch (_tab) {
    CourseTab.overview => showSessionForm(context, ref, courseId: view.course.id),
    CourseTab.assignments => showAssignmentForm(context, ref, courseId: view.course.id),
    CourseTab.projects => showProjectForm(context, ref, courseId: view.course.id),
    CourseTab.exams => showExamForm(context, ref, courseId: view.course.id),
  };

  String _addLabel(AppLocalizations l) => switch (_tab) {
    CourseTab.overview => l.addSession,
    CourseTab.assignments => l.addAssignment,
    CourseTab.projects => l.addProject,
    CourseTab.exams => l.addExam,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final snapshot = ref.watch(snapshotProvider).value;
    final view = snapshot?.course(widget.courseId);
    if (snapshot != null && view == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && context.canPop()) context.pop();
      });
    }
    if (view == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final archived = snapshot!.activeSemester?.id != view.course.semesterId;

    return Scaffold(
      appBar: TopBar(
        title: view.course.title,
        subtitle: l.courseCodeInstructor(view.course.code, view.course.instructor),
        showBack: true,
        actions: [
          if (!archived)
            SquareIconButton(
              icon: Icons.edit_outlined,
              tooltip: l.courseFormEdit,
              onPressed: () => showCourseForm(context, ref, course: view.course),
            ),
        ],
      ),
      floatingActionButton: archived
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _add(view),
              icon: const Icon(Icons.add_rounded),
              label: Text(_addLabel(l)),
            ),
      body: ContentWidth(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md12, AppSpacing.md, AppSpacing.md12),
              child: SegmentedTabs<CourseTab>(
                values: CourseTab.values,
                selected: _tab,
                labelOf: (t) => _tabLabel(l, t),
                onChanged: (t) => setState(() => _tab = t),
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: KeyedSubtree(
                  key: ValueKey(_tab),
                  child: switch (_tab) {
                    CourseTab.overview => OverviewTab(view: view, readOnly: archived),
                    CourseTab.assignments => AssignmentsTab(view: view),
                    CourseTab.projects => ProjectsTab(view: view),
                    CourseTab.exams => ExamsTab(view: view),
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
