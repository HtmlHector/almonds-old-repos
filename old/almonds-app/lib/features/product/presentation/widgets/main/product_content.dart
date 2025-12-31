import 'package:almonds/features/product/presentation/widgets/nutrients/negative_nutrients.dart';
import 'package:almonds/features/product/presentation/widgets/nutrients/positive_nutrients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../domain/viewmodel/product_viewmodel.dart';

class ProductContent extends StatefulWidget {
  const ProductContent({super.key});

  @override
  State<ProductContent> createState() => _ProductContentState();
}

class _ProductContentState extends State<ProductContent> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductViewModel>();

    return Padding(
      padding: EdgeInsets.only(top: 30, left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 30,
            children: [
              if (viewModel.negativeNutrients.isEmpty) NegativeNutrients([]),
              if (viewModel.positiveNutrients.isEmpty) PositiveNutrients([]),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
