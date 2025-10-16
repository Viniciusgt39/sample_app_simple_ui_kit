import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Tokens de tipografia do Simple UI Kit (Poppins)
class AppTypography {
  // Heading 1
  static const TextStyle heading1 = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 67.34,
    fontWeight: FontWeight.bold,
    height: 1.19, // 80/67.34
    color: AppColors.textHeading,
  );

  // Heading 2
  static const TextStyle heading2 = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 47.78,
    fontWeight: FontWeight.bold,
    height: 1.5, // 71.67/47.78
    color: AppColors.textHeading,
  );

  // Heading 3
  static const TextStyle heading3 = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 33.18,
    fontWeight: FontWeight.w600,
    height: 1.45,
    color: AppColors.textHeading,
  );

  // Body Large
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 19.20,
    fontWeight: FontWeight.normal,
    height: 1.25, // 24/19.20
    color: AppColors.textBody,
  );

  static const TextStyle bodyLargeMedium = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 19.20,
    fontWeight: FontWeight.w500,
    height: 1.25,
    color: AppColors.textBody,
  );

  static const TextStyle bodyLargeSemibold = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 19.20,
    fontWeight: FontWeight.w600,
    height: 1.25,
    color: AppColors.textBody,
  );

  // Body Medium (base 16px)
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.normal,
    height: 1.5, // 24/16
    color: AppColors.textBody,
  );

  static const TextStyle bodyMediumMedium = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.textBody,
  );

  static const TextStyle bodyMediumSemibold = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.textBody,
  );

  // Body Small
  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 13.33,
    fontWeight: FontWeight.normal,
    height: 1.5,
    color: AppColors.textBody,
  );

  // Label
  static const TextStyle label = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 12,
    fontWeight: FontWeight.normal,
    height: 1.33, // 16/12
    color: AppColors.textBody,
  );

  // Button Text
  static const TextStyle buttonLarge = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.backgroundWhite,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.43,
    color: AppColors.backgroundWhite,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.33,
    color: AppColors.backgroundWhite,
  );
}