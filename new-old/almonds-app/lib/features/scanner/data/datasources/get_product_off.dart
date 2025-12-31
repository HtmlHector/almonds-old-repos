import 'dart:convert';

import 'package:almonds/features/scanner/data/models/product_model.dart';
import 'package:http/http.dart' as http;

import '../../../../../constants/api/urls.dart';
import '../../domain/entities/product.dart';

Future<dynamic> getProductOFF(String barcode) async {
  // Parses OFF URI to Dart
  Uri uri = Uri.parse("${APIUrls.OpenFoodFacts}/$barcode");

  // Performs HTTP Request to get product from ODD
  var response = await http.get(uri);

  // Converts response to Dart Map
  var data = jsonDecode(response.body);

  if (data["status"] != 0) {
    // Maps out JSON From Request to a Dart Model
    Product product = ProductModel.fromJson(barcode, data, "OFF");
    return product;
  } else {
    // Product does not exist, returning failure
    return "Non-Existence";
  }
}
