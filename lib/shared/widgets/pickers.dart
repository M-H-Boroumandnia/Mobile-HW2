import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../l10n/app_localizations.dart';
import 'month_grid.dart';

Future<DateTime?> pickDate(BuildContext context, DateTime initial) {
  return showDialog<DateTime>(
    context: context,
    builder: (_) => _DatePickerDialog(initial: dateOnly(initial)),
  );
}

Future<TimeOfDay?> pickTime(BuildContext context, TimeOfDay initial) {
  return showDialog<TimeOfDay>(
    context: context,
    builder: (_) => _TimePickerDialog(initial: initial),
  );
}

class _TimePickerDialog extends ConsumerStatefulWidget {
  const _TimePickerDialog({required this.initial});

  final TimeOfDay initial;

  @override
  ConsumerState<_TimePickerDialog> createState() => _TimePickerDialogState();
}

class _TimePickerDialogState extends ConsumerState<_TimePickerDialog> {
  late int _hour = widget.initial.hour;
  late int _minute = widget.initial.minute;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    String two(int v) => fmt.digits(v.toString().padLeft(2, '0'));

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _PickedHeader(
                label: l.pickTime,
                value: '${two(_hour)}:${two(_minute)}',
                style: text.displaySmall?.copyWith(fontSize: 34),
                forceLtr: true,
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: t.primaryContainer,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                    ),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        children: [
                          Expanded(
                            child: _Wheel(
                              count: 24,
                              initial: _hour,
                              label: two,
                              onChanged: (v) => setState(() => _hour = v),
                            ),
                          ),
                          Text(':', style: text.headlineSmall),
                          Expanded(
                            child: _Wheel(
                              count: 60,
                              initial: _minute,
                              label: two,
                              onChanged: (v) => setState(() => _minute = v),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(46),
                        textStyle: text.labelLarge,
                      ),
                      child: Text(l.cancel),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(TimeOfDay(hour: _hour, minute: _minute)),
                      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(46)),
                      child: Text(l.confirmAction),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Wheel extends StatefulWidget {
  const _Wheel({required this.count, required this.initial, required this.label, required this.onChanged});

  final int count;
  final int initial;
  final String Function(int) label;
  final ValueChanged<int> onChanged;

  @override
  State<_Wheel> createState() => _WheelState();
}

class _WheelState extends State<_Wheel> {
  late final FixedExtentScrollController _controller = FixedExtentScrollController(
    initialItem: widget.count * 50 + widget.initial,
  );
  late int _selected = widget.initial;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    return ListWheelScrollView.useDelegate(
      controller: _controller,
      itemExtent: 48,
      diameterRatio: 1.6,
      perspective: 0.003,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: (index) {
        setState(() => _selected = index % widget.count);
        widget.onChanged(_selected);
      },
      childDelegate: ListWheelChildBuilderDelegate(
        builder: (context, index) {
          final value = index % widget.count;
          final selected = value == _selected;
          return Center(
            child: Text(
              widget.label(value),
              style: text.headlineSmall?.copyWith(
                color: selected ? t.primary : t.onSurfaceVariant,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          );
        },
        childCount: widget.count * 100,
      ),
    );
  }
}

Future<DateTime?> pickDateTime(BuildContext context, DateTime initial) async {
  final date = await pickDate(context, initial);
  if (date == null || !context.mounted) return null;
  final time = await pickTime(context, TimeOfDay.fromDateTime(initial));
  if (time == null) return null;
  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}

class _DatePickerDialog extends ConsumerStatefulWidget {
  const _DatePickerDialog({required this.initial});

  final DateTime initial;

  @override
  ConsumerState<_DatePickerDialog> createState() => _DatePickerDialogState();
}

class _DatePickerDialogState extends ConsumerState<_DatePickerDialog> {
  late DateTime _selected = widget.initial;
  late DateTime _month;

  @override
  void initState() {
    super.initState();
    _month = ref.read(formatterProvider).calendar.monthStart(widget.initial);
  }

  @override
  Widget build(BuildContext context) {
    final fmt = ref.watch(formatterProvider);
    final weekStart = ref.watch(settingsProvider.select((s) => s.weekStart));
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final days = MonthGrid.monthDays(_month, fmt.calendar, weekStart);
    final monthEnd = fmt.calendar.addMonths(_month, 1);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _PickedHeader(label: l.pickDate, value: fmt.fullDate(_selected), style: text.headlineMedium),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  IconButton(
                    tooltip: l.previousPeriod,
                    onPressed: () => setState(() => _month = fmt.calendar.addMonths(_month, -1)),
                    icon: const Icon(Icons.chevron_left_rounded),
                  ),
                  Expanded(
                    child: Text(fmt.monthYear(_month), style: text.titleMedium, textAlign: TextAlign.center),
                  ),
                  IconButton(
                    tooltip: l.nextPeriod,
                    onPressed: () => setState(() => _month = fmt.calendar.addMonths(_month, 1)),
                    icon: const Icon(Icons.chevron_right_rounded),
                  ),
                ],
              ),
              MonthGrid(
                days: days,
                selected: _selected,
                formatter: fmt,
                weekStart: weekStart,
                outsideMonth: {
                  for (final d in days)
                    if (d.isBefore(_month) || !d.isBefore(monthEnd)) d,
                },
                onSelect: (d) => setState(() {
                  _selected = d;
                  if (d.isBefore(_month) || !d.isBefore(monthEnd)) _month = fmt.calendar.monthStart(d);
                }),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  TextButton(
                    onPressed: () => setState(() {
                      _selected = dateOnly(DateTime.now());
                      _month = fmt.calendar.monthStart(_selected);
                    }),
                    style: TextButton.styleFrom(textStyle: text.labelLarge),
                    child: Text(l.today),
                  ),
                  const Spacer(),
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(minimumSize: const Size(84, 44), textStyle: text.labelLarge),
                    child: Text(l.cancel),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(_selected),
                    style: FilledButton.styleFrom(minimumSize: const Size(96, 44)),
                    child: Text(l.confirmAction),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PickedHeader extends StatelessWidget {
  const _PickedHeader({required this.label, required this.value, required this.style, this.forceLtr = false});

  final String label;
  final String value;
  final TextStyle? style;
  final bool forceLtr;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final valueText = FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(value, maxLines: 1, style: style?.copyWith(color: t.primary, height: 1.2)),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md12),
      decoration: BoxDecoration(color: t.primaryContainer, borderRadius: BorderRadius.circular(AppRadius.md)),
      child: Column(
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: AppSpacing.xs),
          forceLtr ? Directionality(textDirection: TextDirection.ltr, child: valueText) : valueText,
        ],
      ),
    );
  }
}
