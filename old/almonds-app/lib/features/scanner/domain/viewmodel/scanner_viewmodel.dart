import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:flutter/cupertino.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/config/app_config.dart';
import '../../data/repositories/product_repository.dart';

class ScannerViewModel extends ChangeNotifier {
  bool isScannerEnabled = true;
  bool hasProductBeenFetched = false;
  Product? product;

  // Barcode Scanner Controller
  MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.unrestricted,
  );

  Future<void> captureBarcodeDebug(result) async {
    // For IOS Debugging Only!
    if (AppConfig.isDesktopDebugEnabled) {
      // Gets product from barcode
      Product _product = await ProductRepository.get(result);

      product = _product;

      hasProductBeenFetched = true;

      notifyListeners();

      return;
    }
  }

  // Handles barcode Capture
  Future<void> captureBarcode(result) async {
    if (isScannerEnabled) {
      // Disable immediately to prevent multiple scans
      isScannerEnabled = false;

      // Assigns barcode to variable
      final barcode = result.barcodes.first.rawValue;

      // Gets product from barcode
      Product _product = await ProductRepository.get(barcode);

      product = _product;

      notifyListeners();

      isScannerEnabled = true;
    } else {
      // print("Scanner has been disabled");
    }
  }
}
