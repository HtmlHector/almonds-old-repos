import 'dart:ui';

/// Get color and health status based on nutrient-specific thresholds
/// Returns a map with 'color' and 'isHealthy' keys
Map<String, dynamic> getNutrientStatus(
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
