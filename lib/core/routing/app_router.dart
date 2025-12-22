import 'package:flight_booking_app/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flight_booking_app/features/onboarding/onboarding_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoardingScreen:
        return MaterialPageRoute(
          builder: (context) =>  OnBoardingScreen(),
        );
      default:
        return null;
    }
  }
}
