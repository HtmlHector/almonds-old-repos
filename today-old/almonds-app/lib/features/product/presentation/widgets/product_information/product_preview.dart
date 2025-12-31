import 'package:flutter/material.dart';

import '../product_description/product_description.dart';

class ProductPreview extends StatefulWidget {
  const ProductPreview({super.key});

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
      child: ProductDescription(),
    );
  }
}
