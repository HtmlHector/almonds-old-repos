import '../../../../utilities/formatters/capitalize_everyword.dart';
import '../../domain/entities/product.dart';

class ProductMapper {
  // Convert API JSON → Product entity
  static Product fromJson(
    String barcode,
    Map<String, dynamic> json,
    String datasource,
  ) {
    // Map<String, dynamic> EdanamSchema = {
    //   "id": json["hints"][0]["food"]["foodId"],
    //   "barcode": barcode,
    //   "name": json["hints"][0]["food"]["label"],
    //   "brand": json["hints"][0]["food"]["brand"],
    // };

    Map<String, dynamic> OFFSchema = {
      "id": json['product']['code'],
      "barcode": barcode,
      "name": json['product']['product_name'],
      "brand": json['product']['brands'],
    };

    return Product(
      id: datasource == "OFF" ? OFFSchema['id'] : OFFSchema['id'],
      barcode: datasource == "OFF"
          ? OFFSchema['barcode']
          : OFFSchema['barcode'],
      name: datasource == "OFF" ? OFFSchema['name'] : OFFSchema['name'],
      brand: datasource == "OFF" ? OFFSchema['brand'] : OFFSchema['brand'],
      ingredients: [],
    );
  }

  // Convert Product entity → JSON (if sending to API)
  static Map<String, dynamic> toJson(Product product) {
    return {};
  }
}
