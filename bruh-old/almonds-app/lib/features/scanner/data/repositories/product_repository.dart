import 'package:almonds/features/scanner/data/usecases/get_product_off.dart';
import 'package:almonds/features/scanner/data/usecases/scoring/off_scoring.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';

import '../../domain/entities/datasource.dart';

class ProductRepository {
  // First checks Open Food Facts for product data
  Future<Product?> getProductByBarcode(String barcode) async {
    // Gets Product Information (Name, Brand, Nutrients)
    Product? product = await getProductOFF(barcode);

    if (product?.dataSource == DataSource.OPENFOODFACTS) {
      int score = getProductScore(product!);
      product.score = score;
    }

    return product;
  }

  static int getProductScore(Product product) {
    int score = 0;
    if (product.dataSource == DataSource.OPENFOODFACTS) {
      // S
      int nutritionalScore = getOffScore(
        calories: (product.nutrients["energy-kcal_100g"] ?? 0).toDouble(),
        sugar: (product.nutrients["sugars_100g"] ?? 0).toDouble(),
        salt: (product.nutrients["salt_100g"] ?? 0).toDouble(),
        saturatedFat: (product.nutrients["saturated-fat_100g"] ?? 0).toDouble(),
        transFat: (product.nutrients["trans-fat_100g"] ?? 0).toDouble(),
        fiber: (product.nutrients["fiber_100g"] ?? 0).toDouble(),
        protein: (product.nutrients["proteins_100g"] ?? 0).toDouble(),
        additivesRaw: product.additives,
      );

      score = nutritionalScore;
    }

    return score;
  }
}
