import 'package:almonds/features/product/domain/providers/nutrients_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../widgets/misc/draw_handle.dart';
import '../../../scanner/domain/entities/product.dart';
import '../widgets/product_information/product_content.dart';
import '../widgets/product_information/product_preview.dart';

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
  void initState() {
    // TODO: implement initState
    super.initState();

    final provider = context.read<NutrientsProvider>();

    provider.calories =
        (widget.product.nutrients["energy-kcal_100g"] as num?)?.toDouble() ??
        0.0;
    provider.salt =
        (widget.product.nutrients["salt_100g"] as num?)?.toDouble() ?? 0.0;
    provider.sugar =
        (widget.product.nutrients["sugars_100g"] as num?)?.toDouble() ?? 0.0;
    provider.protein =
        (widget.product.nutrients["proteins_100g"] as num?)?.toDouble() ?? 0.0;
    provider.fiber =
        (widget.product.nutrients["fiber_100g"] as num?)?.toDouble() ?? 0.0;
    provider.saturatedFat =
        (widget.product.nutrients["saturated-fat_100g"] as num?)?.toDouble() ??
        0.0;
    provider.totalFat =
        (widget.product.nutrients["fat_100g"] as num?)?.toDouble() ?? 0.0;
    provider.transFat =
        (widget.product.nutrients["trans-fat_100g"] as num?)?.toDouble() ?? 0.0;

    // Defer the nutrimentChecker call until after the initial build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.nutrimentChecker();
    });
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
        ProductContent(product: widget.product),
      ],
    );
  }
}
