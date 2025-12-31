import 'package:almonds/constants/colors/app_colors.dart';
import 'package:almonds/features/home/domain/providers/home_provider.dart';
import 'package:almonds/features/home/presentation/widgets/no_saved_products.dart';
import 'package:almonds/widgets/navigation/bottom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeProvider provider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // provider = context.read<HomeProvider>();
    // provider.getSavedProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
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
      body: NoSavedProducts(),
      bottomNavigationBar: BottomNavigation(0),
    );
  }
}
