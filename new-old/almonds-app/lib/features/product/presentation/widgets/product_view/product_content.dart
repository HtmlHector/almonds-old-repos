import 'package:almonds/features/product/domain/viewmodel/nutrients_viewmodel.dart';
import 'package:almonds/features/product/presentation/widgets/product_nutrients/product_nutrients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../domain/viewmodel/product_viewmodel.dart';
import '../product_chart/product_nutrients_chart.dart';
import '../product_nutrient/product_nutrient.dart';

class ProductContent extends StatefulWidget {
  const ProductContent({super.key});

  @override
  State<ProductContent> createState() => _ProductContentState();
}

class _ProductContentState extends State<ProductContent> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<NutrientsViewModel>();

    return Padding(
      padding: EdgeInsets.only(top: 30, left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 30,
            children: [
              if (viewModel.negativeNutrients.isNotEmpty)
                ProductNutrients(
                  title: "Negatives",
                  viewModel.negativeNutrients,
                ),
              if (viewModel.positiveNutrients.isNotEmpty)
                ProductNutrients(
                  title: "Positives",
                  viewModel.positiveNutrients,
                ),
            ],
          ),
          SizedBox(height: 20),

          ProductNutritionalChart(
            calories: 20,
            salt: 20,
            sugar: 20,
            protein: 20,
          ),
        ],
      ),
    );
  }
}
