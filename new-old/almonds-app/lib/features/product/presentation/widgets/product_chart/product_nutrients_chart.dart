import 'package:flutter/material.dart';

class ProductNutritionalChart extends StatelessWidget {
  const ProductNutritionalChart({
    super.key,
    required this.calories,
    required this.salt,
    required this.sugar,
    required this.protein,
  });

  final double calories;
  final double salt;
  final double sugar;
  final double protein;

  // Determine if this is a "good" nutrient (protein, fiber) or "watch" nutrient (salt, sugar, calories)
  Color _getValueColor(String title) {
    final lowerTitle = title.toLowerCase();
    if (lowerTitle.contains('protein') || lowerTitle.contains('fiber')) {
      return Colors.green.shade700;
    } else if (lowerTitle.contains('salt') ||
        lowerTitle.contains('sugar') ||
        lowerTitle.contains('saturated')) {
      return Colors.orange.shade700;
    } else if (lowerTitle.contains('calories')) {
      return Colors.blue.shade700;
    }
    return Colors.grey.shade800;
  }

  String _getUnit(String title) {
    final lowerTitle = title.toLowerCase();
    if (lowerTitle.contains('calories') || lowerTitle.contains('energy')) {
      return 'kcal';
    }
    return 'g';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        Padding(
          padding: const EdgeInsets.only(left: 0, bottom: 16),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // SizedBox(width: 12),
              Text(
                "Nutritional Facts",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey.shade900,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
        ),
        // Nutritional Info Container
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white,
                Colors.grey.shade50,
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.grey.shade200,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 16,
                offset: const Offset(0, 4),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 4,
                offset: const Offset(0, 2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              _buildNutritionalInfo("Calories", calories),
              _buildNutritionalInfo("Salt", salt),
              _buildNutritionalInfo("Sugar", sugar),
              _buildNutritionalInfo("Protein", protein),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNutritionalInfo(String title, double value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade100,
            width: 1.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Nutrient Name
          Text(
            title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
              letterSpacing: 0.1,
            ),
          ),
          // Nutrient Value with Unit
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value.toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: _getValueColor(title),
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(width: 4),
              Text(
                _getUnit(title),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade500,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
