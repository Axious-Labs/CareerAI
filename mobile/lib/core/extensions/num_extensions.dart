import 'dart:math' as math;

/// Useful formatting and range helpers for [num] values.
extension CareerNumExtensions on num {
  /// Returns true when this number lies inclusively between [min] and [max].
  bool isBetween(num min, num max) => this >= min && this <= max;

  /// Formats this value as a percentage string (e.g. 84.5 -> "84.5%").
  String toPercentString({int decimals = 0, bool isNormalized = false}) {
    final value = isNormalized ? this * 100 : this;
    return '${value.toStringAsFixed(decimals)}%';
  }

  /// Formats large counts concisely (e.g. 1250 -> "1.3k", 2400000 -> "2.4M").
  String get toCompactCount {
    final absVal = abs();
    final sign = this < 0 ? '-' : '';
    if (absVal >= 1000000) {
      final scaled = absVal / 1000000;
      return '$sign${scaled == scaled.roundToDouble() ? scaled.toStringAsFixed(0) : scaled.toStringAsFixed(1)}M';
    }
    if (absVal >= 1000) {
      final scaled = absVal / 1000;
      return '$sign${scaled == scaled.roundToDouble() ? scaled.toStringAsFixed(0) : scaled.toStringAsFixed(1)}k';
    }
    return toString();
  }

  /// Formats a salary figure compactly with a dollar symbol (e.g. 155000 -> "$155k").
  String get toCompactUsd {
    final absVal = abs();
    final sign = this < 0 ? '-' : '';
    if (absVal >= 1000000) {
      final scaled = absVal / 1000000;
      return '$sign\$${scaled == scaled.roundToDouble() ? scaled.toStringAsFixed(0) : scaled.toStringAsFixed(1)}M';
    }
    if (absVal >= 1000) {
      final scaled = absVal / 1000;
      return '$sign\$${scaled == scaled.roundToDouble() ? scaled.toStringAsFixed(0) : scaled.toStringAsFixed(1)}k';
    }
    return '$sign\$$absVal';
  }

  /// Rounds this number to the given number of decimal places.
  double roundToPlaces(int places) {
    final factor = math.pow(10, places).toDouble();
    return (this * factor).roundToDouble() / factor;
  }

  /// Maps a 0-100 readiness score into a descriptive label.
  String get asReadinessLabel {
    if (this >= 85) return 'Interview Ready';
    if (this >= 70) return 'Strong Match';
    if (this >= 50) return 'Building Momentum';
    return 'Getting Started';
  }

  /// Maps a 0-100 score to a simple letter grade.
  String get asLetterGrade {
    if (this >= 90) return 'A';
    if (this >= 80) return 'B';
    if (this >= 70) return 'C';
    if (this >= 60) return 'D';
    return 'F';
  }

  /// Clamps this value to the integer range `[min, max]`.
  int clampToInt(int min, int max) => toInt().clamp(min, max).toInt();

  /// Clamps this value to the double range `[min, max]`.
  double clampToDouble(double min, double max) =>
      toDouble().clamp(min, max).toDouble();
}

/// Convenience duration and ordinal helpers for [int].
extension CareerIntExtensions on int {
  /// Creates a [Duration] measured in milliseconds.
  Duration get ms => Duration(milliseconds: this);

  /// Creates a [Duration] measured in seconds.
  Duration get seconds => Duration(seconds: this);

  /// Creates a [Duration] measured in minutes.
  Duration get minutes => Duration(minutes: this);

  /// Creates a [Duration] measured in hours.
  Duration get hours => Duration(hours: this);

  /// Creates a [Duration] measured in days.
  Duration get days => Duration(days: this);

  /// Formats an integer with its English ordinal suffix (e.g. 1 -> "1st").
  String get toOrdinal {
    final absVal = abs();
    final lastTwo = absVal % 100;
    if (lastTwo >= 11 && lastTwo <= 13) return '${this}th';
    switch (absVal % 10) {
      case 1:
        return '${this}st';
      case 2:
        return '${this}nd';
      case 3:
        return '${this}rd';
      default:
        return '${this}th';
    }
  }

  /// Returns a pluralized count label (e.g. 3.pluralize('job') -> "3 jobs").
  String pluralize(String singular, {String? plural}) {
    final label = this == 1 ? singular : (plural ?? '${singular}s');
    return '$this $label';
  }
}

