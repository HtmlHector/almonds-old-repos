import 'package:flutter/cupertino.dart';

class NutrientViewModel extends ChangeNotifier {
  Color indicatorColor = Color.fromARGB(255, 20, 20, 29);

  String getUnit(String title) {
    final lowerTitle = title.toLowerCase();
    if (lowerTitle.contains('calorie')) {
      return 'Cal';
    } else if (lowerTitle.contains('fat') ||
        lowerTitle.contains('protein') ||
        lowerTitle.contains('carb') ||
        lowerTitle.contains('salt') ||
        lowerTitle.contains('sugar')) {
      return 'g';
    } else if (lowerTitle.contains('sodium') ||
        lowerTitle.contains('cholesterol') ||
        lowerTitle.contains('potassium')) {
      return 'mg';
    }
    return ''; // Default to no unit
  }

  void getIndicatorColor(String name, double value) {
    final lowerName = name.toLowerCase();

    void set(Color c, bool healthy) {
      indicatorColor = c;
    }

    // -------- POSITIVE NUTRIENTS --------

    if (lowerName.contains('protein')) {
      if (value > 10) return set(const Color(0xFF10B981), true);
      if (value >= 5) return set(const Color(0xFF34D399), true);
      if (value >= 2) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    if (lowerName.contains('fiber') || lowerName.contains('fibre')) {
      if (value > 6) return set(const Color(0xFF10B981), true);
      if (value >= 3) return set(const Color(0xFF34D399), true);
      if (value >= 1) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    if (lowerName.contains('calcium')) {
      if (value > 240) return set(const Color(0xFF10B981), true);
      if (value >= 120) return set(const Color(0xFF34D399), true);
      if (value >= 40) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    if (lowerName.contains('iron')) {
      if (value > 4) return set(const Color(0xFF10B981), true);
      if (value >= 2) return set(const Color(0xFF34D399), true);
      if (value >= 1) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    if (lowerName.contains('potassium')) {
      if (value > 500) return set(const Color(0xFF10B981), true);
      if (value >= 300) return set(const Color(0xFF34D399), true);
      if (value >= 100) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    // -------- NEGATIVE NUTRIENTS --------

    if (lowerName.contains('calorie')) {
      if (value < 150) return set(const Color(0xFF10B981), true);
      if (value < 250) return set(const Color(0xFF34D399), true);
      if (value < 400) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    if (lowerName.contains('salt') || lowerName.contains('sodium')) {
      final saltValue = lowerName.contains('sodium')
          ? value * 2.5 / 1000
          : value;

      if (saltValue < 0.3) return set(const Color(0xFF10B981), true);
      if (saltValue < 1.0) return set(const Color(0xFF34D399), true);
      if (saltValue < 1.5) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    if (lowerName.contains('sugar')) {
      if (value < 5) return set(const Color(0xFF10B981), true);
      if (value < 12.5) return set(const Color(0xFF34D399), true);
      if (value < 22.5) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    if (lowerName.contains('saturated')) {
      if (value < 1.5) return set(const Color(0xFF10B981), true);
      if (value < 5.0) return set(const Color(0xFF34D399), true);
      if (value < 10.0) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    if (lowerName.contains('fat') &&
        !lowerName.contains('saturated') &&
        !lowerName.contains('trans')) {
      if (value < 3.0) return set(const Color(0xFF10B981), true);
      if (value < 17.5) return set(const Color(0xFF34D399), true);
      if (value < 20.0) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }

    if (lowerName.contains('trans')) {
      if (value == 0) return set(const Color(0xFF10B981), true);
      if (value < 0.5) return set(const Color(0xFF34D399), true);
      if (value < 1.0) return set(const Color(0xFFF97316), false);
      return set(const Color(0xFFEF4444), false);
    }
  }
}
