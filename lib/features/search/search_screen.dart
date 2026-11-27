import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../data/database/app_database.dart';
import '../../domain/academic_snapshot.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/labels.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/form_fields.dart';
import '../../shared/widgets/top_bar.dart';
import '../course_details/course_details_screen.dart';
import '../forms/event_form.dart';

enum SearchKind { assignment, course, project, exam, event }

class SearchResult {
  const SearchResult({required this.kind, required this.title, required this.subtitle, this.courseId, this.event});

  final SearchKind kind;
  final String title;
  final String subtitle;
  final int? courseId;
  final Event? event;
}

List<SearchResult> searchAll(AcademicSnapshot snapshot, String query, AppLocalizations l, AppFormatter fmt) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return const [];
  bool hit(String? value) => value != null && value.toLowerCase().contains(q);
  final results = <SearchResult>[];
  for (final a in snapshot.assignments) {
    if (hit(a.assignment.title) || hit(a.assignment.description) || a.checklist.any((c) => hit(c.title))) {
      results.add(
        SearchResult(
          kind: SearchKind.assignment,
          title: a.assignment.title,
          subtitle: '${a.course.title} • ${fmt.dayMonth(a.deadline)}',
          courseId: a.course.id,
        ),
      );
    }
  }
  for (final cv in snapshot.courses) {
    final c = cv.course;
    if (hit(c.title) || hit(c.code) || hit(c.instructor)) {
      results.add(
        SearchResult(kind: SearchKind.course, title: c.title, subtitle: '${c.code} • ${c.instructor}', courseId: c.id),
      );
    }
  }
  for (final p in snapshot.projects) {
    if (hit(p.project.title) || hit(p.project.description)) {
      results.add(
        SearchResult(kind: SearchKind.project, title: p.project.title, subtitle: p.course.title, courseId: p.course.id),
      );
    }
    for (final ph in p.phases) {
      if (hit(ph.phase.title) || ph.tasks.any((t) => hit(t.title))) {
        results.add(
          SearchResult(
            kind: SearchKind.project,
            title: ph.phase.title,
            subtitle: '${p.course.title} • ${fmt.dayMonth(ph.phase.deadline)}',
            courseId: p.course.id,
          ),
        );
      }
    }
  }
  for (final e in snapshot.exams) {
    final title = e.exam.title ?? l.examTitle(l.examType(e.type), e.course.title);
    if (hit(title) || hit(e.exam.topics) || hit(e.course.title)) {
      results.add(
        SearchResult(
          kind: SearchKind.exam,
          title: title,
          subtitle: '${fmt.shortDate(e.exam.examDate)} • ${e.exam.classroom}',
          courseId: e.course.id,
        ),
      );
    }
  }
  for (final ev in snapshot.events) {
    if (hit(ev.title) || hit(ev.description) || hit(ev.location) || hit(ev.organizer)) {
      results.add(
        SearchResult(
          kind: SearchKind.event,
          title: ev.title,
          subtitle: '${fmt.shortDate(ev.eventDate)} • ${ev.location}',
          event: ev,
        ),
      );
    }
  }
  return results;
}

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _query = TextEditingController();
  SearchKind? _kind;

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  void _open(SearchResult r) {
    if (r.event != null) {
      showEventDetails(context, r.event!);
      return;
    }
    final tab = switch (r.kind) {
      SearchKind.assignment => CourseTab.assignments,
      SearchKind.project => CourseTab.projects,
      SearchKind.exam => CourseTab.exams,
      _ => CourseTab.overview,
    };
    context.push(Routes.course(r.courseId!, tab: tab));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final snapshot = ref.watch(snapshotProvider).value;
    final c = context.colors;
    final t = c.tokens;
    final all = snapshot == null ? const <SearchResult>[] : searchAll(snapshot, _query.text, l, fmt);
    final visible = _kind == null ? all : all.where((r) => r.kind == _kind).toList();
    final labels = {
      SearchKind.assignment: l.tabAssignments,
      SearchKind.course: l.navCourses,
      SearchKind.project: l.tabProjects,
      SearchKind.exam: l.tabExams,
      SearchKind.event: l.kindEvent,
    };

    return Scaffold(
      appBar: TopBar(title: l.searchTitle, subtitle: l.searchSubtitle, showBack: true),
      body: ContentWidth(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md12, AppSpacing.md, 0),
              child: TextField(
                controller: _query,
                textDirection: directionOfText(_query.text),
                autofocus: true,
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.search,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14),
                decoration: InputDecoration(
                  hintText: l.searchHint,
                  prefixIcon: Icon(Icons.search_rounded, color: t.primary),
                  suffixIcon: _query.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: l.clearSearch,
                          icon: Icon(Icons.close_rounded, color: t.onSurfaceVariant),
                          onPressed: () => setState(_query.clear),
                        ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(color: t.primary, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(color: t.primary, width: 1.5),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: ChipBar(
                children: [
                  AppChip(
                    label: l.searchFilterCount(l.filterAll, all.length),
                    selected: _kind == null,
                    filled: true,
                    onTap: () => setState(() => _kind = null),
                  ),
                  for (final kind in SearchKind.values)
                    AppChip(
                      label: l.searchFilterCount(labels[kind]!, all.where((r) => r.kind == kind).length),
                      selected: _kind == kind,
                      filled: true,
                      onTap: () => setState(() => _kind = kind),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md12),
            Expanded(
              child: _query.text.trim().isEmpty
                  ? SingleChildScrollView(
                      child: EmptyState(
                        icon: Icons.manage_search_rounded,
                        title: l.searchStartTitle,
                        body: l.searchStartBody,
                      ),
                    )
                  : visible.isEmpty
                  ? SingleChildScrollView(
                      child: EmptyState(
                        icon: Icons.search_off_rounded,
                        color: AppHues.assignment,
                        title: l.noResultsTitle,
                        body: l.noResultsBody,
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.xl),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md12),
                      itemBuilder: (context, i) => _ResultCard(
                        result: visible[i],
                        label: labels[visible[i].kind]!,
                        onTap: () => _open(visible[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result, required this.label, required this.onTap});

  final SearchResult result;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final text = Theme.of(context).textTheme;
    final kind = switch (result.kind) {
      SearchKind.assignment => AgendaKind.assignment,
      SearchKind.course => AgendaKind.classSession,
      SearchKind.project => AgendaKind.projectPhase,
      SearchKind.exam => AgendaKind.exam,
      SearchKind.event => AgendaKind.event,
    };
    final color = c.kindColor(kind);
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(result.title, style: text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(result.subtitle, style: text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          AppTag(
            label: label,
            icon: kindIcon(kind),
            foreground: color,
            background: c.tokens.surfaceContainerHigh,
            minWidth: 0,
            height: 22,
          ),
        ],
      ),
    );
  }
}
