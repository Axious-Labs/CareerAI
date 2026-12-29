import '../models/faq_item_model.dart';

/// Complete Help Center FAQ catalog covering every CareerAI mobile feature.
class FaqContent {
  FaqContent._();

  static const List<FaqItem> items = [
    FaqItem(
      id: 'faq_01',
      category: FaqCategory.gettingStarted,
      question: 'How is my Career Readiness score calculated?',
      answer:
          'Your Career Readiness score aggregates your resume ATS compatibility, verified skill proficiency levels, completed learning roadmap milestones, and mock interview practice results.',
      keywords: ['score', 'readiness', 'dashboard', 'percentage'],
    ),
    FaqItem(
      id: 'faq_02',
      category: FaqCategory.gettingStarted,
      question: 'Does the mobile app work offline or without a live backend?',
      answer:
          'Yes. Every CareerAI service includes graceful offline fallback datasets so screens stay responsive during demos, low-connectivity sessions, and automated CI testing.',
      keywords: ['offline', 'demo', 'backend', 'fallback'],
    ),
    FaqItem(
      id: 'faq_03',
      category: FaqCategory.gettingStarted,
      question: 'How do I change my target career role?',
      answer:
          'Open Career Profile from the top-right profile icon on the dashboard, tap Edit Profile, update your target role and headline, and save your changes.',
      keywords: ['target role', 'profile', 'edit'],
    ),
    FaqItem(
      id: 'faq_04',
      category: FaqCategory.resumeAi,
      question: 'Which resume file formats are supported for ATS analysis?',
      answer:
          'CareerAI supports standard PDF and DOCX resumes up to 10 MB. Clear section headings and selectable text yield the most accurate keyword extraction.',
      keywords: ['pdf', 'docx', 'upload', 'ats', 'resume'],
    ),
    FaqItem(
      id: 'faq_05',
      category: FaqCategory.resumeAi,
      question: 'How can I improve my ATS match percentage?',
      answer:
          'Review the extracted skills and recommended improvements sections in Resume Intelligence. Align project impact bullets with measurable metrics and target-role keywords.',
      keywords: ['ats', 'keywords', 'improve', 'score'],
    ),
    FaqItem(
      id: 'faq_06',
      category: FaqCategory.interviews,
      question: 'What roles and levels are available in Mock Interview Prep?',
      answer:
          'You can practice for AI/ML Engineer, Full Stack Engineer, Mobile Flutter Developer, and Backend Engineer roles across Junior, Mid, and Senior difficulty tracks.',
      keywords: ['interview', 'roles', 'difficulty', 'junior', 'senior'],
    ),
    FaqItem(
      id: 'faq_07',
      category: FaqCategory.interviews,
      question: 'How are my mock interview answers evaluated?',
      answer:
          'Each answer is evaluated for technical depth, clarity, architectural trade-offs, and coverage of expected key points, returning strengths, improvement tips, and a score.',
      keywords: ['evaluate', 'feedback', 'scoring', 'ai'],
    ),
    FaqItem(
      id: 'faq_08',
      category: FaqCategory.jobsAndGoals,
      question: 'How do I filter saved jobs and remote opportunities?',
      answer:
          'Use the Matched Opportunities screen to search by keyword, tap the bookmark icon to view saved listings only, or open the filter sheet to narrow by workplace type and minimum match score.',
      keywords: ['jobs', 'filter', 'remote', 'bookmark', 'saved'],
    ),
    FaqItem(
      id: 'faq_09',
      category: FaqCategory.jobsAndGoals,
      question: 'How do I track job application stages and interview notes?',
      answer:
          'Open Application Tracker to filter applications by status (Applied, Under Review, Interviewing, Offer, Rejected) and add private notes or round feedback on each card.',
      keywords: ['applications', 'tracker', 'notes', 'status'],
    ),
    FaqItem(
      id: 'faq_10',
      category: FaqCategory.jobsAndGoals,
      question: 'How are career goal progress bars updated?',
      answer:
          'Each career goal calculates completion automatically based on the ratio of checked milestones inside its expandable checklist.',
      keywords: ['goals', 'milestones', 'progress', 'checklist'],
    ),
    FaqItem(
      id: 'faq_11',
      category: FaqCategory.analytics,
      question: 'What metrics appear in Career Analytics & Intelligence?',
      answer:
          'The analytics view summarizes Career Health, Profile Completeness, Market Competitiveness, Salary Percentile, Skill Demand bars, Salary Benchmarks, and your Application Funnel.',
      keywords: ['analytics', 'salary', 'funnel', 'demand'],
    ),
    FaqItem(
      id: 'faq_12',
      category: FaqCategory.analytics,
      question: 'Can I view salary benchmarks in different currencies?',
      answer:
          'Yes. Change your display currency in Settings & Preferences, and CareerAI includes built-in currency conversion utilities for USD, EUR, GBP, INR, CAD, and SGD.',
      keywords: ['currency', 'usd', 'inr', 'eur', 'salary'],
    ),
    FaqItem(
      id: 'faq_13',
      category: FaqCategory.accountAndPrivacy,
      question: 'Where are my authentication tokens stored on device?',
      answer:
          'Session tokens are stored using flutter_secure_storage, which leverages the platform Keychain on iOS and EncryptedSharedPreferences/Keystore on Android.',
      keywords: ['security', 'jwt', 'token', 'storage'],
    ),
    FaqItem(
      id: 'faq_14',
      category: FaqCategory.accountAndPrivacy,
      question: 'Can I control who sees my portfolio and salary expectations?',
      answer:
          'Yes. Open Settings & Preferences → Privacy & Data to toggle profile visibility between Private, Recruiters Only, or Public Link, and control salary visibility.',
      keywords: ['privacy', 'visibility', 'salary', 'data'],
    ),
    FaqItem(
      id: 'faq_15',
      category: FaqCategory.accountAndPrivacy,
      question: 'How do I reset all app preferences back to default?',
      answer:
          'Tap Reset in the top-right corner of the Settings & Preferences screen and confirm in the dialog to restore all defaults immediately.',
      keywords: ['reset', 'settings', 'default'],
    ),
  ];

  /// Returns FAQs filtered by optional [category] and search [query].
  static List<FaqItem> filter({
    FaqCategory? category,
    String query = '',
  }) {
    return items.where((item) {
      final matchesCategory = category == null || item.category == category;
      return matchesCategory && item.matchesQuery(query);
    }).toList();
  }
}

