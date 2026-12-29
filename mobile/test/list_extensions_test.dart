import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/core/extensions/list_extensions.dart';

void main() {
  group('CareerListExtensions - Safe Access & Slicing Tests', () {
    test('firstOrNullSafe, lastOrNullSafe, and elementAtOrNullSafe handle empty and bounds', () {
      const empty = <String>[];
      expect(empty.firstOrNullSafe, isNull);
      expect(empty.lastOrNullSafe, isNull);
      expect(empty.elementAtOrNullSafe(0), isNull);

      const items = ['a', 'b', 'c'];
      expect(items.firstOrNullSafe, 'a');
      expect(items.lastOrNullSafe, 'c');
      expect(items.elementAtOrNullSafe(1), 'b');
      expect(items.elementAtOrNullSafe(-1), isNull);
      expect(items.elementAtOrNullSafe(3), isNull);
    });

    test('chunked splits list into bounded sublists', () {
      final numbers = [1, 2, 3, 4, 5, 6, 7];
      expect(numbers.chunked(3), [
        [1, 2, 3],
        [4, 5, 6],
        [7],
      ]);
      expect(numbers.chunked(0), isEmpty);
      expect(<int>[].chunked(2), isEmpty);
    });

    test('takeLast and dropLast return expected tails and heads', () {
      final items = ['one', 'two', 'three', 'four'];
      expect(items.takeLast(2), ['three', 'four']);
      expect(items.takeLast(10), items);
      expect(items.takeLast(0), isEmpty);

      expect(items.dropLast(1), ['one', 'two', 'three']);
      expect(items.dropLast(0), items);
      expect(items.dropLast(10), isEmpty);
    });
  });

  group('CareerListExtensions - Transformations & Queries Tests', () {
    test('uniqueBy removes duplicate keys keeping first occurrence', () {
      final words = ['Flutter', 'flutter', 'Dart', 'dart', 'Riverpod'];
      final unique = words.uniqueBy((w) => w.toLowerCase());
      expect(unique, ['Flutter', 'Dart', 'Riverpod']);
    });

    test('groupBy organizes elements by computed key', () {
      final words = ['ant', 'ape', 'bat', 'cat', 'bee'];
      final grouped = words.groupBy((w) => w[0]);
      expect(grouped['a'], ['ant', 'ape']);
      expect(grouped['b'], ['bat', 'bee']);
      expect(grouped['c'], ['cat']);
    });

    test('partition divides matching and non-matching items', () {
      final scores = [45, 72, 88, 59, 95];
      final (passing, failing) = scores.partition((s) => s >= 60);
      expect(passing, [72, 88, 95]);
      expect(failing, [45, 59]);
    });

    test('countWhere and firstWhereOrNullSafe query cleanly', () {
      final values = [10, 20, 30, 40, 50];
      expect(values.countWhere((v) => v > 25), 3);
      expect(values.firstWhereOrNullSafe((v) => v > 25), 30);
      expect(values.firstWhereOrNullSafe((v) => v > 100), isNull);
    });

    test('toggleItem and replaceWhere operate immutably', () {
      const base = ['Flutter', 'Dart'];
      final added = base.toggleItem('Riverpod');
      expect(added, ['Flutter', 'Dart', 'Riverpod']);
      expect(base, ['Flutter', 'Dart']);

      final removed = added.toggleItem('Dart');
      expect(removed, ['Flutter', 'Riverpod']);

      final replaced = base.replaceWhere((s) => s == 'Dart', (s) => 'Dart 3');
      expect(replaced, ['Flutter', 'Dart 3']);
    });

    test('sortedBy sorts ascending and descending without mutating original', () {
      final items = ['banana', 'fig', 'apple', 'kiwi'];
      expect(items.sortedBy<int>((s) => s.length), ['fig', 'kiwi', 'apple', 'banana']);
      expect(
        items.sortedBy<int>((s) => s.length, descending: true),
        ['banana', 'apple', 'kiwi', 'fig'],
      );
      expect(items, ['banana', 'fig', 'apple', 'kiwi']);
    });

    test('separatedBy inserts separator between items', () {
      expect(<String>[].separatedBy('|'), isEmpty);
      expect(['solo'].separatedBy('|'), ['solo']);
      expect(['a', 'b', 'c'].separatedBy('|'), ['a', '|', 'b', '|', 'c']);
    });
  });
}

