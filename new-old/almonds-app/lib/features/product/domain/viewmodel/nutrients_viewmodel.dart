import 'package:almonds/features/product/presentation/widgets/product_nutrient/product_nutrient.dart';
import 'package:flutter/cupertino.dart';

class NutrientsViewModel extends ChangeNotifier {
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

  // Health status for nutrients that need checking
  bool? caloriesHealthy;
  bool? sodiumHealthy;
  bool? sugarHealthy;
  bool? saturatedFatHealthy;
  bool? totalFatHealthy;

  // Build lists of positive and negative nutrients
  List<Widget> positiveNutrients = [];
  List<Widget> negativeNutrients = [];

  // Checks a nutriment on if its healthy or not
  void nutrimentChecker() {
    // Clear lists to prevent duplicates when method is called multiple times
    positiveNutrients.clear();
    negativeNutrients.clear();

    // Checks for Salt
    caloriesHealthy = isHealthy(calories, nutrientName: 'Calories');

    // Checks for Salt
    sodiumHealthy = isHealthy(salt, nutrientName: 'Salt');

    // Checks for Sugar
    sugarHealthy = isHealthy(sugar, nutrientName: 'Sugar');

    // Checks for Saturated Fat
    saturatedFatHealthy = isHealthy(
      saturatedFat,
      nutrientName: 'Saturated Fat',
    );

    // Checks for total fat
    totalFatHealthy = isHealthy(totalFat, nutrientName: 'Fat');

    notifyListeners();

    // Categorize calories
    if (caloriesHealthy!) {
      positiveNutrients.add(
        ProductNutrient(
          title: "Calories",
          value: double.parse(calories.toStringAsFixed(1)),
        ),
      );
    } else {
      negativeNutrients.add(
        ProductNutrient(
          title: "Calories",
          value: double.parse(calories.toStringAsFixed(1)),
        ),
      );
    }

    // Categorize sodium/salt
    if (sodiumHealthy!) {
      positiveNutrients.add(
        ProductNutrient(
          title: "Salt",
          value: double.parse(salt.toStringAsFixed(1)),
        ),
      );
    } else {
      negativeNutrients.add(
        ProductNutrient(
          title: "Salt",
          value: double.parse(salt.toStringAsFixed(1)),
        ),
      );
    }

    // Categorize sugar
    if (sugarHealthy!) {
      positiveNutrients.add(
        ProductNutrient(
          title: "Sugar",
          value: double.parse(sugar.toStringAsFixed(1)),
        ),
      );
    } else {
      negativeNutrients.add(
        ProductNutrient(
          title: "Sugar",
          value: double.parse(sugar.toStringAsFixed(1)),
        ),
      );
    }

    // Categorize saturated fat
    if (saturatedFat > 0) {
      if (saturatedFatHealthy!) {
        positiveNutrients.add(
          ProductNutrient(
            title: "Saturated Fat",
            value: double.parse(saturatedFat.toStringAsFixed(1)),
          ),
        );
      } else {
        negativeNutrients.add(
          ProductNutrient(
            title: "Saturated Fat",
            value: double.parse(saturatedFat.toStringAsFixed(1)),
          ),
        );
      }
    }

    // Categorize total fat
    if (totalFat > 0) {
      if (totalFatHealthy!) {
        positiveNutrients.add(
          ProductNutrient(
            title: "Total Fat",
            value: double.parse(totalFat.toStringAsFixed(1)),
          ),
        );
      } else {
        negativeNutrients.add(
          ProductNutrient(
            title: "Total Fat",
            value: double.parse(totalFat.toStringAsFixed(1)),
          ),
        );
      }
    }

    // Trans fat - always negative if present
    if (transFat > 0) {
      negativeNutrients.add(
        ProductNutrient(
          title: "Trans Fat",
          value: double.parse(transFat.toStringAsFixed(1)),
        ),
      );
    }

    // Cholesterol - always negative if high
    if (cholesterol > 0.05) {
      // More than 50mg per 100g
      negativeNutrients.add(
        ProductNutrient(
          title: "Cholesterol",
          value: double.parse(cholesterol.toStringAsFixed(1)),
        ),
      );
    }

    // Beneficial nutrients - always positive
    if (protein > 0) {
      positiveNutrients.add(
        ProductNutrient(
          title: "Protein",
          value: double.parse(protein.toStringAsFixed(1)),
        ),
      );
    }

    if (fiber > 0) {
      positiveNutrients.add(
        ProductNutrient(
          title: "Fiber",
          value: double.parse(fiber.toStringAsFixed(1)),
        ),
      );
    }

    if (calcium > 0) {
      positiveNutrients.add(
        ProductNutrient(
          title: "Calcium",
          value: double.parse(calcium.toStringAsFixed(1)),
        ),
      );
    }

    if (iron > 0) {
      positiveNutrients.add(
        ProductNutrient(
          title: "Iron",
          value: double.parse(iron.toStringAsFixed(1)),
        ),
      );
    }

    if (potassium > 0) {
      positiveNutrients.add(
        ProductNutrient(
          title: "Potassium",
          value: double.parse(potassium.toStringAsFixed(1)),
        ),
      );
    }

    notifyListeners();
  }

