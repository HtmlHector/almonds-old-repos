import 'package:almonds/features/product/presentation/widgets/nutritional_gauge.dart';
import 'package:flutter/material.dart';

class NutritionalInfo extends StatefulWidget {
  const NutritionalInfo({super.key});

  @override
  State<NutritionalInfo> createState() => _NutritionalInfoState();
}

class _NutritionalInfoState extends State<NutritionalInfo> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        spacing: 18,
        children: [
          Row(
            spacing: 16,
            children: [
              Expanded(
                child: Column(
                  spacing: 20,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          spacing: 10,
                          children: [
                            Image.asset(
                              "assets/images/nutrition/sugar.png",
                              height: 30,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Fiber",
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  "Excellent amount of fiber",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          spacing: 10,
                          children: [
                            Text(
                              '2g',
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.grey,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            ClipOval(
                              child: Container(
                                height: 16,
                                width: 16,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    NutritionalGauge(
                      value: 350, // Your nutrient value
                      height: 8, // Optional: bar height
                      showLabels: true, // Optional: show/hide labels
                      nutrientType: 'calorie',
                    ),
                  ],
                ),
              ),
            ],
          ),

          Container(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 230, 230, 230),
            ),
            height: 1,
          ),
        ],
      ),
    );
  }
}
