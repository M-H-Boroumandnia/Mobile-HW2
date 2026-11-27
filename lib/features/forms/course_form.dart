import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../data/database/app_database.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/form_fields.dart';
import 'semester_form.dart';

Future<bool> showCourseForm(BuildContext context, WidgetRef ref, {Course? course}) async {
  var semester = ref.read(snapshotProvider).value?.activeSemester;
  if (course == null && semester == null) {
    final created = await showSemesterForm(context, ref);
    if (!created || !context.mounted) return false;
    semester = (await ref.read(repositoryProvider).loadSnapshot()).activeSemester;
    if (semester == null || !context.mounted) return false;
  }
  final semesterId = course?.semesterId ?? semester!.id;
  final result = await showAppSheet<bool>(context, (_) => _CourseForm(course: course, semesterId: semesterId));
  return result ?? false;
}

class _CourseForm extends ConsumerStatefulWidget {
  const _CourseForm({this.course, required this.semesterId});

  final Course? course;
  final int semesterId;

  @override
  ConsumerState<_CourseForm> createState() => _CourseFormState();
}

class _CourseFormState extends ConsumerState<_CourseForm> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.course?.title);
  late final _code = TextEditingController(text: widget.course?.code);
  late final _instructor = TextEditingController(text: widget.course?.instructor);
  late final _room = TextEditingController(text: widget.course?.defaultRoom);
  late int _credits = widget.course?.credits ?? 3;
  late Color _color;

  @override
  void initState() {
    super.initState();
    final used = ref.read(snapshotProvider).value?.courses.map((c) => c.course.colorHex).toSet() ?? {};
    _color =
        widget.course?.color ??
        CoursePalette.swatches.firstWhere(
          (c) => !used.contains(colorToHex(c)),
          orElse: () => CoursePalette.swatches.first,
        );
  }

  @override
  void dispose() {
    for (final c in [_title, _code, _instructor, _room]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final room = _room.text.trim();
    await ref
        .read(repositoryProvider)
        .saveCourse(
          CoursesCompanion(
            id: widget.course == null ? const Value.absent() : Value(widget.course!.id),
            semesterId: Value(widget.semesterId),
            title: Value(_title.text.trim()),
            code: Value(_code.text.trim()),
            instructor: Value(_instructor.text.trim()),
            credits: Value(_credits),
            colorHex: Value(colorToHex(_color)),
            defaultRoom: Value(room.isEmpty ? null : room),
            createdAt: widget.course == null ? const Value.absent() : Value(widget.course!.createdAt),
          ),
        );
    if (mounted) Navigator.of(context).pop(true);
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l.deleteCourseTitle,
      message: l.deleteCourseBody,
      confirmLabel: l.delete,
    );
    if (!ok) return;
    await ref.read(repositoryProvider).deleteCourse(widget.course!.id);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final editing = widget.course != null;
    return SheetScaffold(
      title: editing ? l.courseFormEdit : l.courseFormNew,
      primaryLabel: l.save,
      onPrimary: _save,
      secondaryLabel: editing ? l.delete : null,
      onSecondary: editing ? _delete : null,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(label: l.fieldCourseTitle, controller: _title, hint: l.fieldCourseTitleHint, required: true),
            const FormGap(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AppTextField(label: l.fieldCode, controller: _code, hint: 'CE204', required: true),
                ),
                const SizedBox(width: AppSpacing.md12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FieldLabel(l.fieldCredits),
                      NumberStepper(
                        value: _credits,
                        min: 1,
                        max: 6,
                        display: fmt.number(_credits),
                        onChanged: (v) => setState(() => _credits = v),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const FormGap(),
            AppTextField(label: l.fieldInstructor, controller: _instructor, required: true),
            const FormGap(),
            AppTextField(label: l.fieldRoom, controller: _room),
            const FormGap(),
            FieldLabel(l.fieldColor),
            ColorSwatchPicker(
              colors: CoursePalette.swatches,
              selected: _color,
              onSelected: (c) => setState(() => _color = c),
            ),
          ],
        ),
      ),
    );
  }
}