  static bool isHealthy(double value, {String nutrientName = ''}) {
    if (nutrientName.isEmpty) {
      // Fallback to old logic if no nutrient name provided
      return value < 15;
    }
    return getNutrientStatus(nutrientName, value)['isHealthy'] as bool;
  }

  /// Get color and health status based on nutrient-specific thresholds
  /// Returns a map with 'color' and 'isHealthy' keys
  static Map<String, dynamic> getNutrientStatus(
    String nutrientName,
    double value,
  ) {
    final lowerName = nutrientName.toLowerCase();

    Color color;
    bool isHealthy;

    // POSITIVE NUTRIENTS (Higher = Better)

    // Protein (g per 100g)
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
    }
    // Fiber (g per 100g)
    else if (lowerName.contains('fiber') || lowerName.contains('fibre')) {
      if (value > 6) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value >= 3) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value >= 1) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Calcium (mg per 100g)
    else if (lowerName.contains('calcium')) {
      if (value > 240) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value >= 120) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value >= 40) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Iron (mg per 100g)
    else if (lowerName.contains('iron')) {
      if (value > 4) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value >= 2) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value >= 1) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Potassium (mg per 100g)
    else if (lowerName.contains('potassium')) {
      if (value > 500) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value >= 300) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value >= 100) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // NEGATIVE NUTRIENTS (Lower = Better)
    // Calories (kcal per 100g)
    else if (lowerName.contains('calorie')) {
      if (value < 150) {
        color = const Color(0xFF10B981); // Dark green (very safe)
        isHealthy = true;
      } else if (value < 250) {
        color = const Color(0xFF34D399); // Light green (safe)
        isHealthy = true;
      } else if (value < 400) {
        color = const Color(0xFFF97316); // Orange (bad)
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red (dangerous)
        isHealthy = false;
      }
    }
    // Salt (g per 100g)
    else if (lowerName.contains('salt') || lowerName.contains('sodium')) {
      double saltValue = lowerName.contains('sodium')
          ? (value * 2.5 / 1000)
          : value;

      if (saltValue < 0.3) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (saltValue < 1.0) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (saltValue < 1.5) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Sugar (g per 100g)
    else if (lowerName.contains('sugar')) {
      if (value < 5) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value < 12.5) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value < 22.5) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Saturated Fat (g per 100g)
    else if (lowerName.contains('saturated')) {
      if (value < 1.5) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value < 5.0) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value < 10.0) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Total Fat (g per 100g)
    else if (lowerName.contains('fat') &&
        !lowerName.contains('saturated') &&
        !lowerName.contains('trans')) {
      if (value < 3.0) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value < 17.5) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value < 20.0) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Trans Fat (g per 100g) - WHO recommends 0
    else if (lowerName.contains('trans')) {
      if (value == 0) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value < 0.5) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value < 1.0) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Carbohydrates (g per 100g)
    else if (lowerName.contains('carb')) {
      if (value < 10.0) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value < 30.0) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value < 60.0) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Cholesterol (mg per 100g)
    else if (lowerName.contains('cholesterol')) {
      if (value < 50) {
        color = const Color(0xFF10B981); // Dark green
        isHealthy = true;
      } else if (value < 100) {
        color = const Color(0xFF34D399); // Light green
        isHealthy = true;
      } else if (value < 200) {
        color = const Color(0xFFF97316); // Orange
        isHealthy = false;
      } else {
        color = const Color(0xFFEF4444); // Red
        isHealthy = false;
      }
    }
    // Default fallback for other nutrients
    else {
      if (value <= 0) {
        color = const Color(0xFF10B981);
        isHealthy = true;
      } else {
        if (value < 5) {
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
    }

    return {
      'color': color,
      'isHealthy': isHealthy,
    };
  }
}
