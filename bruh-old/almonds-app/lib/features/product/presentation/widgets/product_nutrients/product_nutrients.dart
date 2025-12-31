import 'package:flutter/material.dart';

class ProductNutrients extends StatelessWidget {
  const ProductNutrients(
    this.productNutrients, {
    super.key,
    required this.title,
  });

  final List<Widget> productNutrients;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color.fromARGB(255, 36, 38, 40),
          ),
        ),
        const SizedBox(height: 28),
        Column(
          spacing: 20,
          children: productNutrients,
        ),
      ],
    );
  }
}
