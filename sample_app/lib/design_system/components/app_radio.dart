import 'package:flutter/material.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_typography.dart';
import '../tokens/app_spacing.dart';

/// Radio button customizado do Simple UI Kit
class AppRadio<T> extends StatelessWidget {
  final T value;
  final T groupValue;
  final ValueChanged<T?>? onChanged;
  final String? label;
  final bool labelLeft;

  const AppRadio({
    super.key,
    required this.value,
    required this.groupValue,
    this.onChanged,
    this.label,
    this.labelLeft = false,
  });

  @override
  Widget build(BuildContext context) {
    final radio = SizedBox(
      width: 20,
      height: 20,
      child: Radio<T>(
        value: value,
        groupValue: groupValue,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );

    if (label == null) {
      return radio;
    }

    return InkWell(
      onTap: onChanged != null ? () => onChanged!(value) : null,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: labelLeft
              ? [
            Text(label!, style: AppTypography.bodyMedium),
            const SizedBox(width: AppSpacing.xs),
            radio,
          ]
              : [
            radio,
            const SizedBox(width: AppSpacing.xs),
            Text(label!, style: AppTypography.bodyMedium),
          ],
        ),
      ),
    );
  }
}