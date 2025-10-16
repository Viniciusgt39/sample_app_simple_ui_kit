import 'package:flutter/material.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_typography.dart';
import '../tokens/app_spacing.dart';

/// Banner/Notification do Simple UI Kit
class AppBanner extends StatelessWidget {
  final String? title;
  final String message;
  final AppBannerType type;
  final AppBannerSize size;
  final bool dismissible;
  final VoidCallback? onDismiss;

  const AppBanner({
    super.key,
    this.title,
    required this.message,
    this.type = AppBannerType.info,
    this.size = AppBannerSize.small,
    this.dismissible = false,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _getColors();
    final icon = _getIcon();

    return Container(
      padding: EdgeInsets.all(size == AppBannerSize.large ? AppSpacing.sm : 12),
      decoration: BoxDecoration(
        color: colors.background,
        border: Border.all(color: colors.border, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ícone
          Icon(
            icon,
            color: colors.icon,
            size: size == AppBannerSize.large ? 20 : 18,
          ),
          const SizedBox(width: AppSpacing.sm),

          // Conteúdo
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Título (apenas em large)
                if (title != null && size == AppBannerSize.large) ...[
                  Text(
                    title!,
                    style: AppTypography.bodyMediumSemibold.copyWith(
                      color: colors.text,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],

                // Mensagem
                Text(
                  message,
                  style: (size == AppBannerSize.large
                      ? AppTypography.bodyMedium
                      : AppTypography.bodySmall)
                      .copyWith(
                    color: colors.text,
                  ),
                ),
              ],
            ),
          ),

          // Botão de fechar (se dismissible)
          if (dismissible) ...[
            const SizedBox(width: AppSpacing.xs),
            InkWell(
              onTap: onDismiss,
              child: Icon(
                Icons.close,
                color: colors.icon,
                size: 18,
              ),
            ),
          ],
        ],
      ),
    );
  }

  _BannerColors _getColors() {
    return switch (type) {
      AppBannerType.info => _BannerColors(
        background: AppColors.infoBg,
        border: AppColors.info,
        icon: AppColors.info,
        text: AppColors.info,
      ),
      AppBannerType.success => _BannerColors(
        background: AppColors.successBg,
        border: AppColors.success,
        icon: AppColors.success,
        text: AppColors.success,
      ),
      AppBannerType.warning => _BannerColors(
        background: AppColors.warningBg,
        border: AppColors.warning,
        icon: AppColors.warning,
        text: AppColors.warning,
      ),
      AppBannerType.error => _BannerColors(
        background: AppColors.errorBg,
        border: AppColors.error,
        icon: AppColors.error,
        text: AppColors.error,
      ),
    };
  }

  IconData _getIcon() {
    return switch (type) {
      AppBannerType.info => Icons.info_outline,
      AppBannerType.success => Icons.check_circle_outline,
      AppBannerType.warning => Icons.warning_amber_outlined,
      AppBannerType.error => Icons.error_outline,
    };
  }
}

enum AppBannerType { info, success, warning, error }

enum AppBannerSize { small, large }

class _BannerColors {
  final Color background;
  final Color border;
  final Color icon;
  final Color text;

  _BannerColors({
    required this.background,
    required this.border,
    required this.icon,
    required this.text,
  });
}