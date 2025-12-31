import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:flutter/material.dart';

import '../product_description/product_description.dart';

class ProductPreview extends StatelessWidget {
  const ProductPreview({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 10,
      ),
      child: ProductDescription(
        name: product.name,
        brand: product.brand,
        score: product.score!,
        product: product,
      ),
    );
  }
}
