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

Future<bool> showAssignmentForm(BuildContext context, WidgetRef ref, {AssignmentView? existing, int? courseId}) async {
  final snapshot = ref.read(snapshotProvider).value;
  if (snapshot == null) return false;
  if (snapshot.courses.isEmpty) {
    showAppSnack(context, AppLocalizations.of(context).needCourseFirst, success: false);
    await showCourseForm(context, ref);
    return false;
  }
  final result = await showAppSheet<bool>(context, (_) => _AssignmentForm(existing: existing, courseId: courseId));
  return result ?? false;
}

class _ChecklistRow {
  _ChecklistRow({this.id, String title = '', this.isDone = false}) : controller = TextEditingController(text: title);

  final int? id;
  final bool isDone;
  final TextEditingController controller;
}

class _AssignmentForm extends ConsumerStatefulWidget {
  const _AssignmentForm({this.existing, this.courseId});

  final AssignmentView? existing;
  final int? courseId;

  @override
  ConsumerState<_AssignmentForm> createState() => _AssignmentFormState();
}

class _AssignmentFormState extends ConsumerState<_AssignmentForm> {
  final _formKey = GlobalKey<FormState>();
  late final Assignment? _a = widget.existing?.assignment;
  late int? _courseId = _a?.courseId ?? widget.courseId;
  late final _title = TextEditingController(text: _a?.title);
  late final _description = TextEditingController(text: _a?.description);
  late DateTime _deadline =
      _a?.originalDeadline ?? dateOnly(DateTime.now()).add(const Duration(days: 7, hours: 23, minutes: 59));
  late final List<_ChecklistRow> _items = [
    for (final c in widget.existing?.checklist ?? const <ChecklistItem>[])
      _ChecklistRow(id: c.id, title: c.title, isDone: c.isDone),
  ];

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    for (final i in _items) {
      i.controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final description = _description.text.trim();
    await ref.read(repositoryProvider).saveAssignment(
      AssignmentsCompanion(
        id: _a == null ? const Value.absent() : Value(_a.id),
        courseId: Value(_courseId!),
        title: Value(_title.text.trim()),
        description: Value(description.isEmpty ? null : description),
        originalDeadline: Value(_deadline),
        extendedDeadline: Value(_a?.extendedDeadline),
        extensionReason: Value(_a?.extensionReason),
        isCompleted: Value(_a?.isCompleted ?? false),
        createdAt: _a == null ? const Value.absent() : Value(_a.createdAt),
      ),
      [
        for (final i in _items)
          if (i.controller.text.trim().isNotEmpty)
            ChecklistDraft(id: i.id, title: i.controller.text.trim(), isDone: i.isDone),
      ],
    );
    if (mounted) Navigator.of(context).pop(true);
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l.deleteAssignmentTitle,
      message: l.deleteAssignmentBody,
      confirmLabel: l.delete,
    );
    if (!ok) return;
    await ref.read(repositoryProvider).deleteAssignment(_a!.id);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final t = context.tokens;
    final snapshot = ref.watch(snapshotProvider).value;
    final courses = snapshot?.courses ?? const [];
    final editing = _a != null;
    return SheetScaffold(
      title: editing ? l.assignmentFormEdit : l.assignmentFormNew,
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
            PickerField(
              label: l.fieldDeadline,
              value: '${fmt.fullDate(_deadline)} • ${fmt.time(_deadline)}',
              icon: Icons.event_outlined,
              onTap: () async {
                final picked = await pickDateTime(context, _deadline);
                if (picked != null) setState(() => _deadline = picked);
              },
            ),
            const FormGap(),
            FieldLabel(l.checklistItems),
            for (final (index, item) in _items.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Row(
                  children: [
                    Icon(
                      item.isDone ? Icons.check_circle_outline_rounded : Icons.radio_button_unchecked_rounded,
                      color: item.isDone ? context.colors.completed.foreground : t.disabled,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: AutoDirectionBuilder(
                        controller: item.controller,
                        builder: (context, direction) => TextFormField(
                          controller: item.controller,
                          textDirection: direction,
                          maxLines: null,
                          keyboardType: TextInputType.text,
                          style: Theme.of(context).textTheme.bodyMedium,
                          decoration: InputDecoration(hintText: l.checklistItemHint),
                          textInputAction: TextInputAction.next,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l.delete,
                      onPressed: () => setState(() => _items.removeAt(index).controller.dispose()),
                      icon: Icon(Icons.remove_circle_outline_rounded, color: t.error),
                    ),
                  ],
                ),
              ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => setState(() => _items.add(_ChecklistRow())),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(l.addChecklistItem),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
