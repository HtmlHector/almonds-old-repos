import 'package:almonds/features/home/presentation/widgets/empty_history.dart';
import 'package:almonds/widgets/navigation/bottom_navigation.dart';
import 'package:flutter/material.dart';

import '../../../../core/ui/colors/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        centerTitle: false,
        title: Text(
          "Home",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: EmptyHistory(),
      bottomNavigationBar: BottomNavigation(0),
    );
  }
}
