import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../../core/widgets/app_status_pill.dart';
import '../../models/faq_item_model.dart';

/// Expandable FAQ question-and-answer card styled for CareerAI dark theme.
class FaqExpansionCard extends StatelessWidget {
  final FaqItem item;

  const FaqExpansionCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppColors.border),
      ),
      child: ExpansionTile(
        iconColor: AppColors.accent,
        collapsedIconColor: AppColors.textSecondary,
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(
          horizontal: UIConstants.spacing16,
          vertical: UIConstants.spacing4,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          UIConstants.spacing16,
          0,
          UIConstants.spacing16,
          UIConstants.spacing16,
        ),
        title: Text(
          item.question,
          style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: UIConstants.spacing4 + 2),
          child: Align(
            alignment: Alignment.centerLeft,
            child: AppStatusPill(
              label: item.category.label,
              color: AppColors.accent,
            ),
          ),
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              item.answer,
              style: AppTextStyles.bodyMedium.copyWith(height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

