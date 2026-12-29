import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../models/onboarding_slide_model.dart';

/// Static walkthrough slides introducing the completed CareerAI mobile experience.
class OnboardingContent {
  OnboardingContent._();

  static const List<OnboardingSlide> slides = [
    OnboardingSlide(
      id: 'slide_welcome',
      title: 'Welcome to CareerAI',
      subtitle:
          'Your AI-powered companion for resume scoring, skill roadmaps, mock interviews, and job tracking.',
      icon: Icons.auto_awesome,
      accentColor: AppColors.accent,
      highlights: [
        'Personalized career readiness score',
        'Unified mobile dashboard & quick actions',
        'Offline-ready demo fallbacks for smooth testing',
      ],
    ),
    OnboardingSlide(
      id: 'slide_resume_skills',
      title: 'Resume & Skill Gap Intelligence',
      subtitle:
          'Analyze ATS compatibility scores, discover high-impact skill gaps, and follow a structured weekly roadmap.',
      icon: Icons.description_outlined,
      accentColor: AppColors.indigo,
      highlights: [
        'Instant ATS keyword match breakdown',
        'Interactive weekly milestone timeline',
        'Clear recommendations tailored to target roles',
      ],
    ),
    OnboardingSlide(
      id: 'slide_interviews',
      title: 'Practice Mock Interviews',
      subtitle:
          'Prepare with role-specific questions across Junior, Mid, and Senior tracks with structured AI feedback.',
      icon: Icons.psychology,
      accentColor: AppColors.success,
      highlights: [
        'Multiple engineering role tracks',
        'Detailed strengths & improvement guidance',
        'End-of-session readiness summary sheet',
      ],
    ),
    OnboardingSlide(
      id: 'slide_jobs_analytics',
      title: 'Track Jobs, Goals & Analytics',
      subtitle:
          'Save opportunities, monitor application stages, set career goals, and benchmark market salary trends.',
      icon: Icons.trending_up,
      accentColor: AppColors.info,
      highlights: [
        'Smart job filtering and bookmarking',
        'Application status funnel analytics',
        'Goal deadlines & career alert center',
      ],
    ),
  ];
}

