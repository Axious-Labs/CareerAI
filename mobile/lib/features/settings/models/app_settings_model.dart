import 'package:flutter/foundation.dart';

/// Preferred visual appearance theme for the CareerAI mobile app.
enum AppThemeOption {
  dark,
  system,
  highContrast;

  String get label {
    switch (this) {
      case AppThemeOption.dark:
        return 'Dark (Default)';
      case AppThemeOption.system:
        return 'Follow System';
      case AppThemeOption.highContrast:
        return 'High Contrast Dark';
    }
  }

  static AppThemeOption fromString(String? value) {
    if (value == null) return AppThemeOption.dark;
    final normalized = value.toLowerCase().replaceAll('_', '').replaceAll(' ', '');
    for (final option in AppThemeOption.values) {
      if (option.name.toLowerCase() == normalized) return option;
    }
    return AppThemeOption.dark;
  }
}

/// Frequency of email or in-app career intelligence digests.
enum DigestFrequency {
  daily,
  weekly,
  biweekly,
  never;

  String get label {
    switch (this) {
      case DigestFrequency.daily:
        return 'Daily';
      case DigestFrequency.weekly:
        return 'Weekly';
      case DigestFrequency.biweekly:
        return 'Bi-weekly';
      case DigestFrequency.never:
        return 'Off';
    }
  }

  static DigestFrequency fromString(String? value) {
    if (value == null) return DigestFrequency.weekly;
    final normalized = value.toLowerCase().replaceAll('-', '').replaceAll('_', '');
    for (final freq in DigestFrequency.values) {
      if (freq.name.toLowerCase() == normalized) return freq;
    }
    return DigestFrequency.weekly;
  }
}

/// Default difficulty level selected for mock technical interviews.
enum DefaultInterviewLevel {
  junior,
  mid,
  senior;

  String get label {
    switch (this) {
      case DefaultInterviewLevel.junior:
        return 'Junior';
      case DefaultInterviewLevel.mid:
        return 'Mid-Level';
      case DefaultInterviewLevel.senior:
        return 'Senior';
    }
  }

  static DefaultInterviewLevel fromString(String? value) {
    if (value == null) return DefaultInterviewLevel.mid;
    final normalized = value.toLowerCase().replaceAll('-', '').replaceAll(' ', '');
    for (final level in DefaultInterviewLevel.values) {
      if (level.name.toLowerCase() == normalized) return level;
    }
    return DefaultInterviewLevel.mid;
  }
}

/// Visibility setting for a candidate's CareerAI portfolio profile.
enum ProfileVisibility {
  privateOnly,
  recruitersOnly,
  publicLink;

  String get label {
    switch (this) {
      case ProfileVisibility.privateOnly:
        return 'Private';
      case ProfileVisibility.recruitersOnly:
        return 'Recruiters Only';
      case ProfileVisibility.publicLink:
        return 'Public Link';
    }
  }

  static ProfileVisibility fromString(String? value) {
    if (value == null) return ProfileVisibility.recruitersOnly;
    final normalized = value.toLowerCase().replaceAll('_', '').replaceAll(' ', '');
    for (final visibility in ProfileVisibility.values) {
      if (visibility.name.toLowerCase() == normalized) return visibility;
    }
    return ProfileVisibility.recruitersOnly;
  }
}

/// User notification delivery preferences.
@immutable
class NotificationPreferences {
  final bool jobMatchAlerts;
  final bool interviewReminders;
  final bool goalDeadlineAlerts;
  final bool resumeAiUpdates;
  final bool weeklySummaryEnabled;
  final DigestFrequency digestFrequency;

  const NotificationPreferences({
    this.jobMatchAlerts = true,
    this.interviewReminders = true,
    this.goalDeadlineAlerts = true,
    this.resumeAiUpdates = true,
    this.weeklySummaryEnabled = true,
    this.digestFrequency = DigestFrequency.weekly,
  });

  int get enabledCount {
    int count = 0;
    if (jobMatchAlerts) count++;
    if (interviewReminders) count++;
    if (goalDeadlineAlerts) count++;
    if (resumeAiUpdates) count++;
    if (weeklySummaryEnabled) count++;
    return count;
  }

  NotificationPreferences copyWith({
    bool? jobMatchAlerts,
    bool? interviewReminders,
    bool? goalDeadlineAlerts,
    bool? resumeAiUpdates,
    bool? weeklySummaryEnabled,
    DigestFrequency? digestFrequency,
  }) {
    return NotificationPreferences(
      jobMatchAlerts: jobMatchAlerts ?? this.jobMatchAlerts,
      interviewReminders: interviewReminders ?? this.interviewReminders,
      goalDeadlineAlerts: goalDeadlineAlerts ?? this.goalDeadlineAlerts,
      resumeAiUpdates: resumeAiUpdates ?? this.resumeAiUpdates,
      weeklySummaryEnabled: weeklySummaryEnabled ?? this.weeklySummaryEnabled,
      digestFrequency: digestFrequency ?? this.digestFrequency,
    );
  }

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) {
    return NotificationPreferences(
      jobMatchAlerts: json['jobMatchAlerts'] as bool? ?? true,
      interviewReminders: json['interviewReminders'] as bool? ?? true,
      goalDeadlineAlerts: json['goalDeadlineAlerts'] as bool? ?? true,
      resumeAiUpdates: json['resumeAiUpdates'] as bool? ?? true,
      weeklySummaryEnabled: json['weeklySummaryEnabled'] as bool? ?? true,
      digestFrequency: DigestFrequency.fromString(json['digestFrequency'] as String?),
    );
  }

  Map<String, dynamic> toJson() => {
        'jobMatchAlerts': jobMatchAlerts,
        'interviewReminders': interviewReminders,
        'goalDeadlineAlerts': goalDeadlineAlerts,
        'resumeAiUpdates': resumeAiUpdates,
        'weeklySummaryEnabled': weeklySummaryEnabled,
        'digestFrequency': digestFrequency.name,
      };
}

