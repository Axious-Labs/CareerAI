import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';

/// Animated dot indicator representing the active onboarding slide index.
class OnboardingPageIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;
  final Color activeColor;

  const OnboardingPageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
    this.activeColor = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: UIConstants.durationNormal,
          margin: const EdgeInsets.symmetric(horizontal: UIConstants.spacing4),
          width: isActive ? 24.0 : 8.0,
          height: 8.0,
          decoration: BoxDecoration(
            color: isActive ? activeColor : AppColors.border,
            borderRadius: BorderRadius.circular(UIConstants.radiusCircular),
          ),
        );
      }),
    );
  }
}

