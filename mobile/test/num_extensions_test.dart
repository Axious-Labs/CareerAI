import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/core/extensions/num_extensions.dart';

void main() {
  group('CareerNumExtensions Tests', () {
    test('isBetween verifies inclusive numeric bounds', () {
      expect(50.isBetween(0, 100), isTrue);
      expect(0.isBetween(0, 100), isTrue);
      expect(100.isBetween(0, 100), isTrue);
      expect((-1).isBetween(0, 100), isFalse);
      expect(101.isBetween(0, 100), isFalse);
    });

    test('toPercentString formats raw and normalized percentages', () {
      expect(85.toPercentString(), '85%');
      expect(85.46.toPercentString(decimals: 1), '85.5%');
      expect(0.764.toPercentString(decimals: 1, isNormalized: true), '76.4%');
    });

    test('toCompactCount formats thousands, millions, and negatives', () {
      expect(42.toCompactCount, '42');
      expect(1000.toCompactCount, '1k');
      expect(1600.toCompactCount, '1.6k');
      expect(2000000.toCompactCount, '2M');
      expect(2500000.toCompactCount, '2.5M');
      expect((-1200).toCompactCount, '-1.2k');
    });

    test('toCompactUsd formats salaries with dollar prefix', () {
      expect(850.toCompactUsd, '\$850');
      expect(120000.toCompactUsd, '\$120k');
      expect(155500.toCompactUsd, '\$155.5k');
      expect(1000000.toCompactUsd, '\$1M');
      expect((-5000).toCompactUsd, '-\$5k');
    });

    test('roundToPlaces rounds decimals accurately', () {
      expect(3.14159.roundToPlaces(2), 3.14);
      expect(3.146.roundToPlaces(2), 3.15);
      expect(12.0.roundToPlaces(1), 12.0);
    });

    test('asReadinessLabel and asLetterGrade classify scores properly', () {
      expect(90.asReadinessLabel, 'Interview Ready');
      expect(75.asReadinessLabel, 'Strong Match');
      expect(55.asReadinessLabel, 'Building Momentum');
      expect(25.asReadinessLabel, 'Getting Started');

      expect(95.asLetterGrade, 'A');
      expect(84.asLetterGrade, 'B');
      expect(72.asLetterGrade, 'C');
      expect(63.asLetterGrade, 'D');
      expect(40.asLetterGrade, 'F');
    });

    test('clampToInt and clampToDouble clamp numeric ranges', () {
      expect(150.clampToInt(0, 100), 100);
      expect((-10).clampToInt(0, 100), 0);
      expect(42.clampToInt(0, 100), 42);

      expect(1.5.clampToDouble(0.0, 1.0), 1.0);
      expect((-0.2).clampToDouble(0.0, 1.0), 0.0);
      expect(0.75.clampToDouble(0.0, 1.0), 0.75);
    });
  });

  group('CareerIntExtensions Tests', () {
    test('duration getters construct accurate Duration objects', () {
      expect(250.ms, const Duration(milliseconds: 250));
      expect(5.seconds, const Duration(seconds: 5));
      expect(3.minutes, const Duration(minutes: 3));
      expect(2.hours, const Duration(hours: 2));
      expect(7.days, const Duration(days: 7));
    });

    test('toOrdinal handles regular numbers and teen exceptions', () {
      expect(1.toOrdinal, '1st');
      expect(2.toOrdinal, '2nd');
      expect(3.toOrdinal, '3rd');
      expect(4.toOrdinal, '4th');
      expect(11.toOrdinal, '11th');
      expect(12.toOrdinal, '12th');
      expect(13.toOrdinal, '13th');
      expect(21.toOrdinal, '21st');
      expect(22.toOrdinal, '22nd');
      expect(23.toOrdinal, '23rd');
    });

    test('pluralize selects singular or plural labels', () {
      expect(0.pluralize('job'), '0 jobs');
      expect(1.pluralize('job'), '1 job');
      expect(5.pluralize('job'), '5 jobs');
      expect(2.pluralize('match', plural: 'matches'), '2 matches');
    });
  });
}
