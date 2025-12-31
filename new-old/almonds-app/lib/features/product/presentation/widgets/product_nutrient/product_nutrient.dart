import 'package:almonds/features/product/domain/viewmodel/nutrient_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../product_nutrient_gauge/product_nutrient_gauge.dart';

class ProductNutrient extends StatefulWidget {
  const ProductNutrient({super.key, required this.title, required this.value});

  final String title;
  final double value;

  @override
  State<ProductNutrient> createState() => _ProductNutrientState();
}

class _ProductNutrientState extends State<ProductNutrient> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final viewModel = context.read<NutrientViewModel>();
    viewModel.getIndicatorColor(widget.title, widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<NutrientViewModel>();
    return Column(
      spacing: 20,
      children: [
        Row(
          spacing: 14,
          children: [
            if (widget.title == "Calories")
              Image.asset(
                "assets/images/nutrition/calories.png",
                height: 26,
              ),
            if (widget.title == "Sugar")
              Image.asset(
                "assets/images/nutrition/sugar.png",
                height: 26,
              ),
            if (widget.title == "Fiber")
              Image.asset(
                "assets/images/nutrition/fiber.png",
                height: 26,
              ),
            if (widget.title == "Protein")
              Image.asset(
                "assets/images/nutrition/protein.png",
                height: 26,
              ),
            if (widget.title == "Saturated Fat")
              Image.asset(
                "assets/images/nutrition/sat_fat.png",
                height: 26,
              ),
            if (widget.title == "Salt")
              Image.asset(
                "assets/images/nutrition/salt.png",
                height: 26,
              ),
            if (widget.title == "Total Fat")
              Image.asset(
                "assets/images/nutrition/salt.png",
                height: 26,
              ),
            Expanded(
              child: Column(
                spacing: 25,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    spacing: 24,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "Very low minimal potassium",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          Text(
                            "${widget.value.round().toString()}${viewModel.getUnit(widget.title)}",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          ClipOval(
                            child: Container(
                              height: 12,
                              width: 12,
                              color: viewModel.indicatorColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        NutritionalGauge(color: viewModel.indicatorColor, value: widget.value),
        Container(
          decoration: BoxDecoration(
            color: Color.fromARGB(165, 230, 230, 230),
          ),
          height: 1,
        ),
      ],
    );
  }
}
