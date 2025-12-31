import 'package:almonds/features/scanner/data/usecases/product/get_product_edamam.dart';

import '../../domain/entities/product.dart';
import '../usecases/product/get_product_off.dart';

class ProductRepository {
  // Gets Product Information (Name, Brand, Etc)
  static Future<Product> get(String barcode) async {
    // Gets product metadata (Name, Brand, Ingredients)
    dynamic offProduct = await getProductOFF(barcode);

    if (offProduct == "Non-Existence") {
      //  Product does not exist on OFF, Trying Edanam
      dynamic edanamProduct = await getProductEdanam(barcode);
    }

    return offProduct;
  }

  static void getNutrients() {}
}
