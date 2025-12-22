import 'package:flight_booking_app/core/routing/app_router.dart';
import 'package:flight_booking_app/flight_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
    // To fix texts being hidden bug in flutter_screenutil in release mode.
  await ScreenUtil.ensureScreenSize();
  runApp( FlightApp(appRouter: AppRouter()));
}


