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

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
                  "Register Now!",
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

                      verticalSpace(20),

                      AppButton(
                        textColor: AppColors.textInverse,
                        text: "Register",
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
                          text: "Already a member?",
                          style: AppTextStyles.font13Regular(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        TextSpan(
                          text: "Login",
                          style: AppTextStyles.font13Regular(
                            color: AppColors.primary,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.pushReplacementNamed(Routes.logInScreen);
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
