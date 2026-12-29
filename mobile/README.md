# CareerAI Mobile (Flutter)

Cross-platform mobile application for **CareerAI by Axious Labs**, built with **Flutter 3.27.x**, **Riverpod 2.x**, **GoRouter**, and **Dio**.

> **Status:** `v1.0.0+1` — Flutter mobile track feature-complete with offline fallbacks, shared UI kit, utilities, extensions, and automated unit/widget test suites.

---

## Completed Modules

| Module | Route | Summary |
| --- | --- | --- |
| Auth & Splash | `/`, `/login`, `/register` | Branded splash transition, login, and registration forms with validation |
| Onboarding | `/onboarding` | Guided 4-slide walkthrough carousel with progress indicator |
| Career Dashboard | `/dashboard` | Readiness gauge, skill bars, daily plan, and quick-action navigation |
| Resume Intelligence | `/resume` | Resume upload flow, ATS compatibility scorecards, and extracted skill chips |
| Skills & Roadmaps | `/skills` | Competency matrix, skill gap analysis, and interactive weekly timeline |
| Matched Jobs | `/jobs` | Searchable listings, bookmarking, and multi-criteria filter sheet |
| Application Tracker | `/applications` | Status filter chips, interview rounds, and editable candidate notes |
| AI Career Assistant | `/ai-chat` | Conversational chat assistant with quick replies and history reset |
| Mock Interview Prep | `/interview-prep` | Multi-role mock interview practice with Junior/Mid/Senior tracks and scoring |
| Career Goals | `/goals` | Goal cards, priority badges, milestone checklists, and creation dialog |
| Market Analytics | `/analytics` | KPI metrics, skill demand bars, salary benchmarks, and application funnel |
| Notifications Center | `/notifications` | Category filters, read/unread state, and swipe-to-dismiss alerts |
| Career Profile | `/profile` | Tabbed profile (Overview, Projects, Certificates) and edit dialog |
| Settings & Preferences | `/settings` | Theme, currency, language, interview defaults, notifications, and privacy |
| Career Guides & Playbooks | `/career-tips` | Searchable Flutter, resume, interview, system design, and job-search guides |
| Help Center & FAQ | `/help` | Searchable categorized FAQ catalog with expandable articles |
| About CareerAI | `/about` | Release summary showcasing completed Flutter modules |

---

## Core Architecture

```text
mobile/
├── lib/
│   ├── main.dart                  # ProviderScope + CareerAIApp entry point
│   ├── core/
│   │   ├── constants/             # API endpoints, colors, text styles, UI tokens
│   │   ├── extensions/            # String, DateTime, List, and num extensions
│   │   ├── network/               # Singleton Dio API client + secure token storage
│   │   ├── router/                # Centralized GoRouter route registry
│   │   ├── theme/                 # Dark Material 3 theme definition
│   │   ├── utils/                 # Formatters, validators, sanitizer, currency, pagination
│   │   └── widgets/               # Shared UI kit (empty/error/loading states, dialogs, pills)
│   └── features/                  # Feature-first modules (models, services, presentation)
└── test/                          # Comprehensive unit, catalog, helper, and widget tests
```

---

## Getting Started

```bash
cd mobile
flutter pub get
flutter analyze
flutter test
flutter run
```

---

## CI Verification

Every pull request runs the **Mobile CI (Flutter)** workflow (`.github/workflows/ci.yml`):
1. `flutter pub get`
2. `flutter analyze`
3. `flutter test`

All services provide clean offline fallback data, and widget tests override Riverpod providers with deterministic mocks so CI runs cleanly with zero network dependencies.

