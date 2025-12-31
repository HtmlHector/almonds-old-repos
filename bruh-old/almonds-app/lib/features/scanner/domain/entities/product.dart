import 'datasource.dart';

class Product {
  final String id;
  final String barcode;
  final String name;
  final String brand;
  String? image;
  final dynamic? nutrients;
  final dynamic? additives;
  int? score;
  final DataSource dataSource;

  Product({
    required this.id,
    required this.barcode,
    required this.name,
    required this.brand,
    required this.dataSource,
    this.nutrients,
    this.additives,
    this.score,
    this.image,
  });
}

class NutrientSet {
  final double calories;

  NutrientSet({required this.calories});
}
