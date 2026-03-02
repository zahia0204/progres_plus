import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static const String fontFamily = 'Inter';     
  static const TextStyle h1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w700, 
    height: 1.2, 
    letterSpacing: -0.5, 
    color: AppColors.navyBlue, 
  );
  
  static const TextStyle h2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w700, 
    height: 1.3, 
    letterSpacing: -0.3,
    color: AppColors.navyBlue, 
  );
  /// Use for: "APP SECURITY", "Mobile app assignment"
  static const TextStyle h3 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4, 
    letterSpacing: 0.1,
    color: AppColors.navyBlue, 
  );
  
  static const TextStyle h4 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600, 
    height: 1.4,
    letterSpacing: 0.2,
    color: AppColors.navyBlue, 
  );
  
  /// Use for: Important information, student details
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400, 
    height: 1.5, 
    letterSpacing: 0.2,
    color: AppColors.navyBlue,
  );
  
  /// Use for: Most text, descriptions, module details
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5, 
    letterSpacing: 0.2,
    color: AppColors.grisWriting,
  );
  
  /// Use for: Timestamps, captions, helper text
  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400, 
    height: 1.4, 
    letterSpacing: 0.3,
    color: AppColors.anotherGrey,
  );
  

  /// Label Large - Button text, active tabs (14px, medium)
  static const TextStyle labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500, 
    height: 1.4,
    letterSpacing: 0.5,
    color: AppColors.navyBlue,
  );
  
  /// Label Small - Badge text, metadata 
  static const TextStyle labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500, 
    height: 1.4,
    letterSpacing: 0.4,
    color: AppColors.grisWriting,
  );
  
  /// Use for: Exam scores, averages (12, 14, etc.)
  static const TextStyle gradeValue = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.navyBlue,
  );
  
 
  /// Use for: "just now", "2 hours ago
  static const TextStyle timestamp = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.3,
    letterSpacing: 0.2,
    color: AppColors.anotherGrey,
  );
}


extension TypographyExtension on BuildContext {
  TextStyle? get h1 => AppTypography.h1;
  TextStyle? get h2 => AppTypography.h2;
  TextStyle? get h3 => AppTypography.h3;
  TextStyle? get h4 => AppTypography.h4;
  TextStyle? get bodyLarge => AppTypography.bodyLarge;
  TextStyle? get bodyMedium => AppTypography.bodyMedium;
  TextStyle? get bodySmall => AppTypography.bodySmall;
  TextStyle? get labelLarge => AppTypography.labelLarge;
  TextStyle? get labelSmall => AppTypography.labelSmall;
  TextStyle? get gradeValue => AppTypography.gradeValue;
  TextStyle? get timestamp => AppTypography.timestamp;
}