/// User privacy and data-sharing preferences.
@immutable
class PrivacyPreferences {
  final ProfileVisibility profileVisibility;
  final bool shareAnonymousAnalytics;
  final bool showSalaryExpectations;
  final bool allowAiPersonalization;

  const PrivacyPreferences({
    this.profileVisibility = ProfileVisibility.recruitersOnly,
    this.shareAnonymousAnalytics = true,
    this.showSalaryExpectations = false,
    this.allowAiPersonalization = true,
  });

  PrivacyPreferences copyWith({
    ProfileVisibility? profileVisibility,
    bool? shareAnonymousAnalytics,
    bool? showSalaryExpectations,
    bool? allowAiPersonalization,
  }) {
    return PrivacyPreferences(
      profileVisibility: profileVisibility ?? this.profileVisibility,
      shareAnonymousAnalytics: shareAnonymousAnalytics ?? this.shareAnonymousAnalytics,
      showSalaryExpectations: showSalaryExpectations ?? this.showSalaryExpectations,
      allowAiPersonalization: allowAiPersonalization ?? this.allowAiPersonalization,
    );
  }

  factory PrivacyPreferences.fromJson(Map<String, dynamic> json) {
    return PrivacyPreferences(
      profileVisibility: ProfileVisibility.fromString(json['profileVisibility'] as String?),
      shareAnonymousAnalytics: json['shareAnonymousAnalytics'] as bool? ?? true,
      showSalaryExpectations: json['showSalaryExpectations'] as bool? ?? false,
      allowAiPersonalization: json['allowAiPersonalization'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
        'profileVisibility': profileVisibility.name,
        'shareAnonymousAnalytics': shareAnonymousAnalytics,
        'showSalaryExpectations': showSalaryExpectations,
        'allowAiPersonalization': allowAiPersonalization,
      };
}

/// Root immutable settings state for the CareerAI mobile application.
@immutable
class AppSettings {
  final AppThemeOption themeOption;
  final DefaultInterviewLevel defaultInterviewLevel;
  final String preferredCurrency;
  final String preferredLanguage;
  final bool compactCards;
  final bool hapticFeedback;
  final bool autoSaveDrafts;
  final NotificationPreferences notifications;
  final PrivacyPreferences privacy;

  const AppSettings({
    this.themeOption = AppThemeOption.dark,
    this.defaultInterviewLevel = DefaultInterviewLevel.mid,
    this.preferredCurrency = 'USD',
    this.preferredLanguage = 'English',
    this.compactCards = false,
    this.hapticFeedback = true,
    this.autoSaveDrafts = true,
    this.notifications = const NotificationPreferences(),
    this.privacy = const PrivacyPreferences(),
  });

  AppSettings copyWith({
    AppThemeOption? themeOption,
    DefaultInterviewLevel? defaultInterviewLevel,
    String? preferredCurrency,
    String? preferredLanguage,
    bool? compactCards,
    bool? hapticFeedback,
    bool? autoSaveDrafts,
    NotificationPreferences? notifications,
    PrivacyPreferences? privacy,
  }) {
    return AppSettings(
      themeOption: themeOption ?? this.themeOption,
      defaultInterviewLevel: defaultInterviewLevel ?? this.defaultInterviewLevel,
      preferredCurrency: preferredCurrency ?? this.preferredCurrency,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      compactCards: compactCards ?? this.compactCards,
      hapticFeedback: hapticFeedback ?? this.hapticFeedback,
      autoSaveDrafts: autoSaveDrafts ?? this.autoSaveDrafts,
      notifications: notifications ?? this.notifications,
      privacy: privacy ?? this.privacy,
    );
  }

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    final notificationsJson = json['notifications'];
    final privacyJson = json['privacy'];
    return AppSettings(
      themeOption: AppThemeOption.fromString(json['themeOption'] as String?),
      defaultInterviewLevel:
          DefaultInterviewLevel.fromString(json['defaultInterviewLevel'] as String?),
      preferredCurrency: json['preferredCurrency'] as String? ?? 'USD',
      preferredLanguage: json['preferredLanguage'] as String? ?? 'English',
      compactCards: json['compactCards'] as bool? ?? false,
      hapticFeedback: json['hapticFeedback'] as bool? ?? true,
      autoSaveDrafts: json['autoSaveDrafts'] as bool? ?? true,
      notifications: notificationsJson is Map<String, dynamic>
          ? NotificationPreferences.fromJson(notificationsJson)
          : const NotificationPreferences(),
      privacy: privacyJson is Map<String, dynamic>
          ? PrivacyPreferences.fromJson(privacyJson)
          : const PrivacyPreferences(),
    );
  }

  Map<String, dynamic> toJson() => {
        'themeOption': themeOption.name,
        'defaultInterviewLevel': defaultInterviewLevel.name,
        'preferredCurrency': preferredCurrency,
        'preferredLanguage': preferredLanguage,
        'compactCards': compactCards,
        'hapticFeedback': hapticFeedback,
        'autoSaveDrafts': autoSaveDrafts,
        'notifications': notifications.toJson(),
        'privacy': privacy.toJson(),
      };
}

