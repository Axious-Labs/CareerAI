import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/ui_constants.dart';
import '../../../core/widgets/app_section_header.dart';
import '../../../core/widgets/app_status_pill.dart';

/// Metadata entry summarizing one completed Flutter module in CareerAI v1.0.0.
@immutable
class AppModuleSummary {
  final String name;
  final String description;
  final IconData icon;
  final String status;

  const AppModuleSummary({
    required this.name,
    required this.description,
    required this.icon,
    this.status = 'Completed',
  });
}

/// Overview screen highlighting the completed CareerAI Flutter mobile release.
class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  static const List<AppModuleSummary> completedModules = [
    AppModuleSummary(
      name: 'Authentication & Onboarding',
      description: 'Splash, Login, Register, and guided onboarding carousel.',
      icon: Icons.lock_outline,
    ),
    AppModuleSummary(
      name: 'Career Dashboard',
      description: 'Readiness gauge, skill progress, daily plan, and quick actions.',
      icon: Icons.rocket_launch_outlined,
    ),
    AppModuleSummary(
      name: 'Resume Intelligence',
      description: 'Upload banner, ATS compatibility scorecards, and skill chips.',
      icon: Icons.description_outlined,
    ),
    AppModuleSummary(
      name: 'Skills & Learning Roadmap',
      description: 'Competency list, gap matrix, and interactive milestone timeline.',
      icon: Icons.school_outlined,
    ),
    AppModuleSummary(
      name: 'Jobs & Application Tracker',
      description: 'Matched listings, filters, bookmarks, notes, and stage tracking.',
      icon: Icons.work_outline,
    ),
    AppModuleSummary(
      name: 'AI Chat & Mock Interviews',
      description: 'Domain assistant chat and multi-role mock interview practice.',
      icon: Icons.psychology,
    ),
    AppModuleSummary(
      name: 'Goals, Analytics & Alerts',
      description: 'Milestone goals, salary benchmarks, funnel metrics, and notifications.',
      icon: Icons.analytics_outlined,
    ),
    AppModuleSummary(
      name: 'Profile, Settings & Help',
      description: 'Portfolio showcase, preferences, FAQ center, and shared UI kit.',
      icon: Icons.settings,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('About CareerAI'),
      ),
      body: SingleChildScrollView(
        padding: UIConstants.screenPaddingLarge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: UIConstants.dialogPadding,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
                border: Border.all(color: AppColors.accent.withValues(alpha: 0.35)),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(UIConstants.spacing16),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.auto_awesome,
                      size: UIConstants.iconSizeLarge,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  const Text('CareerAI Mobile', style: AppTextStyles.h2),
                  const SizedBox(height: UIConstants.spacing4),
                  const Text(
                    'Version 1.0.0+1 • Developed by Axious Labs',
                    style: AppTextStyles.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  const AppStatusPill(
                    label: 'Flutter Release Ready',
                    color: AppColors.success,
                    icon: Icons.verified_outlined,
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),
            const AppSectionHeader(
              title: 'Completed Flutter Modules',
              subtitle: 'All planned mobile screens, services, utilities & tests',
            ),
            const SizedBox(height: UIConstants.spacing12),
            ...completedModules.map(
              (module) => Container(
                margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
                padding: UIConstants.cardPadding,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(UIConstants.spacing8),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
                      ),
                      child: Icon(module.icon, color: AppColors.accent),
                    ),
                    const SizedBox(width: UIConstants.spacing12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            module.name,
                            style: AppTextStyles.bodyLarge.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: UIConstants.spacing2),
                          Text(module.description, style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                    const SizedBox(width: UIConstants.spacing8),
                    AppStatusPill(
                      label: module.status,
                      color: AppColors.success,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

