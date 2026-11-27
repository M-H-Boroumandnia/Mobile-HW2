import 'package:intl/intl.dart';
import 'package:shamsi_date/shamsi_date.dart';

import 'calendar_system.dart';

class AppFormatter {
  AppFormatter(this.languageCode) : calendar = CalendarSystem.forLanguage(languageCode);

  final String languageCode;
  final CalendarSystem calendar;

  bool get isPersian => languageCode == 'fa';

  static const _persianDigits = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];

  static const _faWeekdays = ['شنبه', 'یکشنبه', 'دوشنبه', 'سه‌شنبه', 'چهارشنبه', 'پنج‌شنبه', 'جمعه'];
  static const _faWeekdaysCompact = ['شنبه', '۱شنبه', '۲شنبه', '۳شنبه', '۴شنبه', '۵شنبه', 'جمعه'];
  static const _faWeekdaysLetter = ['ش', 'ی', 'د', 'س', 'چ', 'پ', 'ج'];
  static const _enWeekdays = ['Saturday', 'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'];

  String digits(String input) {
    if (!isPersian) return input;
    final buffer = StringBuffer();
    for (final unit in input.codeUnits) {
      buffer.write(unit >= 48 && unit <= 57 ? _persianDigits[unit - 48] : String.fromCharCode(unit));
    }
    return buffer.toString();
  }

  String number(num value, {int decimals = 0}) => digits(value.toStringAsFixed(decimals));

  String weekday(int day) => isPersian ? _faWeekdays[day - 1] : _enWeekdays[day - 1];

  String weekdayCompact(int day) => isPersian ? _faWeekdaysCompact[day - 1] : _enWeekdays[day - 1].substring(0, 3);

  String weekdayLetter(int day) => isPersian ? _faWeekdaysLetter[day - 1] : _enWeekdays[day - 1].substring(0, 2);

  String clock(String hhmm) => digits(hhmm);

  String time(DateTime date) => digits(DateFormat('HH:mm').format(date));

  String dayMonth(DateTime date) {
    if (!isPersian) return DateFormat('MMM d', 'en_US').format(date);
    final j = Jalali.fromDateTime(date);
    return digits('${j.day} ${calendar.monthName(date)}');
  }

  String dayMonthTime(DateTime date) => '${dayMonth(date)} ${time(date)}';

  String fullDate(DateTime date) {
    if (!isPersian) return DateFormat('EEEE, MMM d, y', 'en_US').format(date);
    final j = Jalali.fromDateTime(date);
    return digits('${weekday(Weekdays.fromDateTime(date))} ${j.day} ${calendar.monthName(date)} ${j.year}');
  }

  String shortDate(DateTime date) {
    if (!isPersian) return DateFormat('EEE, MMM d', 'en_US').format(date);
    final j = Jalali.fromDateTime(date);
    return digits('${weekday(Weekdays.fromDateTime(date))} ${j.day} ${calendar.monthName(date)}');
  }

  String numericDate(DateTime date) {
    if (!isPersian) return DateFormat('y/MM/dd', 'en_US').format(date);
    final j = Jalali.fromDateTime(date);
    return digits('${j.year}/${j.month.toString().padLeft(2, '0')}/${j.day.toString().padLeft(2, '0')}');
  }

  String monthYear(DateTime date) => digits('${calendar.monthName(date)} ${calendar.year(date)}');

  String dayNumber(DateTime date) => digits('${calendar.dayOfMonth(date)}');
}
