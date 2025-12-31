import 'package:almonds/features/product/presentation/widgets/description/product_description.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:flutter/material.dart';

class ProductPreview extends StatefulWidget {
  ProductPreview({super.key, required this.product});

  final Product product;

  @override
  State<ProductPreview> createState() => _ProductPreviewState();
}

class _ProductPreviewState extends State<ProductPreview> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 10,
      ),
      child: ProductDescription(
        name: widget.product.name,
        brand: widget.product.brand,
        score: 20,
      ),
    );
  }
}
