import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/ui_constants.dart';

/// Card wrapper that groups related settings tiles under a clear header.
class SettingsSectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const SettingsSectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.accent, size: UIConstants.iconSizeSmall + 2),
            const SizedBox(width: UIConstants.spacing8),
            Text(title, style: AppTextStyles.h3),
          ],
        ),
        const SizedBox(height: UIConstants.spacing12),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: _buildWithDividers(),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildWithDividers() {
    final items = <Widget>[];
    for (int i = 0; i < children.length; i++) {
      items.add(children[i]);
      if (i < children.length - 1) {
        items.add(const Divider(color: AppColors.border, height: 1));
      }
    }
    return items;
  }
}

