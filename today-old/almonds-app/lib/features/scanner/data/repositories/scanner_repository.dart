import 'package:almonds/features/scanner/data/usecases/get_product_edanam.dart';

import '../../domain/entities/product.dart';
import '../usecases/get_product_off.dart';

class ScannerRepository {
  Future<Product> getProductByBarcode(String barcode) async {
    // Gets Product Information (Name, Brand, Nutrients)
    Product? product;

    // Calls Open Food Facts API First
    var offResponse = await getProductOFF(barcode);

    if (offResponse != null) {
      product = offResponse;
    }

    return product!;
  }
}
