import 'datasource.dart';

class Product {
  final String id;
  final String barcode;
  final String name;
  final String brand;
  final dynamic nutrients;
  final DataSource dataSource;

  Product({
    required this.id,
    required this.barcode,
    required this.name,
    required this.brand,
    required this.nutrients,
    required this.dataSource,
  });
}
