import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../core/utils/formatters.dart';

class MonthGrid extends StatelessWidget {
  const MonthGrid({
    super.key,
    required this.days,
    required this.selected,
    required this.formatter,
    required this.weekStart,
    required this.onSelect,
    this.markers = const {},
    this.outsideMonth = const {},
  });

  final List<DateTime> days;
  final DateTime selected;
  final AppFormatter formatter;
  final int weekStart;
  final ValueChanged<DateTime> onSelect;
  final Map<DateTime, List<Color>> markers;
  final Set<DateTime> outsideMonth;

  static List<DateTime> monthDays(DateTime monthStart, CalendarSystem calendar, int weekStart) {
    final length = calendar.monthLength(monthStart);
    final lead = (Weekdays.fromDateTime(monthStart) - weekStart + 7) % 7;
    final first = monthStart.subtract(Duration(days: lead));
    final cells = ((lead + length) / 7).ceil() * 7;
    return [for (var i = 0; i < cells; i++) dateOnly(DateTime(first.year, first.month, first.day + i))];
  }

  static List<DateTime> weekDays(DateTime day, int weekStart) {
    final lead = (Weekdays.fromDateTime(day) - weekStart + 7) % 7;
    final first = dateOnly(day).subtract(Duration(days: lead));
    return [for (var i = 0; i < 7; i++) dateOnly(DateTime(first.year, first.month, first.day + i))];
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    final today = dateOnly(DateTime.now());
    final order = Weekdays.ordered(weekStart);
    final rows = <List<DateTime>>[for (var i = 0; i < days.length; i += 7) days.sublist(i, i + 7)];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 24,
          child: Row(
            children: [
              for (final d in order)
                Expanded(
                  child: Center(
                    child: Text(
                      formatter.weekdayLetter(d),
                      style: text.labelMedium?.copyWith(color: t.onSurfaceVariant),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                for (final day in row)
                  Expanded(
                    child: _DayCell(
                      label: formatter.dayNumber(day),
                      selected: isSameDay(day, selected),
                      today: isSameDay(day, today),
                      faded: outsideMonth.contains(day),
                      markers: markers[day] ?? const [],
                      onTap: () => onSelect(day),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.label,
    required this.selected,
    required this.today,
    required this.faded,
    required this.markers,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool today;
  final bool faded;
  final List<Color> markers;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    final fg = selected ? t.onPrimary : (faded ? t.disabled : t.onSurface);
    return Center(
      child: Semantics(
        selected: selected,
        button: true,
        label: label,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? t.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    border: today && !selected ? Border.all(color: t.primary, width: 1.2) : null,
                  ),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    textHeightBehavior: const TextHeightBehavior(
                      applyHeightToFirstAscent: false,
                      applyHeightToLastDescent: false,
                    ),
                    style: text.bodyMedium?.copyWith(
                      color: fg,
                      fontWeight: selected || today ? FontWeight.w700 : FontWeight.w400,
                      height: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                SizedBox(
                  height: 4,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final color in markers.take(3))
                        Container(
                          width: 4,
                          height: 4,
                          margin: const EdgeInsets.symmetric(horizontal: 1),
                          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
