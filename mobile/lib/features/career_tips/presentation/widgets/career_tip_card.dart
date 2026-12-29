import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../../core/widgets/app_status_pill.dart';
import '../../models/career_tip_model.dart';

/// Card displaying a single curated [CareerTip] with category, level, and steps.
class CareerTipCard extends StatelessWidget {
  final CareerTip tip;

  const CareerTipCard({
    super.key,
    required this.tip,
  });

  Color get _levelColor {
    switch (tip.level) {
      case TipLevel.beginner:
        return AppColors.success;
      case TipLevel.intermediate:
        return AppColors.info;
      case TipLevel.advanced:
        return AppColors.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
      padding: UIConstants.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: UIConstants.spacing8,
            runSpacing: UIConstants.spacing4,
            children: [
              AppStatusPill(label: tip.category.label, color: AppColors.accent),
              AppStatusPill(label: tip.level.label, color: _levelColor),
              AppStatusPill(
                label: '${tip.readTimeMinutes} min read',
                color: AppColors.textSecondary,
                icon: Icons.article_outlined,
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing12),
          Text(tip.title, style: AppTextStyles.h3),
          const SizedBox(height: UIConstants.spacing4 + 2),
          Text(
            tip.summary,
            style: AppTextStyles.bodyMedium.copyWith(height: 1.4),
          ),
          if (tip.actionSteps.isNotEmpty) ...[
            const SizedBox(height: UIConstants.spacing12),
            ...tip.actionSteps.map(
              (step) => Padding(
                padding: const EdgeInsets.only(bottom: UIConstants.spacing4 + 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      size: UIConstants.iconSizeSmall,
                      color: AppColors.accentLight,
                    ),
                    const SizedBox(width: UIConstants.spacing8),
                    Expanded(
                      child: Text(
                        step,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

