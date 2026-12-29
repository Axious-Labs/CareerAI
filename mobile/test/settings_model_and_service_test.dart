import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careerai_mobile/features/settings/models/app_settings_model.dart';
import 'package:careerai_mobile/features/settings/services/settings_service.dart';

void main() {
  group('Settings Models & Enums Tests', () {
    test('AppThemeOption parses strings and exposes display labels', () {
      expect(AppThemeOption.fromString('dark'), AppThemeOption.dark);
      expect(AppThemeOption.fromString('system'), AppThemeOption.system);
      expect(AppThemeOption.fromString('high_contrast'), AppThemeOption.highContrast);
      expect(AppThemeOption.fromString('unknown'), AppThemeOption.dark);
      expect(AppThemeOption.dark.label, 'Dark (Default)');
      expect(AppThemeOption.system.label, 'Follow System');
    });

    test('DigestFrequency parses values and provides labels', () {
      expect(DigestFrequency.fromString('daily'), DigestFrequency.daily);
      expect(DigestFrequency.fromString('weekly'), DigestFrequency.weekly);
      expect(DigestFrequency.fromString('bi-weekly'), DigestFrequency.biweekly);
      expect(DigestFrequency.fromString('never'), DigestFrequency.never);
      expect(DigestFrequency.fromString(null), DigestFrequency.weekly);
      expect(DigestFrequency.biweekly.label, 'Bi-weekly');
    });

    test('DefaultInterviewLevel and ProfileVisibility parse cleanly', () {
      expect(DefaultInterviewLevel.fromString('junior'), DefaultInterviewLevel.junior);
      expect(DefaultInterviewLevel.fromString('mid'), DefaultInterviewLevel.mid);
      expect(DefaultInterviewLevel.fromString('senior'), DefaultInterviewLevel.senior);
      expect(DefaultInterviewLevel.senior.label, 'Senior');

      expect(ProfileVisibility.fromString('private_only'), ProfileVisibility.privateOnly);
      expect(ProfileVisibility.fromString('recruitersOnly'), ProfileVisibility.recruitersOnly);
      expect(ProfileVisibility.fromString('publicLink'), ProfileVisibility.publicLink);
      expect(ProfileVisibility.recruitersOnly.label, 'Recruiters Only');
    });

    test('NotificationPreferences calculates enabledCount and round-trips JSON', () {
      const prefs = NotificationPreferences(
        jobMatchAlerts: true,
        interviewReminders: false,
        goalDeadlineAlerts: true,
        resumeAiUpdates: false,
        weeklySummaryEnabled: true,
        digestFrequency: DigestFrequency.daily,
      );

      expect(prefs.enabledCount, 3);
      final json = prefs.toJson();
      final parsed = NotificationPreferences.fromJson(json);

      expect(parsed.jobMatchAlerts, isTrue);
      expect(parsed.interviewReminders, isFalse);
      expect(parsed.digestFrequency, DigestFrequency.daily);
    });

    test('PrivacyPreferences round-trips JSON and supports copyWith', () {
      const prefs = PrivacyPreferences(
        profileVisibility: ProfileVisibility.publicLink,
        shareAnonymousAnalytics: false,
        showSalaryExpectations: true,
        allowAiPersonalization: true,
      );

      final updated = prefs.copyWith(showSalaryExpectations: false);
      expect(updated.showSalaryExpectations, isFalse);
      expect(updated.profileVisibility, ProfileVisibility.publicLink);

      final parsed = PrivacyPreferences.fromJson(prefs.toJson());
      expect(parsed.profileVisibility, ProfileVisibility.publicLink);
      expect(parsed.shareAnonymousAnalytics, isFalse);
    });

    test('AppSettings serializes nested sections and falls back gracefully', () {
      const settings = AppSettings(
        themeOption: AppThemeOption.highContrast,
        defaultInterviewLevel: DefaultInterviewLevel.senior,
        preferredCurrency: 'INR',
        preferredLanguage: 'Hindi',
        compactCards: true,
      );

      final parsed = AppSettings.fromJson(settings.toJson());
      expect(parsed.themeOption, AppThemeOption.highContrast);
      expect(parsed.defaultInterviewLevel, DefaultInterviewLevel.senior);
      expect(parsed.preferredCurrency, 'INR');
      expect(parsed.preferredLanguage, 'Hindi');
      expect(parsed.compactCards, isTrue);

      final fallback = AppSettings.fromJson(const {});
      expect(fallback.preferredCurrency, 'USD');
      expect(fallback.preferredLanguage, 'English');
    });
  });

  group('SettingsNotifier & Providers Tests', () {
    test('SettingsNotifier updates every preference and resets to defaults', () {
      final notifier = SettingsNotifier();

      notifier.setThemeOption(AppThemeOption.system);
      notifier.setDefaultInterviewLevel(DefaultInterviewLevel.senior);
      notifier.setPreferredCurrency('eur');
      notifier.setPreferredLanguage('French');
      notifier.setCompactCards(true);
      notifier.setHapticFeedback(false);
      notifier.setAutoSaveDrafts(false);
      notifier.setJobMatchAlerts(false);
      notifier.setInterviewReminders(false);
      notifier.setGoalDeadlineAlerts(false);
      notifier.setResumeAiUpdates(false);
      notifier.setWeeklySummaryEnabled(false);
      notifier.setDigestFrequency(DigestFrequency.never);
      notifier.setProfileVisibility(ProfileVisibility.privateOnly);
      notifier.setShareAnonymousAnalytics(false);
      notifier.setShowSalaryExpectations(true);
      notifier.setAllowAiPersonalization(false);

      expect(notifier.state.themeOption, AppThemeOption.system);
      expect(notifier.state.defaultInterviewLevel, DefaultInterviewLevel.senior);
      expect(notifier.state.preferredCurrency, 'EUR');
      expect(notifier.state.preferredLanguage, 'French');
      expect(notifier.state.compactCards, isTrue);
      expect(notifier.state.notifications.enabledCount, 0);
      expect(notifier.state.privacy.profileVisibility, ProfileVisibility.privateOnly);
      expect(notifier.state.privacy.showSalaryExpectations, isTrue);

      notifier.resetToDefaults();
      expect(notifier.state.themeOption, AppThemeOption.dark);
      expect(notifier.state.preferredCurrency, 'USD');
      expect(notifier.state.notifications.enabledCount, 5);
    });

    test('enabledNotificationCountProvider reflects updates reactively', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(enabledNotificationCountProvider), 5);
      container.read(settingsProvider.notifier).setJobMatchAlerts(false);
      expect(container.read(enabledNotificationCountProvider), 4);
    });
  });
}

