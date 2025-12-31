import 'package:almonds/features/scanner/domain/viewmodel/scanner_viewmodel.dart';
import 'package:almonds/features/scanner/presentation/widgets/misc/product_bottom_sheet.dart';
import 'package:almonds/widgets/navigation/app_navigation.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../../../core/config/app_config.dart';
import '../widgets/debug/scanner_debug.dart';
import '../widgets/misc/scanner_overlay.dart';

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
          AppConfig.isBarcodeDebugEnabled
              ? ScannerDebug()
              : MobileScanner(
                  controller: viewModel.controller,
                  onDetect: viewModel.captureBarcode,
                ),
          ScannerOverlay(),
          AnimatedSlide(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            offset: viewModel.product != null ? Offset.zero : const Offset(0, 1),
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: viewModel.product != null ? 1.0 : 0.0,
              child: viewModel.product != null
                  ? ProductBottomSheet(
                      product: viewModel.product!,
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppNavigation(2),
    );
  }
}
