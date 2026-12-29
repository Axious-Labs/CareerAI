/// Convenience extensions on [DateTime] for calendar comparisons,
/// readable labels, and career timeline calculations.
extension CareerDateTimeExtensions on DateTime {
  static const List<String> _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<String> _shortMonthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> _dayNames = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  /// Returns a copy of this date normalized to midnight (00:00:00).
  DateTime get startOfDay => DateTime(year, month, day);

  /// Returns a copy of this date normalized to the last millisecond of the day.
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  /// Checks whether two dates fall on the same calendar year, month, and day.
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  /// Checks whether this date is today (relative to optional [reference]).
  bool isToday({DateTime? reference}) => isSameDay(reference ?? DateTime.now());

  /// Checks whether this date is yesterday (relative to optional [reference]).
  bool isYesterday({DateTime? reference}) {
    final base = (reference ?? DateTime.now()).startOfDay;
    return isSameDay(base.subtract(const Duration(days: 1)));
  }

  /// Checks whether this date is tomorrow (relative to optional [reference]).
  bool isTomorrow({DateTime? reference}) {
    final base = (reference ?? DateTime.now()).startOfDay;
    return isSameDay(base.add(const Duration(days: 1)));
  }

  /// Checks whether this date falls on Saturday or Sunday.
  bool get isWeekend => weekday == DateTime.saturday || weekday == DateTime.sunday;

  /// Checks whether this date falls between Monday and Friday.
  bool get isWeekday => !isWeekend;

  /// Returns the calendar quarter (1 to 4).
  int get quarter => ((month - 1) ~/ 3) + 1;

  /// Returns the full English month name (e.g. "December").
  String get monthName => _monthNames[month - 1];

  /// Returns the 3-letter abbreviated month name (e.g. "Dec").
  String get shortMonthName => _shortMonthNames[month - 1];

  /// Returns the full English weekday name (e.g. "Tuesday").
  String get dayName => _dayNames[weekday - 1];

  /// Formats this date as ISO calendar date (YYYY-MM-DD).
  String get toIsoDateString {
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    return '$year-$m-$d';
  }

  /// Formats this date as "Dec 29, 2026".
  String get toReadableDate => '$shortMonthName $day, $year';

  /// Formats this date as "29 Dec 2026".
  String get toDayMonthYear => '$day $shortMonthName $year';

  /// Formats this date as "December 2026".
  String get toMonthYear => '$monthName $year';

  /// Formats this date as "Q4 2026".
  String get toQuarterLabel => 'Q$quarter $year';

  /// Returns the absolute number of calendar days between this date and [other].
  int daysBetween(DateTime other) {
    return startOfDay.difference(other.startOfDay).inDays.abs();
  }

  /// Returns the number of days from [reference] until this date (minimum 0).
  int daysUntil({DateTime? reference}) {
    final diff = startOfDay.difference((reference ?? DateTime.now()).startOfDay).inDays;
    return diff > 0 ? diff : 0;
  }

  /// Checks if this date is before [reference] (defaults to now).
  bool isBeforeNow({DateTime? reference}) {
    return isBefore(reference ?? DateTime.now());
  }

  /// Checks if this date is after [reference] (defaults to now).
  bool isAfterNow({DateTime? reference}) {
    return isAfter(reference ?? DateTime.now());
  }

  /// Returns the first day of this date's month.
  DateTime get startOfMonth => DateTime(year, month, 1);

  /// Returns the last day of this date's month.
  DateTime get endOfMonth => DateTime(year, month + 1, 0, 23, 59, 59, 999);

  /// Returns a concise human-readable relative label.
  String toRelativeLabel({DateTime? reference}) {
    final now = reference ?? DateTime.now();
    if (isSameDay(now)) return 'Today';
    if (isYesterday(reference: now)) return 'Yesterday';
    if (isTomorrow(reference: now)) return 'Tomorrow';

    final diffDays = startOfDay.difference(now.startOfDay).inDays;
    if (diffDays > 0) {
      if (diffDays < 7) return 'In $diffDays ${diffDays == 1 ? 'day' : 'days'}';
      final weeks = (diffDays / 7).floor();
      if (diffDays < 30) return 'In $weeks ${weeks == 1 ? 'week' : 'weeks'}';
      final months = (diffDays / 30).floor();
      return 'In $months ${months == 1 ? 'month' : 'months'}';
    }

    final pastDays = diffDays.abs();
    if (pastDays < 7) return '$pastDays ${pastDays == 1 ? 'day' : 'days'} ago';
    final weeks = (pastDays / 7).floor();
    if (pastDays < 30) return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    final months = (pastDays / 30).floor();
    return '$months ${months == 1 ? 'month' : 'months'} ago';
  }
}

