import 'package:flight_booking_app/core/routing/routes.dart';
import 'package:flight_booking_app/features/Auth/login/presentation/login_screen.dart';
import 'package:flight_booking_app/features/Auth/register/presentation/register_screen.dart';
import 'package:flight_booking_app/features/home/presentation/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flight_booking_app/features/onboarding/onboarding_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoardingScreen:
        return MaterialPageRoute(builder: (context) => OnBoardingScreen());
      case Routes.logInScreen:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case Routes.registerScreen:
        return MaterialPageRoute(builder: (context) => RegisterScreen());
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (context) => HomeScreen());
      default:
        return null;
    }
  }
}
