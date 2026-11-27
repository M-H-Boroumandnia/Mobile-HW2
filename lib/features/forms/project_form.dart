import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../data/database/app_database.dart';
import '../../data/repositories/academic_repository.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/form_fields.dart';
import '../../shared/widgets/pickers.dart';
import 'course_form.dart';

Future<bool> showProjectForm(BuildContext context, WidgetRef ref, {ProjectView? existing, int? courseId}) async {
  final snapshot = ref.read(snapshotProvider).value;
  if (snapshot == null) return false;
  if (snapshot.courses.isEmpty) {
    showAppSnack(context, AppLocalizations.of(context).needCourseFirst, success: false);
    await showCourseForm(context, ref);
    return false;
  }
  final result = await showAppSheet<bool>(context, (_) => _ProjectForm(existing: existing, courseId: courseId));
  return result ?? false;
}

class _PhaseRow {
  _PhaseRow({this.id, String title = '', required this.deadline, this.isCompleted = false})
    : controller = TextEditingController(text: title);

  final int? id;
  final TextEditingController controller;
  DateTime deadline;
  final bool isCompleted;
}

class _ProjectForm extends ConsumerStatefulWidget {
  const _ProjectForm({this.existing, this.courseId});

  final ProjectView? existing;
  final int? courseId;

  @override
  ConsumerState<_ProjectForm> createState() => _ProjectFormState();
}

class _ProjectFormState extends ConsumerState<_ProjectForm> {
  final _formKey = GlobalKey<FormState>();
  late final Project? _p = widget.existing?.project;
  late int? _courseId = _p?.courseId ?? widget.courseId;
  late final _title = TextEditingController(text: _p?.title);
  late final _description = TextEditingController(text: _p?.description);
  late final List<_PhaseRow> _phases = widget.existing == null
      ? [_PhaseRow(deadline: _defaultDeadline(14))]
      : [
          for (final ph in widget.existing!.phases)
            _PhaseRow(
              id: ph.phase.id,
              title: ph.phase.title,
              deadline: ph.phase.deadline,
              isCompleted: ph.phase.isCompleted,
            ),
        ];
  String? _phaseError;

  static DateTime _defaultDeadline(int days) =>
      dateOnly(DateTime.now()).add(Duration(days: days, hours: 23, minutes: 59));

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    for (final p in _phases) {
      p.controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    final valid = _formKey.currentState!.validate();
    final phases = [
      for (final p in _phases)
        if (p.controller.text.trim().isNotEmpty)
          PhaseDraft(id: p.id, title: p.controller.text.trim(), deadline: p.deadline, isCompleted: p.isCompleted),
    ];
    setState(() => _phaseError = phases.isEmpty ? l.needOnePhase : null);
    if (!valid || phases.isEmpty) return;
    final description = _description.text.trim();
    await ref
        .read(repositoryProvider)
        .saveProject(
          ProjectsCompanion(
            id: _p == null ? const Value.absent() : Value(_p.id),
            courseId: Value(_courseId!),
            title: Value(_title.text.trim()),
            description: Value(description.isEmpty ? null : description),
            createdAt: _p == null ? const Value.absent() : Value(_p.createdAt),
          ),
          phases,
        );
    if (mounted) Navigator.of(context).pop(true);
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l.deleteProjectTitle,
      message: l.deleteProjectBody,
      confirmLabel: l.delete,
    );
    if (!ok) return;
    await ref.read(repositoryProvider).deleteProject(_p!.id);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    final snapshot = ref.watch(snapshotProvider).value;
    final courses = snapshot?.courses ?? const [];
    final editing = _p != null;
    return SheetScaffold(
      title: editing ? l.projectFormEdit : l.projectFormNew,
      primaryLabel: l.save,
      onPrimary: _save,
      secondaryLabel: editing ? l.delete : null,
      onSecondary: editing ? _delete : null,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.courseId == null) ...[
              DropdownField<int>(
                label: l.fieldCourse,
                value: _courseId,
                items: [for (final cv in courses) cv.course.id],
                labelOf: (id) => snapshot!.course(id)!.course.title,
                leadingOf: (id) => CircleAvatar(radius: 6, backgroundColor: snapshot!.course(id)!.course.color),
                onChanged: (id) => setState(() => _courseId = id),
              ),
              const FormGap(),
            ],
            AppTextField(label: l.fieldTitle, controller: _title, required: true),
            const FormGap(),
            AppTextField(label: l.fieldDescription, controller: _description, maxLines: 3),
            const FormGap(),
            FieldLabel(l.phases),
            for (final (index, phase) in _phases.indexed)
              Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                padding: const EdgeInsets.fromLTRB(AppSpacing.md12, AppSpacing.sm, AppSpacing.xs, AppSpacing.sm),
                decoration: BoxDecoration(
                  color: t.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: t.outlineVariant),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 13,
                      backgroundColor: t.primaryContainer,
                      child: Text(fmt.number(index + 1), style: text.labelMedium?.copyWith(color: t.primary)),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AutoDirectionBuilder(
                            controller: phase.controller,
                            builder: (context, direction) => TextFormField(
                              controller: phase.controller,
                              textDirection: direction,
                              maxLines: null,
                              keyboardType: TextInputType.text,
                              style: text.bodyMedium,
                              decoration: InputDecoration(
                                hintText: l.phaseTitleHint(index + 1),
                                filled: false,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () async {
                              final picked = await pickDateTime(context, phase.deadline);
                              if (picked != null) setState(() => phase.deadline = picked);
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children: [
                                  Icon(Icons.event_outlined, size: 16, color: t.primary),
                                  const SizedBox(width: 4),
                                  Text(
                                    l.phaseDeadline(fmt.dayMonthTime(phase.deadline)),
                                    style: text.bodySmall?.copyWith(color: t.primary),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_phases.length > 1)
                      IconButton(
                        tooltip: l.delete,
                        onPressed: () => setState(() => _phases.removeAt(index).controller.dispose()),
                        icon: Icon(Icons.remove_circle_outline_rounded, color: t.error),
                      ),
                  ],
                ),
              ),
            if (_phaseError != null) Text(_phaseError!, style: text.bodySmall?.copyWith(color: t.error)),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => setState(() {
                  final last = _phases.isEmpty ? _defaultDeadline(7) : _phases.last.deadline;
                  _phases.add(_PhaseRow(deadline: last.add(const Duration(days: 14))));
                }),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(l.addPhase),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
