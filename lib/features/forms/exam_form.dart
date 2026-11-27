import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../data/database/app_database.dart';
import '../../domain/enums.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/labels.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/form_fields.dart';
import '../../shared/widgets/pickers.dart';
import 'course_form.dart';

Future<bool> showExamForm(BuildContext context, WidgetRef ref, {ExamView? existing, int? courseId}) async {
  final snapshot = ref.read(snapshotProvider).value;
  if (snapshot == null) return false;
  if (snapshot.courses.isEmpty) {
    showAppSnack(context, AppLocalizations.of(context).needCourseFirst, success: false);
    await showCourseForm(context, ref);
    return false;
  }
  final result = await showAppSheet<bool>(context, (_) => _ExamForm(existing: existing, courseId: courseId));
  return result ?? false;
}

class _ExamForm extends ConsumerStatefulWidget {
  const _ExamForm({this.existing, this.courseId});

  final ExamView? existing;
  final int? courseId;

  @override
  ConsumerState<_ExamForm> createState() => _ExamFormState();
}

class _ExamFormState extends ConsumerState<_ExamForm> {
  final _formKey = GlobalKey<FormState>();
  late final Exam? _e = widget.existing?.exam;
  late int? _courseId = _e?.courseId ?? widget.courseId;
  late ExamType _type = widget.existing?.type ?? ExamType.midterm;
  late DateTime _date = _e?.examDate ?? dateOnly(DateTime.now()).add(const Duration(days: 7, hours: 10));
  late final _title = TextEditingController(text: _e?.title);
  late final _room = TextEditingController(text: _e?.classroom);
  late final _seat = TextEditingController(text: _e?.seatNumber);
  late final _topics = TextEditingController(text: _e?.topics);

  @override
  void dispose() {
    for (final c in [_title, _room, _seat, _topics]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _orNull(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    await ref
        .read(repositoryProvider)
        .saveExam(
          ExamsCompanion(
            id: _e == null ? const Value.absent() : Value(_e.id),
            courseId: Value(_courseId!),
            title: Value(_orNull(_title)),
            examType: Value(_type.key),
            examDate: Value(_date),
            classroom: Value(_room.text.trim()),
            seatNumber: Value(_orNull(_seat)),
            topics: Value(_orNull(_topics)),
            prepPercent: Value(_e?.prepPercent ?? 0),
          ),
        );
    if (mounted) Navigator.of(context).pop(true);
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l.deleteExamTitle,
      message: l.deleteExamBody,
      confirmLabel: l.delete,
    );
    if (!ok) return;
    await ref.read(repositoryProvider).deleteExam(_e!.id);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final snapshot = ref.watch(snapshotProvider).value;
    final courses = snapshot?.courses ?? const [];
    final editing = _e != null;
    return SheetScaffold(
      title: editing ? l.examFormEdit : l.examFormNew,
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
            FieldLabel(l.fieldExamType),
            SegmentedTabs<ExamType>(
              values: ExamType.values,
              selected: _type,
              labelOf: l.examType,
              onChanged: (v) => setState(() => _type = v),
            ),
            const FormGap(),
            AppTextField(label: '${l.fieldTitle} ${l.optionalSuffix}', controller: _title),
            const FormGap(),
            PickerField(
              label: '${l.fieldDate} / ${l.fieldTime}',
              value: '${fmt.fullDate(_date)} • ${fmt.time(_date)}',
              icon: Icons.event_outlined,
              onTap: () async {
                final picked = await pickDateTime(context, _date);
                if (picked != null) setState(() => _date = picked);
              },
            ),
            const FormGap(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: AppTextField(label: l.fieldExamRoom, controller: _room, required: true),
                ),
                const SizedBox(width: AppSpacing.md12),
                Expanded(
                  child: AppTextField(label: l.fieldSeat, controller: _seat),
                ),
              ],
            ),
            const FormGap(),
            AppTextField(label: l.fieldTopics, controller: _topics, hint: l.fieldTopicsHint, maxLines: 3),
          ],
        ),
      ),
    );
  }
}
