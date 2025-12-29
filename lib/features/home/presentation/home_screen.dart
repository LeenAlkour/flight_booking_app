import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flight_booking_app/core/theming/colors.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ConvexAppBar(
        backgroundColor: Colors.white,
        cornerRadius: 5,
        color: AppColors.textPrimary,
        activeColor: AppColors.primary,
        style: TabStyle.fixedCircle,
        items: [
          TabItem(icon: Icons.list),
          TabItem(icon: Icons.list),
          TabItem(
            icon: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.import_contacts),
            ),
          ),
          TabItem(icon: Icons.list),
          TabItem(icon: Icons.list),
        ],
        initialActiveIndex: 1,
        onTap: (int i) => print('click index=$i'),
      ),
    );
  }
}