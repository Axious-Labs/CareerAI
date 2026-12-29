import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/ui_constants.dart';
import '../data/onboarding_content.dart';
import '../models/onboarding_slide_model.dart';
import 'widgets/onboarding_page_indicator.dart';

/// Guided onboarding carousel introducing key CareerAI mobile capabilities.
class OnboardingScreen extends StatefulWidget {
  final VoidCallback? onCompleted;

  const OnboardingScreen({
    super.key,
    this.onCompleted,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _finishOnboarding() {
    if (widget.onCompleted != null) {
      widget.onCompleted!();
    } else if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  void _nextSlide() {
    if (_currentIndex < OnboardingContent.slides.length - 1) {
      _pageController.nextPage(
        duration: UIConstants.durationPageTransition,
        curve: Curves.easeOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final slides = OnboardingContent.slides;
    final isLast = _currentIndex == slides.length - 1;
    final activeSlide = slides[_currentIndex];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: _finishOnboarding,
            style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
            child: const Text('Skip'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: slides.length,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                itemBuilder: (context, index) {
                  return _OnboardingSlideView(slide: slides[index]);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                UIConstants.spacing24,
                UIConstants.spacing12,
                UIConstants.spacing24,
                UIConstants.spacing24,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OnboardingPageIndicator(
                    count: slides.length,
                    currentIndex: _currentIndex,
                    activeColor: activeSlide.accentColor,
                  ),
                  ElevatedButton.icon(
                    onPressed: _nextSlide,
                    icon: Icon(
                      isLast ? Icons.rocket_launch_outlined : Icons.arrow_forward,
                      size: UIConstants.iconSizeSmall + 2,
                    ),
                    label: Text(isLast ? 'Get Started' : 'Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlideView extends StatelessWidget {
  final OnboardingSlide slide;

  const _OnboardingSlideView({required this.slide});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: UIConstants.dialogPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: UIConstants.spacing16),
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing24),
            decoration: BoxDecoration(
              color: slide.accentColor.withValues(alpha: 0.14),
              shape: BoxShape.circle,
              border: Border.all(
                color: slide.accentColor.withValues(alpha: 0.4),
                width: 2,
              ),
            ),
            child: Icon(
              slide.icon,
              size: UIConstants.iconSizeXLarge,
              color: slide.accentColor,
            ),
          ),
          const SizedBox(height: UIConstants.spacing24),
          Text(
            slide.title,
            style: AppTextStyles.h2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: UIConstants.spacing12),
          Text(
            slide.subtitle,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          if (slide.highlights.isNotEmpty) ...[
            const SizedBox(height: UIConstants.spacing24),
            Container(
              width: double.infinity,
              padding: UIConstants.cardPadding,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: slide.highlights
                    .map(
                      (highlight) => Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: UIConstants.spacing4 + 2,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              size: UIConstants.iconSizeSmall + 2,
                              color: slide.accentColor,
                            ),
                            const SizedBox(width: UIConstants.spacing8),
                            Expanded(
                              child: Text(
                                highlight,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

