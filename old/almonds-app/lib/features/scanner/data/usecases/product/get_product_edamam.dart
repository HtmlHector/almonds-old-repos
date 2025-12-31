import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../../constants/api/urls.dart';
import '../../../domain/entities/product.dart';
import '../../mappers/product_mapper.dart';

Future<dynamic> getProductEdanam(String barcode) async {
  // Parses OFF URI to Dart
  Uri uri = Uri.parse("${APIUrls.Edamam}$barcode");

  // Performs HTTP Request to get product from ODD
  var response = await http.get(uri);

  // Converts response to Dart Map
  var data = jsonDecode(response.body);

  if (data["error"] != 'not_found') {
    // Maps out JSON From Request to a Dart Model
    Product product = ProductMapper.fromJson(barcode, data, "Edanam");
    return product;
  } else {
    // Product does not exist, returning failure
    return "Non-Existence";
  }
}
