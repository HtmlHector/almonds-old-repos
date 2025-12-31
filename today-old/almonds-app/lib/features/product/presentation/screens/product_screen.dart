import 'package:almonds/features/product/presentation/widgets/product_information/product_preview.dart';
import 'package:almonds/widgets/misc/bottom_sheet_handle.dart';
import 'package:flutter/material.dart';

import '../../../scanner/domain/entities/product.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({
    super.key,
    required this.scrollController,
    required this.product,
  });

  final ScrollController scrollController;
  final Product product;

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(top: 10),
      controller: widget.scrollController,
      children: [
        BottomSheetHandle(),

        // Product Preview
        ProductPreview(),
      ],
    );
  }
}
