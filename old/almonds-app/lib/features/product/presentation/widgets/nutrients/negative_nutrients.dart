import 'package:almonds/features/product/presentation/widgets/nutritional_info.dart';
import 'package:flutter/material.dart';

class NegativeNutrients extends StatelessWidget {
  const NegativeNutrients(this.negativeNutrients, {super.key});

  final List<Widget> negativeNutrients;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Negatives",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 20),
        Column(
          spacing: 16,
          children: [
            NutritionalInfo(),
            NutritionalInfo(),
            NutritionalInfo(),
          ],
        ),
      ],
    );
  }
}
