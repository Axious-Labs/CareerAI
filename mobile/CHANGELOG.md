# Changelog

All notable changes to the **CareerAI Mobile (Flutter)** application are documented in this file.

## [1.0.0+1] - 2026-12-29

### Added
- **Core Extensions Library** (`lib/core/extensions/`): Added `String`, `DateTime`, `List`, and `num`/`int` extension helpers with barrel export.
- **Reusable Core UI Kit** (`lib/core/widgets/`): Added `AppEmptyState`, `AppErrorState`, `AppLoadingOverlay`, `AppSectionHeader`, `AppStatBadge`, `AppStatusPill`, `AppSearchBar`, and `AppConfirmationDialog`.
- **Settings & Preferences Feature** (`lib/features/settings/`): Added settings models, enums, Riverpod `SettingsNotifier`, reusable settings tiles/cards, and `SettingsScreen`.
- **Onboarding Walkthrough** (`lib/features/onboarding/`): Added slide models, content catalog, animated page indicator, and `OnboardingScreen`.
- **Help Center, FAQ & About Screens** (`lib/features/help/`): Added searchable FAQ catalog (`FaqContent`), `FaqExpansionCard`, `HelpCenterScreen`, and `AboutAppScreen` showcasing completed modules.
- **Career Guides & Playbooks** (`lib/features/career_tips/`): Added curated Flutter, resume, interview, system design, career growth, and job-search guides with checklist playbooks.
- **Routing**: Registered `/settings`, `/onboarding`, `/help`, `/about`, and `/career-tips` in `AppRouter`.
- **Documentation**: Added comprehensive `mobile/README.md` and `mobile/CHANGELOG.md` marking the Flutter track complete for `v1.0.0+1`.
- **Tests**: Added full unit and widget test suites covering all new extensions, UI kit widgets, settings, onboarding, FAQ, career guides, and release screens.

