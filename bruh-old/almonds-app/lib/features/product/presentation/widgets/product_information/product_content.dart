import 'package:almonds/features/product/domain/providers/nutrients_provider.dart';
import 'package:almonds/features/product/domain/providers/product_provider.dart';
import 'package:almonds/features/product/presentation/widgets/product_chart/product_nutrients_chart.dart';
import 'package:almonds/features/product/presentation/widgets/product_nutrient/product_nutrient.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:almonds/widgets/buttons/save_product_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../scanner/presentation/screens/scanner_screen.dart';
import '../product_nutrients/product_nutrients.dart';

class ProductContent extends StatefulWidget {
  const ProductContent({super.key, required this.product});

  final Product product;

  @override
  State<ProductContent> createState() => _ProductContentState();
}

class _ProductContentState extends State<ProductContent> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<NutrientsProvider>();
    final productProvider = context.watch<ProductProvider>();
    return Padding(
      padding: EdgeInsets.only(top: 30, left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Negative & Positive Nutrients Categories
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
          // Nutritional Chart
          ProductNutritionalChart(
            calories: viewModel.calories,
            salt: viewModel.salt,
            sugar: viewModel.sugar,
            protein: viewModel.protein,
          ),
          SizedBox(height: 20),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            ScannerScreen(),
                        transitionDuration: Duration.zero,
                        reverseTransitionDuration: Duration.zero,
                      ),
                    );
                  },
                  child: Text(
                    "Scan Another",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              Expanded(
                child: SaveProductButton(
                  onSave: () async {
                    productProvider.saveProduct(widget.product);
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
