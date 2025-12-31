import 'package:almonds/features/product/presentation/widgets/main/product_content.dart';
import 'package:almonds/features/scanner/presentation/widgets/product_bottom_sheet.dart';
import 'package:flutter/material.dart';

import '../../../../widgets/misc/draw_handle.dart';
import '../../../../widgets/navigation/tab_navigation.dart';
import '../../../scanner/domain/entities/product.dart';
import '../widgets/main/product_preview.dart';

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

class _ProductScreenState extends State<ProductScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: widget.scrollController,
      padding: EdgeInsets.only(top: 10),
      children: [
        // Draw Handle Bar Widget
        DrawHandle(),

        // Product Preview
        ProductPreview(product: widget.product),

        SizedBox(height: 40),

        // Product Content (Expanded View)
        ProductContent(),
      ],
    );
  }
}
