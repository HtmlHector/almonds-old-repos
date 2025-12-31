import 'package:almonds/features/product/data/usecases/add_product_history.dart';
import 'package:almonds/features/scanner/data/models/product_model.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';

import '../usecases/save_product.dart';

class ProductRepository {
  // Repository to save product to history
  Future<bool> addProductToHistory(Product product) async {
    // Attempts to save product to history
    bool isAdded = await addProductHistoryUseCase(product);

    if (isAdded) {
      return true;
    } else {
      return false;
    }
  }

  // Repository to save product
  Future<bool> saveProduct(Product product) async {
    // Converts product to JSON
    Map<String, dynamic> ProductJson = ProductModel.toJson(product);

    // Attempts to save product to history
    List savedProducts = await saveProductUseCase(ProductJson);

    return savedProducts.any(
      (product) => product['barcode'] == product.barcode,
    );
  }
}
