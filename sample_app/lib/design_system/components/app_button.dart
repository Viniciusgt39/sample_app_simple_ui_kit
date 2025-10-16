import 'package:flutter/material.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_typography.dart';
import '../tokens/app_spacing.dart';

/// Botão customizado do Simple UI Kit
/// Suporta: Primary/Secondary, Large/Medium/Small, com/sem ícone
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonSize size;
  final IconData? icon;
  final bool iconRight;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.medium,
    this.icon,
    this.iconRight = false,
  });

  @override
  Widget build(BuildContext context) {
    final buttonStyle = _getButtonStyle();
    final textStyle = _getTextStyle();
    final padding = _getPadding();

    // Se tem ícone
    if (icon != null) {
      return type == AppButtonType.primary
          ? ElevatedButton.icon(
        onPressed: onPressed,
        style: buttonStyle,
        icon: iconRight ? const SizedBox.shrink() : Icon(icon, size: _getIconSize()),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, style: textStyle),
            if (iconRight) ...[
              const SizedBox(width: AppSpacing.xs),
              Icon(icon, size: _getIconSize()),
            ],
          ],
        ),
      )
          : OutlinedButton.icon(
        onPressed: onPressed,
        style: buttonStyle,
        icon: iconRight ? const SizedBox.shrink() : Icon(icon, size: _getIconSize()),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, style: textStyle),
            if (iconRight) ...[
              const SizedBox(width: AppSpacing.xs),
              Icon(icon, size: _getIconSize()),
            ],
          ],
        ),
      );
    }

    // Botão sem ícone
    return type == AppButtonType.primary
        ? ElevatedButton(
      onPressed: onPressed,
      style: buttonStyle,
      child: Padding(
        padding: padding,
        child: Text(text, style: textStyle),
      ),
    )
        : OutlinedButton(
      onPressed: onPressed,
      style: buttonStyle,
      child: Padding(
        padding: padding,
        child: Text(text, style: textStyle),
      ),
    );
  }

  ButtonStyle _getButtonStyle() {
    if (type == AppButtonType.primary) {
      return ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.backgroundWhite,
        disabledBackgroundColor: AppColors.disabled,
        disabledForegroundColor: AppColors.textDisabled,
        minimumSize: Size(_getMinWidth(), _getHeight()),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        elevation: 0,
      );
    } else {
      return OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        disabledForegroundColor: AppColors.textDisabled,
        side: BorderSide(
          color: onPressed == null ? AppColors.disabled : AppColors.primary,
          width: 1,
        ),
        minimumSize: Size(_getMinWidth(), _getHeight()),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      );
    }
  }

  TextStyle _getTextStyle() {
    final baseStyle = switch (size) {
      AppButtonSize.large => AppTypography.buttonLarge,
      AppButtonSize.medium => AppTypography.buttonMedium,
      AppButtonSize.small => AppTypography.buttonSmall,
    };

    return baseStyle.copyWith(
      color: type == AppButtonType.primary
          ? AppColors.backgroundWhite
          : AppColors.primary,
    );
  }

  EdgeInsets _getPadding() {
    return switch (size) {
      AppButtonSize.large => const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      AppButtonSize.medium => const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm, vertical: 10),
      AppButtonSize.small => const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
    };
  }

  double _getHeight() {
    return switch (size) {
      AppButtonSize.large => 48,
      AppButtonSize.medium => 40,
      AppButtonSize.small => 32,
    };
  }

  double _getMinWidth() {
    return switch (size) {
      AppButtonSize.large => 120,
      AppButtonSize.medium => 100,
      AppButtonSize.small => 80,
    };
  }

  double _getIconSize() {
    return switch (size) {
      AppButtonSize.large => 20,
      AppButtonSize.medium => 18,
      AppButtonSize.small => 16,
    };
  }
}

enum AppButtonType { primary, secondary }

enum AppButtonSize { large, medium, small }