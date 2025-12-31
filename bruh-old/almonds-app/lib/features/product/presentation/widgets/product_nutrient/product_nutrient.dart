import 'package:almonds/features/product/domain/providers/nutrient_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../gauge.dart';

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
    final viewModel = context.read<NutrientProvider>();
    viewModel.getIndicatorColor(widget.title, widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<NutrientProvider>();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        spacing: 28,
        children: [
          Column(
            spacing: 20,
            children: [
              Row(
                spacing: 10,
                children: [
                  // Content
                  Expanded(
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            Text(
                              widget.title,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.3,
                                color: Colors.grey.shade800,
                                height: 1.2,
                              ),
                            ),
                            Text(
                              "Very low minimal potassium",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade500,
                                letterSpacing: -0.1,
                                height: 1.3,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        Spacer(),
                        Container(
                          child: Row(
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
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(165, 230, 230, 230),
                ),
                height: 1,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
