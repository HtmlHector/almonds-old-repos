import 'package:almonds/features/product/presentation/widgets/product_nutrient/product_nutrient.dart';
import 'package:flutter/cupertino.dart';

class NutrientsProvider extends ChangeNotifier {
  double calories = 1;
  double salt = 1;
  double sugar = 1;
  double protein = 1;
  double fiber = 0;
  double saturatedFat = 0;
  double totalFat = 0;
  double transFat = 0;
  double cholesterol = 0;
  double calcium = 0;
  double iron = 0;
  double potassium = 0;

  List<Widget> positiveNutrients = [];
  List<Widget> negativeNutrients = [];

  /// Checks if a nutrient is healthy and adds it to the appropriate list
  void categorizeNutrient(
    String title,
    double value, {
    bool alwaysNegative = false,
  }) {
    if (value <= 0) return;

    final healthy =
        !alwaysNegative &&
        NutrientsProvider.isHealthy(value, nutrientName: title);

    final nutrientWidget = ProductNutrient(
      title: title,
      value: double.parse(value.toStringAsFixed(1)),
    );

    if (healthy) {
      positiveNutrients.add(nutrientWidget);
    } else {
      negativeNutrients.add(nutrientWidget);
    }
  }

  void nutrimentChecker() {
    positiveNutrients.clear();
    negativeNutrients.clear();

    // Negative or health-dependent nutrients
    categorizeNutrient('Calories', calories);
    categorizeNutrient('Salt', salt);
    categorizeNutrient('Sugar', sugar);
    categorizeNutrient('Saturated Fat', saturatedFat);
    categorizeNutrient('Total Fat', totalFat);

    // Always negative if present
    categorizeNutrient('Trans Fat', transFat, alwaysNegative: true);
    categorizeNutrient(
      'Cholesterol',
      cholesterol > 0.05 ? cholesterol : 0,
      alwaysNegative: true,
    );

    // Always positive if present
    categorizeNutrient('Protein', protein);
    categorizeNutrient('Fiber', fiber);
    categorizeNutrient('Calcium', calcium);
    categorizeNutrient('Iron', iron);
    categorizeNutrient('Potassium', potassium);

    notifyListeners();
  }

  static bool isHealthy(double value, {String nutrientName = ''}) {
    if (nutrientName.isEmpty) return value < 15;
    return getNutrientStatus(nutrientName, value)['isHealthy'] as bool;
  }

  // Keep getNutrientStatus as is or simplify using ranges
}

Map<String, dynamic> getNutrientStatus(String nutrientName, double value) {
  final lowerName = nutrientName.toLowerCase();

  Color color;
  bool isHealthy;

  // =========================
  // POSITIVE NUTRIENTS (Higher = Better)
  // =========================
  if (lowerName.contains('protein')) {
    if (value > 10) {
      color = const Color(0xFF10B981); // Dark green
      isHealthy = true;
    } else if (value >= 5) {
      color = const Color(0xFF34D399); // Light green
      isHealthy = true;
    } else if (value >= 2) {
      color = const Color(0xFFF97316); // Orange
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444); // Red
      isHealthy = false;
    }
  } else if (lowerName.contains('fiber') || lowerName.contains('fibre')) {
    if (value > 6) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value >= 3) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value >= 1) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('calcium')) {
    if (value > 240) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value >= 120) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value >= 40) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('iron')) {
    if (value > 4) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value >= 2) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value >= 1) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('potassium')) {
    if (value > 500) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value >= 300) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value >= 100) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  }
  // =========================
  // NEGATIVE NUTRIENTS (Lower = Better)
  // =========================
  else if (lowerName.contains('calorie')) {
    if (value < 150) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value < 250) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value < 400) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('salt') || lowerName.contains('sodium')) {
    double saltValue = lowerName.contains('sodium')
        ? (value * 2.5 / 1000)
        : value;
    if (saltValue < 0.3) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (saltValue < 1.0) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (saltValue < 1.5) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('sugar')) {
    if (value < 5) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value < 12.5) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value < 22.5) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('saturated')) {
    if (value < 1.5) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value < 5.0) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value < 10.0) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('fat') &&
      !lowerName.contains('saturated') &&
      !lowerName.contains('trans')) {
    if (value < 3.0) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value < 17.5) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value < 20.0) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('trans')) {
    if (value == 0) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value < 0.5) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value < 1.0) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('carb')) {
    if (value < 10.0) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value < 30.0) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value < 60.0) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  } else if (lowerName.contains('cholesterol')) {
    if (value < 50) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value < 100) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value < 200) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  }
  // =========================
  // DEFAULT FALLBACK
  // =========================
  else {
    if (value <= 0) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value < 5) {
      color = const Color(0xFF10B981);
      isHealthy = true;
    } else if (value < 15) {
      color = const Color(0xFF34D399);
      isHealthy = true;
    } else if (value < 30) {
      color = const Color(0xFFF97316);
      isHealthy = false;
    } else {
      color = const Color(0xFFEF4444);
      isHealthy = false;
    }
  }

  return {'color': color, 'isHealthy': isHealthy};
}
