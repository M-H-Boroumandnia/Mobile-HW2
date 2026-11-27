import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../data/database/app_database.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/form_fields.dart';
import '../../shared/widgets/pickers.dart';

double? parseGpa(String input) {
  const persian = '۰۱۲۳۴۵۶۷۸۹';
  final normalized = input.trim().split('').map((ch) {
    final i = persian.indexOf(ch);
    if (i >= 0) return '$i';
    return ch == '٫' || ch == '/' ? '.' : ch;
  }).join();
  return double.tryParse(normalized);
}

Future<bool> showSemesterForm(
  BuildContext context,
  WidgetRef ref, {
  bool archiveActive = false,
  Semester? semester,
}) async {
  final result = await showAppSheet<bool>(
    context,
    (_) => _SemesterForm(archiveActive: archiveActive, semester: semester),
  );
  return result ?? false;
}

class _SemesterForm extends ConsumerStatefulWidget {
  const _SemesterForm({required this.archiveActive, this.semester});

  final bool archiveActive;
  final Semester? semester;

  @override
  ConsumerState<_SemesterForm> createState() => _SemesterFormState();
}

class _SemesterFormState extends ConsumerState<_SemesterForm> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.semester?.title);
  final _gpa = TextEditingController();
  late DateTime _start = widget.semester?.startDate ?? dateOnly(DateTime.now());
  late DateTime _end = widget.semester?.endDate ?? dateOnly(DateTime.now()).add(const Duration(days: 120));
  String? _dateError;

  @override
  void dispose() {
    _title.dispose();
    _gpa.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    final validForm = _formKey.currentState!.validate();
    setState(() => _dateError = _end.isAfter(_start) ? null : l.endAfterStart);
    if (!validForm || _dateError != null) return;
    final repo = ref.read(repositoryProvider);
    final edited = widget.semester;
    if (edited != null) {
      await repo.updateSemester(edited.copyWith(title: _title.text.trim(), startDate: _start, endDate: _end));
    } else {
      final active = ref.read(snapshotProvider).value?.activeSemester;
      final gpa = _gpa.text.trim().isEmpty ? null : parseGpa(_gpa.text);
      if (active != null) {
        await repo.archiveAndStartNew(
          activeId: active.id,
          gpa: gpa,
          title: _title.text.trim(),
          start: _start,
          end: _end,
        );
      } else {
        await repo.createSemester(title: _title.text.trim(), start: _start, end: _end);
      }
    }
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final hasActive = ref.watch(snapshotProvider).value?.activeSemester != null;
    final archiving = widget.semester == null && hasActive;
    final c = context.colors;
    return SheetScaffold(
      title: widget.semester == null ? l.semesterFormTitle : l.semesterEditTitle,
      primaryLabel: archiving ? l.archiveAndStart : l.save,
      primaryColor: archiving ? (c.isDark ? c.tokens.error : AppHues.destructive) : null,
      onPrimary: _save,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (archiving) ...[
              Container(
                padding: const EdgeInsets.all(AppSpacing.md12),
                decoration: BoxDecoration(
                  color: c.extended.background,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: c.extended.border),
                ),
                child: Text(
                  l.replaceActiveWarning,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: c.extended.foreground),
                ),
              ),
              const FormGap(),
              AppTextField(
                label: '${l.fieldTermGpa} ${l.optionalSuffix}',
                controller: _gpa,
                hint: fmt.digits('18.45'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  final gpa = parseGpa(v);
                  return gpa == null || gpa < 0 || gpa > 20 ? l.invalidGpa : null;
                },
              ),
              const FormGap(),
            ],
            AppTextField(
              label: l.fieldSemesterTitle,
              controller: _title,
              hint: l.fieldSemesterTitleHint,
              required: true,
            ),
            const FormGap(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: PickerField(
                    label: l.fieldStartDate,
                    value: fmt.numericDate(_start),
                    icon: Icons.calendar_today_outlined,
                    onTap: () async {
                      final d = await pickDate(context, _start);
                      if (d != null) setState(() => _start = d);
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.md12),
                Expanded(
                  child: PickerField(
                    label: l.fieldEndDate,
                    value: fmt.numericDate(_end),
                    icon: Icons.event_outlined,
                    errorText: _dateError,
                    onTap: () async {
                      final d = await pickDate(context, _end);
                      if (d != null) setState(() => _end = d);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
