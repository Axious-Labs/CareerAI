/// Functional and immutable helpers for [List] collections in CareerAI.
extension CareerListExtensions<T> on List<T> {
  /// Returns the first element or `null` when the list is empty.
  T? get firstOrNullSafe => isEmpty ? null : first;

  /// Returns the last element or `null` when the list is empty.
  T? get lastOrNullSafe => isEmpty ? null : last;

  /// Returns the element at [index], or `null` when out of bounds.
  T? elementAtOrNullSafe(int index) {
    if (index < 0 || index >= length) return null;
    return this[index];
  }

  /// Splits this list into chunks of up to [size] elements.
  List<List<T>> chunked(int size) {
    if (size <= 0 || isEmpty) return const [];
    final chunks = <List<T>>[];
    for (int i = 0; i < length; i += size) {
      final end = (i + size < length) ? i + size : length;
      chunks.add(sublist(i, end));
    }
    return chunks;
  }

  /// Deduplicates items by a key selector while preserving first occurrence order.
  List<T> uniqueBy<K>(K Function(T item) keySelector) {
    final seen = <K>{};
    final result = <T>[];
    for (final item in this) {
      final key = keySelector(item);
      if (seen.add(key)) {
        result.add(item);
      }
    }
    return result;
  }

  /// Groups elements into a map keyed by [keySelector].
  Map<K, List<T>> groupBy<K>(K Function(T item) keySelector) {
    final map = <K, List<T>>{};
    for (final item in this) {
      final key = keySelector(item);
      map.putIfAbsent(key, () => <T>[]).add(item);
    }
    return map;
  }

  /// Partitions items into two lists: matching items first, others second.
  (List<T>, List<T>) partition(bool Function(T item) predicate) {
    final matched = <T>[];
    final unmatched = <T>[];
    for (final item in this) {
      if (predicate(item)) {
        matched.add(item);
      } else {
        unmatched.add(item);
      }
    }
    return (matched, unmatched);
  }

  /// Counts items that satisfy [predicate].
  int countWhere(bool Function(T item) predicate) {
    int count = 0;
    for (final item in this) {
      if (predicate(item)) count++;
    }
    return count;
  }

  /// Returns a new list with [item] removed if present, or appended if absent.
  List<T> toggleItem(T item) {
    final next = List<T>.from(this);
    if (next.contains(item)) {
      next.remove(item);
    } else {
      next.add(item);
    }
    return next;
  }

  /// Returns a new list with matching items replaced using [transform].
  List<T> replaceWhere(
    bool Function(T item) predicate,
    T Function(T item) transform,
  ) {
    return map((item) => predicate(item) ? transform(item) : item).toList();
  }

  /// Returns the last [count] items, or all items if [count] >= length.
  List<T> takeLast(int count) {
    if (count <= 0 || isEmpty) return const [];
    if (count >= length) return List<T>.from(this);
    return sublist(length - count);
  }

  /// Returns all items except the last [count] items.
  List<T> dropLast(int count) {
    if (count <= 0) return List<T>.from(this);
    if (count >= length) return const [];
    return sublist(0, length - count);
  }

  /// Returns a new list sorted by a comparable key extracted via [keySelector].
  List<T> sortedBy(
    Comparable<dynamic> Function(T item) keySelector, {
    bool descending = false,
  }) {
    final copy = List<T>.from(this);
    copy.sort((a, b) {
      final result = Comparable.compare(keySelector(a), keySelector(b));
      return descending ? -result : result;
    });
    return copy;
  }

  /// Inserts [separator] between every adjacent pair of items.
  List<T> separatedBy(T separator) {
    if (length <= 1) return List<T>.from(this);
    final result = <T>[];
    for (int i = 0; i < length; i++) {
      result.add(this[i]);
      if (i < length - 1) {
        result.add(separator);
      }
    }
    return result;
  }

  /// Returns the first element matching [predicate], or `null` if none match.
  T? firstWhereOrNullSafe(bool Function(T item) predicate) {
    for (final item in this) {
      if (predicate(item)) return item;
    }
    return null;
  }
}

