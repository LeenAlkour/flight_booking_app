import 'package:flight_booking_app/core/theming/colors.dart';
import 'package:flight_booking_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool loading;
  final double width;
  final bool border;
  final bool enabled;
  final Color? backgroundColor;
  final Color textColor;
  final Widget? icon;

  const AppButton({
    super.key,
    this.width = 320,
    required this.text,
    required this.onPressed,
    this.loading = false,
    this.border = false,
    this.enabled = true,
    this.backgroundColor = AppColors.primary,
    this.textColor = AppColors.overlay,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = !enabled || loading;

    return GestureDetector(
      onTap: isDisabled ? null : onPressed,
      child: Opacity(
        opacity: isDisabled ? 0.5 : 1,
        child: Container(
          height: 55.h,
          width: double.infinity,
          decoration: BoxDecoration(
            border: border ? BoxBorder.all(color: AppColors.border) : null,
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: loading
                ? SizedBox(
                    height: 22.h,
                    width: 22.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.w,
                      color: textColor,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (icon != null) ...[icon!, SizedBox(width: 8.w)],
                      Text(
                        text,
                        style: AppTextStyles.font13Regular(color: textColor),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
