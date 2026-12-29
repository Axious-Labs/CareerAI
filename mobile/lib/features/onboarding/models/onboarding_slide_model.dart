import 'package:flutter/material.dart';

/// Represents a single page in the CareerAI onboarding walkthrough.
@immutable
class OnboardingSlide {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final List<String> highlights;

  const OnboardingSlide({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    this.highlights = const [],
  });
}

