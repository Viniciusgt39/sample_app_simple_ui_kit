import 'package:flutter/material.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_typography.dart';
import '../tokens/app_spacing.dart';

/// Toggle switch customizado do Simple UI Kit
class AppSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final bool labelLeft;

  const AppSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
    this.labelLeft = false,
  });

  @override
  Widget build(BuildContext context) {
    final switchWidget = SizedBox(
      height: 24,
      child: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.backgroundWhite,
        activeTrackColor: AppColors.primary,
        inactiveThumbColor: AppColors.backgroundWhite,
        inactiveTrackColor: AppColors.gray300,
      ),
    );

    if (label == null) {
      return switchWidget;
    }

    return InkWell(
      onTap: onChanged != null ? () => onChanged!(!value) : null,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: labelLeft
              ? [
            Text(label!, style: AppTypography.bodyMedium),
            const SizedBox(width: AppSpacing.xs),
            switchWidget,
          ]
              : [
            switchWidget,
            const SizedBox(width: AppSpacing.xs),
            Text(label!, style: AppTypography.bodyMedium),
          ],
        ),
      ),
    );
  }
}