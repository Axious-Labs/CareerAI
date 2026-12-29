import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/ui_constants.dart';
import '../../../core/widgets/app_confirmation_dialog.dart';
import '../models/app_settings_model.dart';
import '../services/settings_service.dart';
import 'widgets/settings_info_tile.dart';
import 'widgets/settings_section_card.dart';
import 'widgets/settings_toggle_tile.dart';

/// Complete settings & preferences screen for CareerAI mobile users.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final activeAlertsCount = ref.watch(enabledNotificationCountProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Settings & Preferences'),
        actions: [
          TextButton(
            onPressed: () async {
              final confirmed = await AppConfirmationDialog.show(
                context,
                title: 'Reset Settings',
                message: 'Restore all CareerAI preferences back to their default values?',
                confirmLabel: 'Reset',
                isDestructive: true,
              );
              if (confirmed) {
                notifier.resetToDefaults();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Settings restored to defaults'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                }
              }
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.accentLight),
            child: const Text('Reset'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: UIConstants.screenPaddingLarge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: UIConstants.cardPadding,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
                border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(UIConstants.spacing12),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                    ),
                    child: const Icon(Icons.tune, color: AppColors.accent),
                  ),
                  const SizedBox(width: UIConstants.spacing12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('CareerAI Mobile v1.0.0', style: AppTextStyles.h3),
                        const SizedBox(height: UIConstants.spacing2),
                        Text(
                          '$activeAlertsCount active alert channels • ${settings.preferredCurrency} • ${settings.defaultInterviewLevel.label}',
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            SettingsSectionCard(
              title: 'Appearance & Experience',
              icon: Icons.dark_mode_outlined,
              children: [
                SettingsInfoTile(
                  icon: Icons.dark_mode_outlined,
                  title: 'Theme Mode',
                  subtitle: 'Choose your preferred dark palette',
                  trailingValue: settings.themeOption.label,
                  onTap: () => _cycleTheme(settings.themeOption, notifier),
                ),
                SettingsToggleTile(
                  icon: Icons.bolt,
                  title: 'Compact Cards',
                  subtitle: 'Show denser job and goal cards across feeds',
                  value: settings.compactCards,
                  onChanged: notifier.setCompactCards,
                ),
                SettingsToggleTile(
                  icon: Icons.tune,
                  title: 'Haptic Feedback',
                  subtitle: 'Subtle tactile feedback on actions and toggles',
                  value: settings.hapticFeedback,
                  onChanged: notifier.setHapticFeedback,
                ),
                SettingsToggleTile(
                  icon: Icons.description_outlined,
                  title: 'Auto-Save Drafts',
                  subtitle: 'Automatically save interview answers while typing',
                  value: settings.autoSaveDrafts,
                  onChanged: notifier.setAutoSaveDrafts,
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing24),

            SettingsSectionCard(
              title: 'Career & Interview Defaults',
              icon: Icons.psychology,
              children: [
                SettingsInfoTile(
                  icon: Icons.psychology,
                  title: 'Default Interview Level',
                  subtitle: 'Pre-selected level for mock interview sessions',
                  trailingValue: settings.defaultInterviewLevel.label,
                  onTap: () => _cycleInterviewLevel(
                    settings.defaultInterviewLevel,
                    notifier,
                  ),
                ),
                SettingsInfoTile(
                  icon: Icons.analytics_outlined,
                  title: 'Display Currency',
                  subtitle: 'Used for salary benchmarks and filters',
                  trailingValue: settings.preferredCurrency,
                  onTap: () => _cycleCurrency(settings.preferredCurrency, notifier),
                ),
                SettingsInfoTile(
                  icon: Icons.language,
                  title: 'Language',
                  subtitle: 'Interface language preference',
                  trailingValue: settings.preferredLanguage,
                  onTap: () => _cycleLanguage(settings.preferredLanguage, notifier),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing24),

            SettingsSectionCard(
              title: 'Notifications & Alerts',
              icon: Icons.notifications_outlined,
              children: [
                SettingsToggleTile(
                  icon: Icons.work_outline,
                  title: 'Job Match Alerts',
                  subtitle: 'Get notified for high-match job opportunities',
                  value: settings.notifications.jobMatchAlerts,
                  onChanged: notifier.setJobMatchAlerts,
                ),
                SettingsToggleTile(
                  icon: Icons.psychology,
                  title: 'Interview Reminders',
                  subtitle: 'Reminders ahead of upcoming mock sessions',
                  value: settings.notifications.interviewReminders,
                  onChanged: notifier.setInterviewReminders,
                ),
                SettingsToggleTile(
                  icon: Icons.flag_outlined,
                  title: 'Goal Deadlines',
                  subtitle: 'Alerts for upcoming roadmap milestones',
                  value: settings.notifications.goalDeadlineAlerts,
                  onChanged: notifier.setGoalDeadlineAlerts,
                ),
                SettingsToggleTile(
                  icon: Icons.auto_awesome,
                  title: 'Resume AI Updates',
                  subtitle: 'Notifications when ATS scoring finishes',
                  value: settings.notifications.resumeAiUpdates,
                  onChanged: notifier.setResumeAiUpdates,
                ),
                SettingsInfoTile(
                  icon: Icons.email_outlined,
                  title: 'Digest Frequency',
                  subtitle: 'How often career summaries are prepared',
                  trailingValue: settings.notifications.digestFrequency.label,
                  onTap: () => _cycleDigestFrequency(
                    settings.notifications.digestFrequency,
                    notifier,
                  ),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing24),

            SettingsSectionCard(
              title: 'Privacy & Data',
              icon: Icons.privacy_tip_outlined,
              children: [
                SettingsInfoTile(
                  icon: Icons.security,
                  title: 'Profile Visibility',
                  subtitle: 'Control who can view your portfolio',
                  trailingValue: settings.privacy.profileVisibility.label,
                  onTap: () => _cycleVisibility(
                    settings.privacy.profileVisibility,
                    notifier,
                  ),
                ),
                SettingsToggleTile(
                  icon: Icons.auto_awesome,
                  title: 'AI Personalization',
                  subtitle: 'Tailor recommendations from your skill profile',
                  value: settings.privacy.allowAiPersonalization,
                  onChanged: notifier.setAllowAiPersonalization,
                ),
                SettingsToggleTile(
                  icon: Icons.analytics_outlined,
                  title: 'Anonymous Analytics',
                  subtitle: 'Help Axious Labs improve mobile stability',
                  value: settings.privacy.shareAnonymousAnalytics,
                  onChanged: notifier.setShareAnonymousAnalytics,
                ),
                SettingsToggleTile(
                  icon: Icons.lock_outline,
                  title: 'Show Salary Expectations',
                  subtitle: 'Display salary range on shared profile views',
                  value: settings.privacy.showSalaryExpectations,
                  onChanged: notifier.setShowSalaryExpectations,
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing24),

            const SettingsSectionCard(
              title: 'About & Support',
              icon: Icons.info_outline,
              children: [
                SettingsInfoTile(
                  icon: Icons.verified_outlined,
                  title: 'Release Version',
                  subtitle: 'Production build ready for QA & store rollout',
                  trailingValue: '1.0.0+1',
                ),
                SettingsInfoTile(
                  icon: Icons.code,
                  title: 'Built By',
                  subtitle: 'Axious Labs Flutter Engineering',
                  trailingValue: 'Flutter 3.27',
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing32),
          ],
        ),
      ),
    );
  }

  void _cycleTheme(AppThemeOption current, SettingsNotifier notifier) {
    const values = AppThemeOption.values;
    final nextIndex = (values.indexOf(current) + 1) % values.length;
    notifier.setThemeOption(values[nextIndex]);
  }

  void _cycleInterviewLevel(
    DefaultInterviewLevel current,
    SettingsNotifier notifier,
  ) {
    const values = DefaultInterviewLevel.values;
    final nextIndex = (values.indexOf(current) + 1) % values.length;
    notifier.setDefaultInterviewLevel(values[nextIndex]);
  }

  void _cycleDigestFrequency(
    DigestFrequency current,
    SettingsNotifier notifier,
  ) {
    const values = DigestFrequency.values;
    final nextIndex = (values.indexOf(current) + 1) % values.length;
    notifier.setDigestFrequency(values[nextIndex]);
  }

  void _cycleVisibility(ProfileVisibility current, SettingsNotifier notifier) {
    const values = ProfileVisibility.values;
    final nextIndex = (values.indexOf(current) + 1) % values.length;
    notifier.setProfileVisibility(values[nextIndex]);
  }

  void _cycleCurrency(String current, SettingsNotifier notifier) {
    final index = kSupportedSettingsCurrencies.indexOf(current);
    final nextIndex = (index + 1) % kSupportedSettingsCurrencies.length;
    notifier.setPreferredCurrency(kSupportedSettingsCurrencies[nextIndex]);
  }

  void _cycleLanguage(String current, SettingsNotifier notifier) {
    final index = kSupportedSettingsLanguages.indexOf(current);
    final nextIndex = (index + 1) % kSupportedSettingsLanguages.length;
    notifier.setPreferredLanguage(kSupportedSettingsLanguages[nextIndex]);
  }
}

