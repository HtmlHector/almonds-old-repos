import 'package:almonds/features/scanner/data/repositories/product_repository.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:almonds/utilities/device/haptic_feedback.dart';
import 'package:flutter/cupertino.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../constants/config/app_config.dart';

class ScannerProvider extends ChangeNotifier {
  bool isScannerEnabled = true;
  bool hasProductBeenFetched = false;
  Product? product;

  ProductRepository repository = ProductRepository();

  // Barcode Scanner Controller
  MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.unrestricted,
  );

  Future<void> captureBarcodeDebug(result) async {
    // For IOS Debugging Only!
    if (AppConfig.isBarcodeDebugEnabled) {
      // Attempts to fetch product from database
      Product? _product = await repository.getProductByBarcode(result);

      // Checks
      if (_product != null) {
        product = _product;
      }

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

      // Attempts to fetch product from database
      Product? _product = await repository.getProductByBarcode(barcode);

      if (_product != null) {
        product = _product;
      }

      notifyListeners();

      isScannerEnabled = true;
    } else {
      // print("Scanner has been disabled");
    }
  }
}
