import 'package:almonds/features/scanner/domain/entities/datasource.dart';

import '../../domain/entities/product.dart';

class ProductModel {
  // Convert API JSON → Product entity
  static Product fromJson(
    String barcode,
    Map<String, dynamic> json,
    String datasource,
  ) {
    Map<String, dynamic> OFFSchema = {
      "id": json['product']['code'],
      "barcode": barcode,
      "name": json['product']['product_name'],
      "brand": json['product']['brands'],
      "nutrients": json['product']['nutriments'],
    };

    return Product(
      id: datasource == "OFF" ? OFFSchema['id'] : OFFSchema['id'],
      barcode: datasource == "OFF"
          ? OFFSchema['barcode']
          : OFFSchema['barcode'],
      name: datasource == "OFF" ? OFFSchema['name'] : OFFSchema['name'],
      brand: datasource == "OFF" ? OFFSchema['brand'] : OFFSchema['brand'],
      nutrients: datasource == "OFF"
          ? OFFSchema['nutrients']
          : OFFSchema['nutrients'],
      dataSource: datasource == "OFF"
          ? DataSource.OpenFoodFacts
          : DataSource.Edanam,
    );
  }

  // Convert Product entity → JSON (if sending to API)
  static Map<String, dynamic> toJson(Product product) {
    return {};
  }
}
