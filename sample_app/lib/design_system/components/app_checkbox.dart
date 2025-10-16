import 'package:flutter/material.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_typography.dart';
import '../tokens/app_spacing.dart';

/// Checkbox customizado do Simple UI Kit
class AppCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?>? onChanged;
  final String? label;
  final bool labelLeft;

  const AppCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
    this.labelLeft = false,
  });

  @override
  Widget build(BuildContext context) {
    final checkbox = SizedBox(
      width: 20,
      height: 20,
      child: Checkbox(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        side: const BorderSide(color: AppColors.gray300, width: 1.5),
      ),
    );

    if (label == null) {
      return checkbox;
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
            checkbox,
          ]
              : [
            checkbox,
            const SizedBox(width: AppSpacing.xs),
            Text(label!, style: AppTypography.bodyMedium),
          ],
        ),
      ),
    );
  }
}