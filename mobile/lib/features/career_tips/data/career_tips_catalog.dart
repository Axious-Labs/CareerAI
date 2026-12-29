import '../models/career_tip_model.dart';

/// Curated offline library of Flutter, AI, interview, and job-search career tips.
class CareerTipsCatalog {
  CareerTipsCatalog._();

  static const List<CareerTip> tips = [
    CareerTip(
      id: 'tip_flutter_01',
      title: 'Minimize Unnecessary Widget Rebuilds',
      summary:
          'Use const constructors, keep state scoped tightly, and prefer Riverpod select() to avoid repainting large trees.',
      category: TipCategory.flutter,
      level: TipLevel.intermediate,
      readTimeMinutes: 4,
      actionSteps: [
        'Mark static leaf widgets and EdgeInsets as const',
        'Split large build methods into focused StatelessWidget classes',
        'Watch only required fields with ref.watch(provider.select(...))',
      ],
    ),
    CareerTip(
      id: 'tip_flutter_02',
      title: 'Write Offline-Safe Widget Tests',
      summary:
          'Override Riverpod service providers with lightweight fake implementations so CI test suites run reliably without network access.',
      category: TipCategory.flutter,
      level: TipLevel.beginner,
      readTimeMinutes: 3,
      actionSteps: [
        'Inject repository and service dependencies via providers',
        'Override providers inside ProviderScope for widget tests',
        'Use deterministic test data instead of DateTime.now() assertions',
      ],
    ),
    CareerTip(
      id: 'tip_flutter_03',
      title: 'Master Clean Feature-First Folder Structure',
      summary:
          'Organize Flutter apps by feature (models, services, presentation, widgets) so teams can ship in parallel with minimal merge conflicts.',
      category: TipCategory.flutter,
      level: TipLevel.beginner,
      readTimeMinutes: 3,
      actionSteps: [
        'Place shared colors, themes, and extensions inside core/',
        'Keep reusable dumb widgets isolated inside presentation/widgets/',
        'Maintain matching unit test files under test/',
      ],
    ),
    CareerTip(
      id: 'tip_resume_01',
      title: 'Quantify Engineering Impact on Every Bullet',
      summary:
          'Pair technical actions with clear metrics such as latency reductions, test coverage gains, crash-free rates, or release velocity.',
      category: TipCategory.resume,
      level: TipLevel.beginner,
      readTimeMinutes: 3,
      actionSteps: [
        'Start each bullet with a strong engineering action verb',
        'Include the stack used and the measurable outcome',
        'Limit each bullet point to two crisp lines',
      ],
    ),
    CareerTip(
      id: 'tip_resume_02',
      title: 'Pass Automated ATS Screening Cleanly',
      summary:
          'Use standard section names, avoid complex multi-column tables, and mirror exact role skills naturally inside experience bullets.',
      category: TipCategory.resume,
      level: TipLevel.beginner,
      readTimeMinutes: 2,
      actionSteps: [
        'Export resumes as selectable text PDF files',
        'Use clear headers: Summary, Experience, Projects, Skills, Education',
        'Align key frameworks with the target job description',
      ],
    ),
    CareerTip(
      id: 'tip_interview_01',
      title: 'Structure Behavioral Answers with STAR',
      summary:
          'Keep answers focused and easy to follow by separating Situation, Task, Action, and Result with concise time allocation.',
      category: TipCategory.interviews,
      level: TipLevel.beginner,
      readTimeMinutes: 3,
      actionSteps: [
        'Spend 20% on context and task constraints',
        'Spend 60% detailing your specific engineering decisions',
        'Close with measurable impact and lessons learned',
      ],
    ),
    CareerTip(
      id: 'tip_interview_02',
      title: 'Think Aloud During Live Coding Rounds',
      summary:
          'Clarify requirements, discuss time/space complexity early, and verify edge cases before wrapping up your solution.',
      category: TipCategory.interviews,
      level: TipLevel.intermediate,
      readTimeMinutes: 4,
      actionSteps: [
        'Restate constraints and test assumptions with an example',
        'Outline a working brute-force approach before optimizing',
        'Walk through empty, single-element, and boundary inputs',
      ],
    ),
    CareerTip(
      id: 'tip_sys_01',
      title: 'Design Resilient Mobile Networking Layers',
      summary:
          'Combine timeouts, retry backoff, token refresh interceptors, and cached fallback responses for dependable mobile UX.',
      category: TipCategory.systemDesign,
      level: TipLevel.advanced,
      readTimeMinutes: 5,
      actionSteps: [
        'Centralize HTTP configuration in a single API client',
        'Store auth tokens in secure platform storage',
        'Surface clear retry actions on recoverable errors',
      ],
    ),
    CareerTip(
      id: 'tip_sys_02',
      title: 'Plan Caching and Pagination Upfront',
      summary:
          'Paginate large feeds, debounce search queries, and cache read-heavy datasets to keep frame times smooth and battery usage low.',
      category: TipCategory.systemDesign,
      level: TipLevel.advanced,
      readTimeMinutes: 5,
      actionSteps: [
        'Choose explicit page sizes tailored to viewport density',
        'Debounce remote search requests by 250-400 ms',
        'Invalidate cached views cleanly on user mutations',
      ],
    ),
    CareerTip(
      id: 'tip_growth_01',
      title: 'Build a Strong Public GitHub Portfolio',
      summary:
          'Consistent small pull requests, readable READMEs, passing CI badges, and clean commit messages make recruiters trust your craft.',
      category: TipCategory.careerGrowth,
      level: TipLevel.beginner,
      readTimeMinutes: 3,
      actionSteps: [
        'Document setup steps, architecture, and screenshots in README.md',
        'Use conventional commit prefixes (feat, fix, docs, test)',
        'Keep CI pipelines green before requesting reviews',
      ],
    ),
    CareerTip(
      id: 'tip_job_01',
      title: 'Run a Focused Weekly Application Pipeline',
      summary:
          'Balance tailored high-match applications with mock interviews, networking outreach, and structured note-taking after every call.',
      category: TipCategory.jobSearch,
      level: TipLevel.intermediate,
      readTimeMinutes: 3,
      actionSteps: [
        'Prioritize roles with 80%+ skill match scores',
        'Log interviewer notes immediately after each round',
        'Review conversion ratios weekly inside Career Analytics',
      ],
    ),
    CareerTip(
      id: 'tip_job_02',
      title: 'Follow Up Thoughtfully After Interviews',
      summary:
          'Send a concise follow-up referencing one concrete technical topic discussed during the session to stand out professionally.',
      category: TipCategory.jobSearch,
      level: TipLevel.beginner,
      readTimeMinutes: 2,
      actionSteps: [
        'Send follow-up within 24 hours of the interview',
        'Reference a specific project or problem explored',
        'Reconfirm enthusiasm for the role and next steps',
      ],
    ),
  ];

