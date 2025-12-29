import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flight_booking_app/core/helpers/extantion.dart';
import 'package:flight_booking_app/core/helpers/spacing.dart';
import 'package:flight_booking_app/core/routing/routes.dart';
import 'package:flight_booking_app/core/theming/colors.dart';
import 'package:flight_booking_app/core/theming/styles.dart';
import 'package:flight_booking_app/core/widgets/app_button.dart';
import 'package:flight_booking_app/core/widgets/app_text_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0.h),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                verticalSpace(20),

                Image.asset(
                  "assets/images/logo.png",
                  width: 100.w,
                  height: 70.h,
                ),
                Text(
                  "Let's get you Login!",
                  style: AppTextStyles.font24Bold(color: AppColors.textPrimary),
                ),
                verticalSpace(5),

                Text(
                  "Enter your information below",
                  style: AppTextStyles.font13Regular(
                    color: AppColors.textSecondary,
                  ),
                ),
                verticalSpace(30),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        border: true,
                        icon: Image.asset(
                          'assets/icons/google.png',
                          width: 25.w,
                          height: 25.h,
                        ),
                        text: "Google",
                        textColor: AppColors.textPrimary,
                        onPressed: () {},
                        backgroundColor: Colors.white,
                      ),
                    ),
                    horizontalSpace(10),
                    Expanded(
                      child: AppButton(
                        border: true,
                        textColor: AppColors.textPrimary,

                        icon: Image.asset(
                          'assets/icons/facebook.png',
                          width: 25.w,
                          height: 25.h,
                        ),
                        text: "Facebook",
                        onPressed: () {},
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
                verticalSpace(30),

                Stack(
                  children: [
                    Divider(color: AppColors.divider),

                    Center(
                      child: Container(
                        height: 20.h,
                        color: AppColors.card,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.0.h),

                          child: Text(
                            "Or login with",
                            style: AppTextStyles.font13Regular(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                verticalSpace(20),

                Form(
                  child: Column(
                    children: [
                      AppTextField(
                        controller: emailController,
                        unfocusedLabel: 'Enter your email',
                        focusedLabel: 'Email Address',
                        hint: 'example@email.com',
                        leadingIcon: const Icon(
                          Icons.email,
                          color: AppColors.disabled,
                        ),
                      ),
                      verticalSpace(15),

                      AppTextField(
                        controller: emailController,
                        unfocusedLabel: 'Enter your Password',
                        focusedLabel: 'Password',
                        hint: '********',
                        obscureText: true,
                        leadingIcon: const Icon(
                          Icons.password_outlined,
                          color: AppColors.disabled,
                        ),
                      ),
                      Align(
                        alignment: AlignmentGeometry.bottomRight,
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            "Forget Password?",
                            style: AppTextStyles.font13Regular(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                      verticalSpace(20),

                      AppButton(
                        textColor: AppColors.textInverse,
                        text: "Login",
                        onPressed: () {
                          context.pushReplacementNamed(Routes.homeScreen);
                        },
                      ),
                    ],
                  ),
                ),
                verticalSpace(90),

                Center(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Don't have an account?",
                          style: AppTextStyles.font13Regular(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        TextSpan(
                          text: "Register",
                          style: AppTextStyles.font13Regular(
                            color: AppColors.primary,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.pushReplacementNamed(
                                Routes.registerScreen,
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
