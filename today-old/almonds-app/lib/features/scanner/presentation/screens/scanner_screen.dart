import 'package:almonds/features/scanner/domain/providers/scanner_provider.dart';
import 'package:almonds/features/scanner/presentation/widgets/product_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../../../widgets/navigation/bottom_navigation.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  late ScannerProvider provider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ScannerProvider>();

    return Scaffold(
      body: Stack(
        children: [
          MobileScanner(
            controller: provider.controller,
            onDetect: provider.captureBarcode,
          ),
          if (provider.product != null)
            ProductBottomSheet(
              product: provider.product!,
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigation(2),
    );
  }
}