  static const List<CareerPlaybook> playbooks = [
    CareerPlaybook(
      id: 'pb_flutter_launch',
      title: 'Flutter Portfolio Release Checklist',
      description: 'Verify code quality, tests, and documentation before shipping a mobile release.',
      category: TipCategory.flutter,
      checklist: [
        CareerChecklistItem(id: 'chk_1', label: 'Run flutter analyze with zero errors', isCompleted: true),
        CareerChecklistItem(id: 'chk_2', label: 'Ensure all unit and widget tests pass offline', isCompleted: true),
        CareerChecklistItem(id: 'chk_3', label: 'Confirm responsive layouts without overflows', isCompleted: true),
        CareerChecklistItem(id: 'chk_4', label: 'Update README.md and CHANGELOG.md for v1.0.0', isCompleted: true),
      ],
    ),
    CareerPlaybook(
      id: 'pb_interview_week',
      title: 'Technical Interview Prep Week',
      description: 'Structured 4-step readiness checklist ahead of Flutter or AI engineering rounds.',
      category: TipCategory.interviews,
      checklist: [
        CareerChecklistItem(id: 'chk_5', label: 'Refresh Dart async/await, isolates, and state management'),
        CareerChecklistItem(id: 'chk_6', label: 'Complete two mock interview sessions in CareerAI'),
        CareerChecklistItem(id: 'chk_7', label: 'Prepare 3 quantified STAR stories from recent projects'),
        CareerChecklistItem(id: 'chk_8', label: 'Draft thoughtful architecture questions for the hiring team'),
      ],
    ),
  ];

  /// Filters tips by optional [category] and search [query].
  static List<CareerTip> filterTips({
    TipCategory? category,
    String query = '',
  }) {
    final normalized = query.trim().toLowerCase();
    return tips.where((tip) {
      final matchesCategory = category == null || tip.category == category;
      if (!matchesCategory) return false;
      if (normalized.isEmpty) return true;
      return tip.title.toLowerCase().contains(normalized) ||
          tip.summary.toLowerCase().contains(normalized) ||
          tip.category.label.toLowerCase().contains(normalized);
    }).toList();
  }
}

