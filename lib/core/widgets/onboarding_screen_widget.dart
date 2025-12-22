import 'package:flight_booking_app/core/helpers/spacing.dart';
import 'package:flight_booking_app/core/theming/colors.dart';
import 'package:flight_booking_app/core/theming/styles.dart';
import 'package:flight_booking_app/core/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPage extends StatelessWidget {
  final String title;
  final String btnName;
  final String subtitle;
  final int currentPage;
  final int pageIndex;
  final VoidCallback onNext;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.btnName,
    required this.subtitle,
    required this.currentPage,
    required this.pageIndex,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    bool isActive = currentPage == pageIndex;

    return Column(
      children: [
        Center(child: Image.asset("assets/images/1.png")),
        Spacer(),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.h, vertical: 8.0.w),
          child: Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(35),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.0.h,
                  vertical: 20.0.w,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: EdgeInsets.symmetric(horizontal: 3.w),
                          width: currentPage == index ? 35.w : 5.w,
                          height: 5.h,
                          decoration: BoxDecoration(
                            color: currentPage == index
                                ? AppColors.background
                                : AppColors.background.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                    verticalSpace(15),

                    Text(
                      title,
                      style: AppTextStyles.font32Bold(),
                      textAlign: TextAlign.center,
                    ),
                    verticalSpace(12),

                    Text(
                      subtitle,
                      style: AppTextStyles.font13Regular(
                        color: AppColors.background.withOpacity(0.6),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    verticalSpace(25),

                    AppButton(
                      text: btnName,
                      onPressed: () {},
                      backgroundColor: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
