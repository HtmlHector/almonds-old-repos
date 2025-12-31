import 'package:almonds/features/scanner/domain/providers/scanner_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ScannerDebug extends StatefulWidget {
  const ScannerDebug({super.key});

  @override
  State<ScannerDebug> createState() => _ScannerDebugState();
}

class _ScannerDebugState extends State<ScannerDebug> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScannerProvider>();
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        OutlinedButton(
          onPressed: () {
            viewModel.captureBarcodeDebug("4099100026771");
          },
          child: Text("Submit"),
        ),
      ],
    );
  }
}
