import 'package:almonds/core/config/app_config.dart';
import 'package:almonds/features/scanner/domain/viewmodel/scanner_viewmodel.dart';
import 'package:almonds/widgets/debug/scanner_debug.dart';
import 'package:almonds/widgets/navigation/app_navigation.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../widgets/product_bottom_sheet.dart';
import '../widgets/scanner_overlay.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScannerViewModel>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          AppConfig.isDesktopDebugEnabled
              ? ScannerDebug()
              : MobileScanner(
                  controller: viewModel.controller,
                  onDetect: viewModel.captureBarcode,
                ),
          ScannerDebug(),
          ScannerOverlay(),
          if (viewModel.product != null)
            ProductBottomPreview(
              product: viewModel.product!,
            ),
        ],
      ),
      bottomNavigationBar: AppNavigation(1),
    );
  }
}
