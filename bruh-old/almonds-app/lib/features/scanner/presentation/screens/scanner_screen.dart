import 'package:almonds/constants/config/app_config.dart';
import 'package:almonds/features/scanner/domain/providers/scanner_provider.dart';
import 'package:almonds/features/scanner/presentation/widgets/debug/scanner_debug.dart';
import 'package:almonds/widgets/navigation/bottom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../widgets/product_bottom_preview.dart';
import '../widgets/scanner_overlay.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _slideAnimation =
        Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScannerProvider>();

    // Trigger animation when product changes
    if (viewModel.product != null) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          AppConfig.isBarcodeDebugEnabled
              ? ScannerDebug()
              : MobileScanner(
                  controller: viewModel.controller,
                  onDetect: viewModel.captureBarcode,
                ),
          ScannerOverlay(),
          if (viewModel.product != null)
            SlideTransition(
              position: _slideAnimation,
              child: ProductBottomPreview(
                product: viewModel.product!,
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigation(2),
    );
  }
}
