import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../domain/models.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/form_fields.dart';
import '../../shared/widgets/pickers.dart';

Future<DateTime?> showExtendDeadlineSheet(BuildContext context, AssignmentView view) {
  return showAppSheet<DateTime>(context, (_) => _ExtendSheet(view: view));
}

class _ExtendSheet extends ConsumerStatefulWidget {
  const _ExtendSheet({required this.view});

  final AssignmentView view;

  @override
  ConsumerState<_ExtendSheet> createState() => _ExtendSheetState();
}

class _ExtendSheetState extends ConsumerState<_ExtendSheet> {
  late DateTime _newDeadline = _suggested();
  final _reason = TextEditingController();
  String? _error;

  DateTime _suggested() {
    final base = widget.view.deadline.isAfter(DateTime.now()) ? widget.view.deadline : DateTime.now();
    final d = base.add(const Duration(days: 3));
    return DateTime(d.year, d.month, d.day, 23, 59);
  }

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final l = AppLocalizations.of(context);
    if (!_newDeadline.isAfter(widget.view.deadline)) {
      setState(() => _error = l.extendMustBeLater);
      return;
    }
    final reason = _reason.text.trim();
    await ref.read(repositoryProvider).extendDeadline(widget.view, _newDeadline, reason.isEmpty ? null : reason);
    if (mounted) Navigator.of(context).pop(_newDeadline);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final c = context.colors;
    final text = Theme.of(context).textTheme;
    final amber = c.extended;
    return SheetScaffold(
      title: l.extendSheetTitle,
      subtitle: widget.view.assignment.title,
      primaryLabel: l.extendConfirm,
      primaryColor: amber.foreground,
      onPrimary: _confirm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md12),
            decoration: BoxDecoration(
              color: amber.background,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: amber.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(l.originalDeadline(fmt.dayMonthTime(widget.view.deadline)), style: text.bodySmall),
                ),
                Container(width: 1, height: 36, color: amber.border),
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    onTap: () async {
                      final picked = await pickDateTime(context, _newDeadline);
                      if (picked == null) return;
                      setState(() {
                        _newDeadline = picked;
                        _error = null;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(start: AppSpacing.md12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              l.newDeadline(fmt.dayMonthTime(_newDeadline)),
                              style: text.labelMedium?.copyWith(color: amber.foreground),
                            ),
                          ),
                          Icon(Icons.edit_calendar_outlined, size: 18, color: amber.foreground),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 6),
            Text(_error!, style: text.bodySmall?.copyWith(color: c.tokens.error)),
          ],
          const FormGap(),
          AppTextField(label: l.extendReasonLabel, controller: _reason, hint: l.extendReasonHint, maxLines: 3),
        ],
      ),
    );
  }
}
