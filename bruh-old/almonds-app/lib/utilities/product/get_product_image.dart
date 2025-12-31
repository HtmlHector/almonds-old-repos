import 'dart:convert';

import 'package:almonds/constants/api/keys.dart';
import 'package:almonds/constants/api/urls.dart';
import 'package:http/http.dart' as http;

Future<String> getProductImage(
  String name,
  String brand,
) async {
  String input = "${name} ${brand}";
  String output = input.split(' ').join('+');

  Uri searchApiUri = Uri.parse(
    "${APIUrls.SearchAPI}q=${output + "transparent+background"}&api_key=${APIKeys.SearchAPI}",
  );

  print('🔍 Fetching image from: $searchApiUri');

  var searchApiResponse = await http.get(searchApiUri);

  // Check if response is successful
  if (searchApiResponse.statusCode != 200) {
    print('❌ API request failed with status: ${searchApiResponse.statusCode}');
    throw Exception(
      'Failed to fetch image: HTTP ${searchApiResponse.statusCode}',
    );
  }

  var searchApiData = jsonDecode(searchApiResponse.body);

  // Null-safe access to nested data
  if (searchApiData == null) {
    print('❌ API response is null');
    throw Exception('API response is null');
  }

  if (searchApiData["images"] == null) {
    print('❌ No images found in API response');
    print('Response data: $searchApiData');
    throw Exception('No images found in API response');
  }

  if (searchApiData["images"] is! List ||
      (searchApiData["images"] as List).length < 2) {
    print('❌ Insufficient images in response (need at least 2)');
    throw Exception('Insufficient images in API response');
  }

  var imageData = searchApiData["images"][1];
  if (imageData == null ||
      imageData["original"] == null ||
      imageData["original"]["link"] == null) {
    print('❌ Image data structure is invalid');
    throw Exception('Invalid image data structure');
  }

  var imageUrl = imageData["original"]["link"] as String;
  print('✅ Successfully fetched image URL: $imageUrl');

  return imageUrl;
}
