import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../data/database/app_database.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/form_fields.dart';
import '../../shared/widgets/pickers.dart';
import 'course_form.dart';

Future<bool> showSessionForm(
  BuildContext context,
  WidgetRef ref, {
  TimetableSession? session,
  int? courseId,
  int? dayOfWeek,
}) async {
  final snapshot = ref.read(snapshotProvider).value;
  if (snapshot == null) return false;
  if (snapshot.courses.isEmpty) {
    showAppSnack(context, AppLocalizations.of(context).needCourseFirst, success: false);
    await showCourseForm(context, ref);
    return false;
  }
  final result = await showAppSheet<bool>(
    context,
    (_) => _SessionForm(session: session, courseId: courseId, dayOfWeek: dayOfWeek),
  );
  return result ?? false;
}

class _SessionForm extends ConsumerStatefulWidget {
  const _SessionForm({this.session, this.courseId, this.dayOfWeek});

  final TimetableSession? session;
  final int? courseId;
  final int? dayOfWeek;

  @override
  ConsumerState<_SessionForm> createState() => _SessionFormState();
}

class _SessionFormState extends ConsumerState<_SessionForm> {
  final _formKey = GlobalKey<FormState>();
  late int? _courseId = widget.session?.courseId ?? widget.courseId;
  late int _day = widget.session?.dayOfWeek ?? widget.dayOfWeek ?? Weekdays.fromDateTime(DateTime.now());
  late int _start = widget.session == null ? 8 * 60 : minutesOf(widget.session!.startTime);
  late int _end = widget.session == null ? 10 * 60 : minutesOf(widget.session!.endTime);
  late final _room = TextEditingController(text: widget.session?.classroom);
  String? _timeError;

  @override
  void initState() {
    super.initState();
    if (widget.session == null && _courseId != null) _fillRoom(_courseId!);
  }

  @override
  void dispose() {
    _room.dispose();
    super.dispose();
  }

  void _fillRoom(int courseId) {
    final room = ref.read(snapshotProvider).value?.course(courseId)?.course.defaultRoom;
    if (room != null && _room.text.trim().isEmpty) _room.text = room;
  }

  String? _conflict() {
    final snapshot = ref.read(snapshotProvider).value;
    if (snapshot == null) return null;
    for (final s in snapshot.sessionsOn(_day)) {
      if (s.session.id == widget.session?.id) continue;
      if (_start < s.endMinutes && s.startMinutes < _end) return s.course.title;
    }
    return null;
  }

  Future<void> _pick(bool start) async {
    final current = start ? _start : _end;
    final picked = await pickTime(context, TimeOfDay(hour: current ~/ 60, minute: current % 60));
    if (picked == null) return;
    setState(() {
      final minutes = picked.hour * 60 + picked.minute;
      if (start) {
        final duration = _end - _start;
        _start = minutes;
        if (_end <= _start) _end = (_start + (duration > 0 ? duration : 90)).clamp(0, 24 * 60 - 1);
      } else {
        _end = minutes;
      }
      _timeError = null;
    });
  }

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    final valid = _formKey.currentState!.validate();
    setState(() => _timeError = _end > _start ? null : l.endBeforeStart);
    if (!valid || _timeError != null) return;
    await ref
        .read(repositoryProvider)
        .saveSession(
          TimetableSessionsCompanion(
            id: widget.session == null ? const Value.absent() : Value(widget.session!.id),
            courseId: Value(_courseId!),
            dayOfWeek: Value(_day),
            startTime: Value(formatHhmm(_start)),
            endTime: Value(formatHhmm(_end)),
            classroom: Value(_room.text.trim()),
          ),
        );
    if (mounted) Navigator.of(context).pop(true);
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l.deleteSessionTitle,
      message: l.deleteSessionBody,
      confirmLabel: l.delete,
    );
    if (!ok) return;
    await ref.read(repositoryProvider).deleteSession(widget.session!.id);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final c = context.colors;
    final snapshot = ref.watch(snapshotProvider).value;
    final courses = snapshot?.courses ?? const [];
    final weekStart = ref.watch(settingsProvider.select((s) => s.weekStart));
    final editing = widget.session != null;
    final conflict = _conflict();
    return SheetScaffold(
      title: editing ? l.sessionFormEdit : l.sessionFormNew,
      primaryLabel: l.save,
      onPrimary: _save,
      secondaryLabel: editing ? l.delete : null,
      onSecondary: editing ? _delete : null,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownField<int>(
              label: l.fieldCourse,
              value: _courseId,
              items: [for (final cv in courses) cv.course.id],
              labelOf: (id) => snapshot!.course(id)!.course.title,
              leadingOf: (id) => CircleAvatar(radius: 6, backgroundColor: snapshot!.course(id)!.course.color),
              onChanged: (id) => setState(() {
                _courseId = id;
                if (id != null) _fillRoom(id);
              }),
            ),
            const FormGap(),
            DropdownField<int>(
              label: l.fieldDay,
              value: _day,
              items: Weekdays.ordered(weekStart),
              labelOf: fmt.weekday,
              onChanged: (d) => setState(() => _day = d ?? _day),
            ),
            const FormGap(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: PickerField(
                    label: l.fieldStart,
                    value: fmt.clock(formatHhmm(_start)),
                    icon: Icons.schedule_rounded,
                    onTap: () => _pick(true),
                  ),
                ),
                const SizedBox(width: AppSpacing.md12),
                Expanded(
                  child: PickerField(
                    label: l.fieldEnd,
                    value: fmt.clock(formatHhmm(_end)),
                    icon: Icons.schedule_rounded,
                    errorText: _timeError,
                    onTap: () => _pick(false),
                  ),
                ),
              ],
            ),
            const FormGap(),
            AppTextField(label: l.fieldClassroom, controller: _room, required: true),
            if (conflict != null) ...[
              const FormGap(),
              Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: c.extended.foreground, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      l.sessionConflict(conflict),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: c.extended.foreground),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
