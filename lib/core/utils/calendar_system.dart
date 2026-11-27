import 'package:intl/intl.dart';
import 'package:shamsi_date/shamsi_date.dart';

abstract final class Weekdays {
  static const saturday = 1;
  static const friday = 7;

  static int fromDateTime(DateTime date) => (date.weekday + 1) % 7 + 1;

  static List<int> ordered(int firstDay) => List.generate(7, (i) => (firstDay - 1 + i) % 7 + 1);
}

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

bool isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

sealed class CalendarSystem {
  const CalendarSystem();

  factory CalendarSystem.forLanguage(String languageCode) =>
      languageCode == 'fa' ? const JalaliCalendar() : const GregorianCalendar();

  DateTime monthStart(DateTime date);

  int monthLength(DateTime date);

  DateTime addMonths(DateTime monthStart, int months);

  int dayOfMonth(DateTime date);

  String monthName(DateTime date);

  int year(DateTime date);
}

final class JalaliCalendar extends CalendarSystem {
  const JalaliCalendar();

  static const monthNames = [
    'فروردین',
    'اردیبهشت',
    'خرداد',
    'تیر',
    'مرداد',
    'شهریور',
    'مهر',
    'آبان',
    'آذر',
    'دی',
    'بهمن',
    'اسفند',
  ];

  @override
  DateTime monthStart(DateTime date) => Jalali.fromDateTime(date).withDay(1).toDateTime();

  @override
  int monthLength(DateTime date) => Jalali.fromDateTime(date).monthLength;

  @override
  DateTime addMonths(DateTime monthStart, int months) =>
      Jalali.fromDateTime(monthStart).withDay(1).addMonths(months).toDateTime();

  @override
  int dayOfMonth(DateTime date) => Jalali.fromDateTime(date).day;

  @override
  String monthName(DateTime date) => monthNames[Jalali.fromDateTime(date).month - 1];

  @override
  int year(DateTime date) => Jalali.fromDateTime(date).year;
}

final class GregorianCalendar extends CalendarSystem {
  const GregorianCalendar();

  @override
  DateTime monthStart(DateTime date) => DateTime(date.year, date.month);

  @override
  int monthLength(DateTime date) => DateUtils.daysInMonth(date.year, date.month);

  @override
  DateTime addMonths(DateTime monthStart, int months) => DateTime(monthStart.year, monthStart.month + months);

  @override
  int dayOfMonth(DateTime date) => date.day;

  @override
  String monthName(DateTime date) => DateFormat.MMMM('en_US').format(date);

  @override
  int year(DateTime date) => date.year;
}

abstract final class DateUtils {
  static int daysInMonth(int year, int month) => DateTime(year, month + 1, 0).day;
}
