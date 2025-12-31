import 'package:almonds/features/scanner/data/repositories/scanner_repository.dart';
import 'package:almonds/features/scanner/domain/entities/datasource.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:flutter/cupertino.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerProvider extends ChangeNotifier {
  bool isScannerEnabled = true;
  Product? product;
  ScannerRepository repository = ScannerRepository();

  // Barcode Scanner Controller
  MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.unrestricted,
  );

  // Handles barcode Capture
  Future<void> captureBarcode(result) async {
    if (isScannerEnabled) {
      // Disable immediately to prevent multiple scans
      isScannerEnabled = false;

      // Assigns barcode to variable
      final barcode = result.barcodes.first.rawValue;

      // Calls repository to fetch product via barcode
      Product _product = await repository.getProductByBarcode(barcode);

      product = _product;

      notifyListeners();
    }
  }
}
