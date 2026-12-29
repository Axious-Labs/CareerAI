import 'package:flutter/foundation.dart';

/// Topic categories for curated CareerAI guidance and preparation playbooks.
enum TipCategory {
  flutter,
  resume,
  interviews,
  systemDesign,
  careerGrowth,
  jobSearch;

  String get label {
    switch (this) {
      case TipCategory.flutter:
        return 'Flutter';
      case TipCategory.resume:
        return 'Resume';
      case TipCategory.interviews:
        return 'Interviews';
      case TipCategory.systemDesign:
        return 'System Design';
      case TipCategory.careerGrowth:
        return 'Career Growth';
      case TipCategory.jobSearch:
        return 'Job Search';
    }
  }
}

/// Difficulty level for a career tip or checklist item.
enum TipLevel {
  beginner,
  intermediate,
  advanced;

  String get label {
    switch (this) {
      case TipLevel.beginner:
        return 'Beginner';
      case TipLevel.intermediate:
        return 'Intermediate';
      case TipLevel.advanced:
        return 'Advanced';
    }
  }
}

/// Single actionable tip inside the CareerAI Career Tips & Playbooks library.
@immutable
class CareerTip {
  final String id;
  final String title;
  final String summary;
  final TipCategory category;
  final TipLevel level;
  final int readTimeMinutes;
  final List<String> actionSteps;

  const CareerTip({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    this.level = TipLevel.intermediate,
    this.readTimeMinutes = 3,
    this.actionSteps = const [],
  });

  factory CareerTip.fromJson(Map<String, dynamic> json) {
    final categoryName = (json['category'] as String? ?? '').toLowerCase();
    final levelName = (json['level'] as String? ?? '').toLowerCase();

    final parsedCategory = TipCategory.values.firstWhere(
      (c) => c.name.toLowerCase() == categoryName,
      orElse: () => TipCategory.careerGrowth,
    );
    final parsedLevel = TipLevel.values.firstWhere(
      (l) => l.name.toLowerCase() == levelName,
      orElse: () => TipLevel.intermediate,
    );

    return CareerTip(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      category: parsedCategory,
      level: parsedLevel,
      readTimeMinutes: (json['readTimeMinutes'] as num?)?.toInt() ?? 3,
      actionSteps: (json['actionSteps'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'summary': summary,
        'category': category.name,
        'level': level.name,
        'readTimeMinutes': readTimeMinutes,
        'actionSteps': actionSteps,
      };
}

/// Reusable checklist item attached to a [CareerPlaybook].
@immutable
class CareerChecklistItem {
  final String id;
  final String label;
  final bool isCompleted;

  const CareerChecklistItem({
    required this.id,
    required this.label,
    this.isCompleted = false,
  });

  CareerChecklistItem copyWith({
    String? id,
    String? label,
    bool? isCompleted,
  }) {
    return CareerChecklistItem(
      id: id ?? this.id,
      label: label ?? this.label,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

/// Curated preparation checklist grouping multiple [CareerChecklistItem] entries.
@immutable
class CareerPlaybook {
  final String id;
  final String title;
  final String description;
  final TipCategory category;
  final List<CareerChecklistItem> checklist;

  const CareerPlaybook({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.checklist = const [],
  });

  int get completedCount => checklist.where((item) => item.isCompleted).length;

  double get completionRatio {
    if (checklist.isEmpty) return 0.0;
    return completedCount / checklist.length;
  }

  int get completionPercent => (completionRatio * 100).round();
}

