import 'package:flight_booking_app/core/helpers/extantion.dart';
import 'package:flight_booking_app/core/routing/routes.dart';
import 'package:flight_booking_app/features/onboarding/widgets/onboarding_screen_widget.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatefulWidget {
  OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _controller = PageController();

  int currentPage = 0;

  void onNext() {
    if (currentPage < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
     context.pushReplacementNamed(Routes.logInScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: _controller,
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
          children: [
            OnboardingPage(
              btnName: "Next",
              title: 'Discover your\ndream flight easliy',
              subtitle:
                  'It is a long estableished fact that a render will\nbe distracted by the readable content.',
              currentPage: currentPage,
              pageIndex: 0,
              onNext: onNext,
            ),
            OnboardingPage(
              btnName: "Next",

              title: 'We are Making\ntravle easy',
              subtitle:
                  'It is a long estableished fact that a render will\nbe distracted by the readable content.',
              currentPage: currentPage,
              pageIndex: 1,
              onNext: onNext,
            ),
            OnboardingPage(
              btnName: "Get Started",

              title: 'Let\'s enjoy the\n beautiful world',
              subtitle:
                  'It is a long estableished fact that a render will\nbe distracted by the readable content.',
              currentPage: currentPage,
              pageIndex: 2,
              onNext: onNext,
            ),
          ],
        ),
      ),
    );
  }
}
