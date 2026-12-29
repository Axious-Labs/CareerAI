import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/app_settings_model.dart';

/// Supported display currencies for salary benchmarks and job listings.
const List<String> kSupportedSettingsCurrencies = [
  'USD',
  'EUR',
  'GBP',
  'INR',
  'CAD',
  'SGD',
];

/// Supported interface language labels.
const List<String> kSupportedSettingsLanguages = [
  'English',
  'Hindi',
  'Spanish',
  'French',
  'German',
];

/// Riverpod state notifier managing local application preferences.
class SettingsNotifier extends StateNotifier<AppSettings> {
  SettingsNotifier([AppSettings? initial]) : super(initial ?? const AppSettings());

  void setThemeOption(AppThemeOption option) {
    state = state.copyWith(themeOption: option);
  }

  void setDefaultInterviewLevel(DefaultInterviewLevel level) {
    state = state.copyWith(defaultInterviewLevel: level);
  }

  void setPreferredCurrency(String currency) {
    state = state.copyWith(preferredCurrency: currency.toUpperCase());
  }

  void setPreferredLanguage(String language) {
    state = state.copyWith(preferredLanguage: language);
  }

  void setCompactCards(bool value) {
    state = state.copyWith(compactCards: value);
  }

  void setHapticFeedback(bool value) {
    state = state.copyWith(hapticFeedback: value);
  }

  void setAutoSaveDrafts(bool value) {
    state = state.copyWith(autoSaveDrafts: value);
  }

  void setJobMatchAlerts(bool value) {
    state = state.copyWith(
      notifications: state.notifications.copyWith(jobMatchAlerts: value),
    );
  }

  void setInterviewReminders(bool value) {
    state = state.copyWith(
      notifications: state.notifications.copyWith(interviewReminders: value),
    );
  }

  void setGoalDeadlineAlerts(bool value) {
    state = state.copyWith(
      notifications: state.notifications.copyWith(goalDeadlineAlerts: value),
    );
  }

  void setResumeAiUpdates(bool value) {
    state = state.copyWith(
      notifications: state.notifications.copyWith(resumeAiUpdates: value),
    );
  }

  void setWeeklySummaryEnabled(bool value) {
    state = state.copyWith(
      notifications: state.notifications.copyWith(weeklySummaryEnabled: value),
    );
  }

  void setDigestFrequency(DigestFrequency frequency) {
    state = state.copyWith(
      notifications: state.notifications.copyWith(digestFrequency: frequency),
    );
  }

  void setProfileVisibility(ProfileVisibility visibility) {
    state = state.copyWith(
      privacy: state.privacy.copyWith(profileVisibility: visibility),
    );
  }

  void setShareAnonymousAnalytics(bool value) {
    state = state.copyWith(
      privacy: state.privacy.copyWith(shareAnonymousAnalytics: value),
    );
  }

  void setShowSalaryExpectations(bool value) {
    state = state.copyWith(
      privacy: state.privacy.copyWith(showSalaryExpectations: value),
    );
  }

  void setAllowAiPersonalization(bool value) {
    state = state.copyWith(
      privacy: state.privacy.copyWith(allowAiPersonalization: value),
    );
  }

  void resetToDefaults() {
    state = const AppSettings();
  }
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, AppSettings>(
  (ref) => SettingsNotifier(),
);

final enabledNotificationCountProvider = Provider<int>((ref) {
  final settings = ref.watch(settingsProvider);
  return settings.notifications.enabledCount;
});

