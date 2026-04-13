import 'package:client/core/theme/app_colors.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class TextStyles {
  static TextStyle _headingTextStyle({
    required double fontSize,
  }) {
    return GoogleFonts.kodchasan(
      fontSize: fontSize.sp,
      fontWeight: FontWeight.bold,
      color: AppColors.black,
    );
  }

  static TextStyle _bodyTextStyle({
    required double fontSize,
  }) {
    return GoogleFonts.kodchasan(
      fontSize: fontSize.sp,
      fontWeight: FontWeight.normal,
      color: AppColors.black,
    );
  }

  static TextStyle heading1 = _headingTextStyle(
    fontSize: 40,
  );
  static TextStyle heading2 = _headingTextStyle(
    fontSize: 32,
  );
  static TextStyle heading3 = _headingTextStyle(
    fontSize: 24,
  );
  static TextStyle heading4 = _headingTextStyle(
    fontSize: 21,
  );
  static TextStyle heading5 = _headingTextStyle(
    fontSize: 18,
  );
  static TextStyle heading6 = _headingTextStyle(
    fontSize: 16,
  );

  static TextStyle bodyLarge = _bodyTextStyle(
    fontSize: 20,
  );
  static TextStyle bodyMedium = _bodyTextStyle(
    fontSize: 16,
  );

  static TextStyle bodySmall = _bodyTextStyle(
    fontSize: 12,
  );
}
