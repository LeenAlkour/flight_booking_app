import 'package:flight_booking_app/core/theming/colors.dart';
import 'package:flight_booking_app/core/theming/font_weight_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  static TextStyle custom({
    required double fontSize ,
    required FontWeight fontWeight ,
    required  color,
    FontStyle fontStyle = FontStyle.normal,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      color: color,
      fontStyle: fontStyle,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle font24Bold({Color color = AppColors.surface}) =>
      custom(fontSize: 24, fontWeight: FontWeightHelper.bold, color: color);

  static TextStyle font32Bold({Color color = AppColors.surface}) =>
      custom(fontSize: 32, fontWeight: FontWeightHelper.bold, color: color);

  static TextStyle font13SemiBold({Color color = AppColors.surface}) =>
      custom(fontSize: 13, fontWeight: FontWeightHelper.semiBold, color: color);
  static TextStyle font13Regular( {Color color = AppColors.surface}) =>
      custom(fontSize: 13, fontWeight: FontWeightHelper.regular, color: color);
}
