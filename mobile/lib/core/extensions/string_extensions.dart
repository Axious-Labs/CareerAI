/// Useful extension methods on [String] for formatting, validation, and parsing
/// across the CareerAI mobile application.
extension CareerStringExtensions on String {
  /// Returns true when this string is empty or contains only whitespace.
  bool get isBlank => trim().isEmpty;

  /// Returns true when this string contains at least one non-whitespace char.
  bool get isNotBlank => trim().isNotEmpty;

  /// Returns `null` when this string is empty after trimming.
  String? get nullIfBlank => isBlank ? null : this;

  /// Returns [fallback] when this string is empty or whitespace-only.
  String orDefault(String fallback) => isBlank ? fallback : this;

  /// Capitalizes only the first character while keeping the rest intact.
  String get capitalizeFirst {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Converts a phrase into Title Case (e.g. "flutter developer" -> "Flutter Developer").
  String get toTitleCase {
    if (isBlank) return '';
    return trim()
        .split(RegExp(r'\s+'))
        .map((word) => word.isEmpty
            ? ''
            : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
        .join(' ');
  }

  /// Converts a phrase or identifier into snake_case.
  String get toSnakeCase {
    final cleaned = trim().replaceAll(RegExp(r'[^a-zA-Z0-9\s_-]'), '');
    if (cleaned.isEmpty) return '';
    return cleaned
        .replaceAllMapped(
          RegExp(r'([a-z0-9])([A-Z])'),
          (match) => '${match.group(1)}_${match.group(2)}',
        )
        .replaceAll(RegExp(r'[\s-]+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .toLowerCase();
  }

  /// Converts a phrase or identifier into kebab-case.
  String get toKebabCase => toSnakeCase.replaceAll('_', '-');

  /// Converts a space/underscore/hyphen separated string into camelCase.
  String get toCamelCase {
    final words = trim()
        .replaceAll(RegExp(r'[^a-zA-Z0-9\s_-]'), '')
        .split(RegExp(r'[\s_-]+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '';
    final buffer = StringBuffer(words.first.toLowerCase());
    for (int i = 1; i < words.length; i++) {
      final word = words[i];
      buffer.write(
        '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}',
      );
    }
    return buffer.toString();
  }

  /// Collapses repeated whitespace characters and trims both ends.
  String get removeExtraSpaces => trim().replaceAll(RegExp(r'\s+'), ' ');

  /// Returns only numeric digits from the string.
  String get digitsOnly => replaceAll(RegExp(r'\D'), '');

  /// Counts words separated by whitespace.
  int get wordCount {
    final cleaned = trim();
    if (cleaned.isEmpty) return 0;
    return cleaned.split(RegExp(r'\s+')).length;
  }

  /// Truncates text to [maxLength] characters and appends [ellipsis].
  String truncateWithEllipsis(int maxLength, {String ellipsis = '...'}) {
    if (maxLength <= 0) return '';
    if (length <= maxLength) return this;
    if (maxLength <= ellipsis.length) return substring(0, maxLength);
    return '${substring(0, maxLength - ellipsis.length)}$ellipsis';
  }

  /// Extracts up to two uppercase initials from a full name.
  String get nameInitials {
    final parts = trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return 'U';
    if (parts.length == 1) {
      final first = parts.first;
      return first.substring(0, first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  /// Case-insensitive substring check.
  bool containsIgnoreCase(String query) {
    return toLowerCase().contains(query.toLowerCase());
  }

  /// Case-insensitive equality check.
  bool equalsIgnoreCase(String other) {
    return toLowerCase() == other.toLowerCase();
  }

  /// Checks whether this string matches a basic email address pattern.
  bool get isValidEmailFormat {
    final trimmed = trim();
    if (trimmed.isEmpty) return false;
    final regex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return regex.hasMatch(trimmed);
  }

  /// Checks whether this string looks like a valid http/https URL or domain.
  bool get isValidUrlFormat {
    final trimmed = trim();
    if (trimmed.isEmpty) return false;
    final regex = RegExp(
      r'^(https?:\/\/)?[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+(:\d+)?(\/.*)?$',
    );
    return regex.hasMatch(trimmed);
  }

  /// Masks the middle characters of a token or identifier for safe display.
  String maskMiddle({
    int visiblePrefix = 2,
    int visibleSuffix = 2,
    String maskChar = '*',
  }) {
    if (length <= visiblePrefix + visibleSuffix) return this;
    final prefix = substring(0, visiblePrefix);
    final suffix = substring(length - visibleSuffix);
    final maskLength = length - visiblePrefix - visibleSuffix;
    return '$prefix${maskChar * maskLength}$suffix';
  }

  /// Ensures a string starts with [prefix].
  String ensurePrefix(String prefix) {
    if (startsWith(prefix)) return this;
    return '$prefix$this';
  }

  /// Ensures a string ends with [suffix].
  String ensureSuffix(String suffix) {
    if (endsWith(suffix)) return this;
    return '$this$suffix';
  }

  /// Splits comma-separated text into clean non-empty items.
  List<String> get splitCsvItems {
    if (isBlank) return const [];
    return split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }
}

/// Null-safe helper extensions for nullable [String] values.
extension NullableCareerStringExtensions on String? {
  /// Returns true when the value is null, empty, or whitespace-only.
  bool get isNullOrBlank => this == null || this!.trim().isEmpty;

  /// Returns true when the value is non-null and has non-whitespace text.
  bool get isNotNullOrBlank => !isNullOrBlank;

  /// Returns this value when present, or [fallback] otherwise.
  String valueOr(String fallback) => isNullOrBlank ? fallback : this!;
}

