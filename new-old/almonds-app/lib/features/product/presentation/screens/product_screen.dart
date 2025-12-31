import 'package:almonds/features/product/domain/viewmodel/nutrients_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../widgets/misc/draw_handle.dart';
import '../../../scanner/domain/entities/product.dart';
import '../../domain/viewmodel/product_viewmodel.dart';
import '../widgets/product_view/product_content.dart';
import '../widgets/product_view/product_preview.dart';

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

    final viewModel = context.read<NutrientsViewModel>();

    viewModel.calories =
        (widget.product.nutrients["energy-kcal_100g"] as num?)?.toDouble() ??
        0.0;
    viewModel.salt =
        (widget.product.nutrients["salt_100g"] as num?)?.toDouble() ?? 0.0;
    viewModel.sugar =
        (widget.product.nutrients["sugars_100g"] as num?)?.toDouble() ?? 0.0;
    viewModel.protein =
        (widget.product.nutrients["proteins_100g"] as num?)?.toDouble() ?? 0.0;
    viewModel.fiber =
        (widget.product.nutrients["fiber_100g"] as num?)?.toDouble() ?? 0.0;
    viewModel.saturatedFat =
        (widget.product.nutrients["saturated-fat_100g"] as num?)?.toDouble() ??
        0.0;
    viewModel.totalFat =
        (widget.product.nutrients["fat_100g"] as num?)?.toDouble() ?? 0.0;
    viewModel.transFat =
        (widget.product.nutrients["trans-fat_100g"] as num?)?.toDouble() ?? 0.0;

    // Defer the nutrimentChecker call until after the initial build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.nutrimentChecker();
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
        ProductContent(),
      ],
    );
  }
}
