import 'package:almonds/features/home/domain/viewmodel/home_viewmodel.dart';
import 'package:almonds/features/home/presentation/widgets/empty_history.dart';
import 'package:almonds/widgets/navigation/app_navigation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: false,
        title: Text(
          "Home",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: viewModel.savedProducts.isEmpty ? EmptyHistory() : null,
      bottomNavigationBar: AppNavigation(0),
    );
  }
}
