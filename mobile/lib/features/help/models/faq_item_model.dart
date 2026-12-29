import 'package:flutter/foundation.dart';

/// Categories grouping Frequently Asked Questions in the CareerAI Help Center.
enum FaqCategory {
  gettingStarted,
  resumeAi,
  interviews,
  jobsAndGoals,
  analytics,
  accountAndPrivacy;

  String get label {
    switch (this) {
      case FaqCategory.gettingStarted:
        return 'Getting Started';
      case FaqCategory.resumeAi:
        return 'Resume AI';
      case FaqCategory.interviews:
        return 'Mock Interviews';
      case FaqCategory.jobsAndGoals:
        return 'Jobs & Goals';
      case FaqCategory.analytics:
        return 'Analytics';
      case FaqCategory.accountAndPrivacy:
        return 'Account & Privacy';
    }
  }
}

/// Immutable FAQ entry shown in the Help Center screen.
@immutable
class FaqItem {
  final String id;
  final String question;
  final String answer;
  final FaqCategory category;
  final List<String> keywords;

  const FaqItem({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
    this.keywords = const [],
  });

  /// Returns true when the FAQ matches [query] across question, answer, or keywords.
  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    if (question.toLowerCase().contains(normalized)) return true;
    if (answer.toLowerCase().contains(normalized)) return true;
    if (category.label.toLowerCase().contains(normalized)) return true;
    return keywords.any((kw) => kw.toLowerCase().contains(normalized));
  }
}

