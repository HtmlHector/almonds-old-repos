import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/scanner/domain/viewmodel/scanner_viewmodel.dart';

class ScannerDebug extends StatefulWidget {
  const ScannerDebug({super.key});

  @override
  State<ScannerDebug> createState() => _ScannerDebugState();
}

class _ScannerDebugState extends State<ScannerDebug> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScannerViewModel>();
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
