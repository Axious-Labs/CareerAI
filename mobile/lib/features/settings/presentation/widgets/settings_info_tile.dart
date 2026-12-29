import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/ui_constants.dart';

/// Navigation or informational row item inside a [SettingsSectionCard].
class SettingsInfoTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? trailingValue;
  final IconData icon;
  final VoidCallback? onTap;

  const SettingsInfoTile({
    super.key,
    required this.title,
    this.subtitle,
    this.trailingValue,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.accentLight),
      title: Text(
        title,
        style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: subtitle != null
          ? Text(subtitle!, style: AppTextStyles.bodySmall)
          : null,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingValue != null) ...[
            Text(
              trailingValue!,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.accentLight,
              ),
            ),
            const SizedBox(width: UIConstants.spacing4),
          ],
          if (onTap != null)
            const Icon(
              Icons.chevron_right,
              color: AppColors.textMuted,
              size: UIConstants.iconSizeMedium,
            ),
        ],
      ),
    );
  }
}

