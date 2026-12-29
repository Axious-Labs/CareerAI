import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/core/extensions/datetime_extensions.dart';

void main() {
  group('CareerDateTimeExtensions - Calendar Comparisons Tests', () {
    final reference = DateTime(2026, 12, 29, 15, 30);

    test('startOfDay and endOfDay normalize time components', () {
      final start = reference.startOfDay;
      expect(start, DateTime(2026, 12, 29, 0, 0, 0));

      final end = reference.endOfDay;
      expect(end.year, 2026);
      expect(end.month, 12);
      expect(end.day, 29);
      expect(end.hour, 23);
      expect(end.minute, 59);
      expect(end.second, 59);
    });

    test('isSameDay, isToday, isYesterday, and isTomorrow evaluate accurately', () {
      final sameMorning = DateTime(2026, 12, 29, 8, 0);
      final yesterday = DateTime(2026, 12, 28, 22, 15);
      final tomorrow = DateTime(2026, 12, 30, 1, 0);

      expect(sameMorning.isSameDay(reference), isTrue);
      expect(sameMorning.isToday(reference: reference), isTrue);
      expect(yesterday.isYesterday(reference: reference), isTrue);
      expect(tomorrow.isTomorrow(reference: reference), isTrue);

      expect(yesterday.isToday(reference: reference), isFalse);
      expect(tomorrow.isYesterday(reference: reference), isFalse);
    });

    test('isWeekend and isWeekday classify weekdays properly', () {
      final saturday = DateTime(2026, 12, 26);
      final sunday = DateTime(2026, 12, 27);
      final tuesday = DateTime(2026, 12, 29);

      expect(saturday.isWeekend, isTrue);
      expect(sunday.isWeekend, isTrue);
      expect(tuesday.isWeekend, isFalse);

      expect(saturday.isWeekday, isFalse);
      expect(tuesday.isWeekday, isTrue);
    });

    test('startOfMonth and endOfMonth return month boundaries', () {
      final dec = DateTime(2026, 12, 15);
      expect(dec.startOfMonth, DateTime(2026, 12, 1));
      expect(dec.endOfMonth.day, 31);

      final feb = DateTime(2026, 2, 10);
      expect(feb.startOfMonth, DateTime(2026, 2, 1));
      expect(feb.endOfMonth.day, 28);
    });
  });

  group('CareerDateTimeExtensions - Labels & Calculations Tests', () {
    final reference = DateTime(2026, 12, 29, 12, 0);

    test('quarter, monthName, shortMonthName, and dayName return readable labels', () {
      expect(DateTime(2026, 1, 15).quarter, 1);
      expect(DateTime(2026, 4, 15).quarter, 2);
      expect(DateTime(2026, 8, 15).quarter, 3);
      expect(DateTime(2026, 12, 29).quarter, 4);

      expect(reference.monthName, 'December');
      expect(reference.shortMonthName, 'Dec');
      expect(reference.dayName, 'Tuesday');
      expect(reference.toQuarterLabel, 'Q4 2026');
    });

    test('formatted date strings match expected output patterns', () {
      final date = DateTime(2026, 3, 5);
      expect(date.toIsoDateString, '2026-03-05');
      expect(date.toReadableDate, 'Mar 5, 2026');
      expect(date.toDayMonthYear, '5 Mar 2026');
      expect(date.toMonthYear, 'March 2026');
    });

    test('daysBetween, daysUntil, isBeforeNow, and isAfterNow calculate correctly', () {
      final past = DateTime(2026, 12, 20);
      final future = DateTime(2027, 1, 8);

      expect(past.daysBetween(reference), 9);
      expect(future.daysBetween(reference), 10);
      expect(future.daysUntil(reference: reference), 10);
      expect(past.daysUntil(reference: reference), 0);

      expect(past.isBeforeNow(reference: reference), isTrue);
      expect(future.isAfterNow(reference: reference), isTrue);
    });

    test('toRelativeLabel describes past, present, and future dates', () {
      expect(reference.toRelativeLabel(reference: reference), 'Today');
      expect(
        DateTime(2026, 12, 28).toRelativeLabel(reference: reference),
        'Yesterday',
      );
      expect(
        DateTime(2026, 12, 30).toRelativeLabel(reference: reference),
        'Tomorrow',
      );
      expect(
        DateTime(2027, 1, 2).toRelativeLabel(reference: reference),
        'In 4 days',
      );
      expect(
        DateTime(2027, 1, 12).toRelativeLabel(reference: reference),
        'In 2 weeks',
      );
      expect(
        DateTime(2027, 3, 1).toRelativeLabel(reference: reference),
        'In 2 months',
      );
      expect(
        DateTime(2026, 12, 25).toRelativeLabel(reference: reference),
        '4 days ago',
      );
      expect(
        DateTime(2026, 12, 15).toRelativeLabel(reference: reference),
        '2 weeks ago',
      );
      expect(
        DateTime(2026, 10, 20).toRelativeLabel(reference: reference),
        '2 months ago',
      );
    });
  });
}

