import 'package:flutter/material.dart';

class PositiveNutrients extends StatelessWidget {
  const PositiveNutrients(this.positiveNutrients, {super.key});

  final List<Widget> positiveNutrients;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // const Text(
        //   "Positives",
        //   style: TextStyle(
        //     fontSize: 26,
        //     fontWeight: FontWeight.w700,
        //   ),
        // ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 24,
            children: positiveNutrients,
          ),
        ),
      ],
    );
  }
}
