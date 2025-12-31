import 'package:flutter/cupertino.dart';

class NutrientViewModel extends ChangeNotifier {
  /// Get nutrient-specific breakpoints based on health thresholds per 100g
  /// Returns [0, low, moderate, high, very_high]
  List<double> _getNutrientBreakpoints(String nutrientType) {
    final lowerType = nutrientType.toLowerCase();

    // NEGATIVE NUTRIENTS (Lower = Better)
    if (lowerType.contains('sugar')) {
      // Sugar thresholds per 100g
      return [0, 5, 12.5, 22.5, 45];
    } else if (lowerType.contains('salt') || lowerType.contains('sodium')) {
      // Salt thresholds per 100g
      return [0, 0.3, 1.0, 1.5, 3.0];
    } else if (lowerType.contains('saturated')) {
      // Saturated fat thresholds per 100g
      return [0, 1.5, 5.0, 10.0, 20.0];
    } else if (lowerType.contains('fat') && !lowerType.contains('saturated')) {
      // Total fat thresholds per 100g
      return [0, 3.0, 17.5, 20.0, 40.0];
    } else if (lowerType.contains('calorie')) {
      // Calories thresholds per 100g
      // 🟢 Green: 0-100 (Low - very healthy)
      // 🟡 Light Green: 101-200 (Moderate - acceptable)
      // 🟠 Orange: 201-300 (High - eat in moderation)
      // 🔴 Red: 301+ (Very High - energy-dense, limit intake)
      return [0, 100, 200, 300, 600];
    } else if (lowerType.contains('trans')) {
      // Trans fat thresholds per 100g (should be 0)
      return [0, 0, 0.5, 1.0, 2.0];
    } else if (lowerType.contains('cholesterol')) {
      // Cholesterol thresholds per 100g (mg)
      return [0, 50, 100, 200, 400];
    } else if (lowerType.contains('carb')) {
      // Carbohydrates thresholds per 100g
      return [0, 10, 30, 60, 120];
    }
    // POSITIVE NUTRIENTS (Higher = Better) - reversed color scheme
    else if (lowerType.contains('protein')) {
      // Protein thresholds per 100g
      return [0, 2, 5, 10, 20];
    } else if (lowerType.contains('fiber') || lowerType.contains('fibre')) {
      // Fiber thresholds per 100g
      return [0, 1, 3, 6, 12];
    } else if (lowerType.contains('calcium')) {
      // Calcium thresholds per 100g (mg)
      return [0, 40, 120, 240, 480];
    } else if (lowerType.contains('iron')) {
      // Iron thresholds per 100g (mg)
      return [0, 1, 2, 4, 8];
    } else if (lowerType.contains('potassium')) {
      // Potassium thresholds per 100g (mg)
      return [0, 100, 300, 500, 1000];
    }
    // Default generic thresholds
    else {
      return [0, 5, 15, 30, 60];
    }
  }
}
