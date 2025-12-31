import 'package:flutter/material.dart';
import 'dart:math' as math;

/// A Yuka-style gauge for nutrient values per 100g
/// Supports nutrient-specific health thresholds
class NutritionalGauge extends StatelessWidget {
  const NutritionalGauge({
    super.key,
    required this.value,
    this.nutrientType = 'generic',
    this.height = 8,
    this.showLabels = true,
    required this.color,
  });

  final double value;
  final String nutrientType; // e.g., 'sugar', 'salt', 'fat', 'protein'
  final double height;
  final bool showLabels;
  final Color color;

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
    } else if (lowerType.contains('calories')) {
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

  /// Calculate breakpoints based on nutrient type and value
  List<double> _calculateBreakpoints(double maxValue) {
    List<double> baseBreakpoints = _getNutrientBreakpoints(nutrientType);

    // If value is much smaller than the predefined thresholds, scale them down
    // For example, if salt threshold is [0, 0.3, 1.0, 1.5, 3.0] but value is 0.1,
    // scale it down to something like [0, 0.05, 0.1, 0.15, 0.2]
    double predefinedMax = baseBreakpoints[4];

    if (maxValue < baseBreakpoints[1]) {
      // Value is smaller than the first threshold, scale everything down
      double scaleFactor = maxValue / baseBreakpoints[1];

      // Scale all breakpoints proportionally
      List<double> scaledBreakpoints = [];
      for (int i = 0; i < baseBreakpoints.length; i++) {
        double scaled =
            baseBreakpoints[i] * scaleFactor * 1.5; // 1.5 to give some headroom
        scaledBreakpoints.add(_roundToNiceNumber(scaled));
      }

      // Ensure the last breakpoint is larger than the value
      if (scaledBreakpoints[4] <= maxValue) {
        scaledBreakpoints[4] = _roundToNiceNumber(maxValue * 1.5);
      }

      return scaledBreakpoints;
    }

    // If value exceeds the predefined max, extend the scale
    if (maxValue > predefinedMax) {
      double extendedMax = _roundToNiceNumber(maxValue * 1.2);
      baseBreakpoints[4] = extendedMax;
    }

    return baseBreakpoints;
  }

  /// Round a number to a "nice" value for display
  double _roundToNiceNumber(double value) {
    if (value <= 0) return 0;

    // For very small values (< 0.1), round to nearest 0.01, 0.02, 0.05
    if (value < 0.1) {
      if (value <= 0.01) return 0.01;
      if (value <= 0.02) return 0.02;
      if (value <= 0.05) return 0.05;
      return 0.1;
    }

    // For small values (0.1 - 1), round to nearest 0.1, 0.2, 0.5
    if (value < 1) {
      if (value <= 0.2) return 0.2;
      if (value <= 0.5) return 0.5;
      return 1.0;
    }

    // For values 1-10, round to nearest 1, 2, 5
    if (value < 10) {
      if (value <= 2) return 2;
      if (value <= 5) return 5;
      return 10;
    }

    // Get the magnitude (power of 10)
    int magnitude = (math.log(value) / math.ln10).floor();
    double power = math.pow(10, magnitude).toDouble();

    // Normalize to 0-10 range
    double normalized = value / power;

    // Round to nice intervals
    double nice;
    if (normalized <= 1) {
      nice = 1;
    } else if (normalized <= 2) {
      nice = 2;
    } else if (normalized <= 5) {
      nice = 5;
    } else {
      nice = 10;
    }

    return nice * power;
  }

  /// Format a number for display with appropriate decimal places
  String _formatNumber(double num) {
    // For very small numbers (< 1), show up to 2 decimal places
    if (num < 1 && num > 0) {
      String formatted = num.toStringAsFixed(2);
      // Remove trailing zeros
      formatted = formatted.replaceAll(RegExp(r'0+$'), '');
      formatted = formatted.replaceAll(RegExp(r'\.$'), '');
      return formatted;
    }

    // For numbers 1-10, show 1 decimal place if needed
    if (num < 10) {
      if (num == num.toInt()) {
        return num.toInt().toString();
      }
      String formatted = num.toStringAsFixed(1);
      // Remove trailing .0
      return formatted.replaceAll(RegExp(r'\.0$'), '');
    }

    // For larger numbers, show as integers
    if (num == num.toInt()) {
      return num.toInt().toString();
    }

    // Default: show 1 decimal place and remove trailing zeros
    return num.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
  }

  /// Calculate the position (0.0 to 1.0) of the value on the gauge
  /// Maps threshold-based values to equal-width segments on the bar
  double _calculatePosition(double value, List<double> breakpoints) {
    if (breakpoints.isEmpty || breakpoints.last <= 0) return 0;

    // Clamp value to max
    double clampedValue = value.clamp(0, breakpoints.last);

    // Each segment is 25% of the bar (equal widths)
    double segmentWidth = 0.25;

    // Find which zone the value falls into based on threshold breakpoints
    for (int i = 0; i < breakpoints.length - 1; i++) {
      double zoneStart = breakpoints[i];
      double zoneEnd = breakpoints[i + 1];

      if (clampedValue >= zoneStart && clampedValue <= zoneEnd) {
        // Calculate progress within this zone (0.0 to 1.0)
        double zoneProgress = (zoneEnd - zoneStart) > 0
            ? (clampedValue - zoneStart) / (zoneEnd - zoneStart)
            : 0;

        // Map to equal-width segment on the bar
        double segmentStart = i * segmentWidth;
        return segmentStart + (zoneProgress * segmentWidth);
      }
    }

    return 1.0; // At or beyond max
  }

  /// Check if nutrient is beneficial (higher = better)
  bool _isBeneficialNutrient(String nutrientType) {
    final lowerType = nutrientType.toLowerCase();
    return lowerType.contains('protein') ||
        lowerType.contains('fiber') ||
        lowerType.contains('fibre') ||
        lowerType.contains('calcium') ||
        lowerType.contains('iron') ||
        lowerType.contains('potassium');
  }

  /// Get color for each segment based on safety classification
  /// For negative nutrients: Green (safe) → Red (dangerous)
  /// For positive nutrients: Light Green → Dark Green (more = better)
  Color _getSegmentColor(int index) {
    bool isBeneficial = _isBeneficialNutrient(nutrientType);

    if (isBeneficial) {
      // Green gradient for beneficial nutrients (more = better)
      // All green shades to show these are always positive
      switch (index) {
        case 0:
          return const Color(0xFFA5D6A7); // Very light green - Low
        case 1:
          return const Color(0xFF66BB6A); // Light green - Moderate
        case 2:
          return const Color(0xFF4CAF50); // Medium green - Good
        case 3:
          return const Color(0xFF2E7D32); // Dark green - Excellent
        default:
          return Colors.grey;
      }
    } else {
      // Normal colors for negative nutrients (less = better)
      switch (index) {
        case 0:
          return const Color(0xFF00C853); // Green - Safe
        case 1:
          return const Color(0xFFCDDC39); // Yellow-Green - Moderate
        case 2:
          return const Color(0xFFF97316); // Orange - Warning
        case 3:
          return const Color(0xFFEF4444); // Red - Dangerous
        default:
          return Colors.grey;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    List<double> breakpoints = _calculateBreakpoints(value);
    double position = _calculatePosition(value, breakpoints);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The gauge bar with indicator
        SizedBox(
          height: 20,
          child: LayoutBuilder(
            builder: (context, constraints) {
              double barWidth = constraints.maxWidth;
              double indicatorLeft =
                  (barWidth * position) - 4; // Center the indicator

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  // The segmented bar
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: height,
                      child: Row(
                        children: List.generate(4, (index) {
                          return Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: _getSegmentColor(index),
                                borderRadius: BorderRadius.horizontal(
                                  left: index == 0
                                      ? Radius.circular(4)
                                      : Radius.zero,
                                  right: index == 3
                                      ? Radius.circular(4)
                                      : Radius.zero,
                                ),
                              ),
                              // Add a small gap between segments
                              margin: EdgeInsets.only(
                                right: index < 3 ? 2 : 0,
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),

                  // Triangle indicator
                  Positioned(
                    left: indicatorLeft.clamp(0, barWidth - 14),
                    top: -6,
                    child: CustomPaint(
                      size: const Size(14, 10),
                      painter: _TrianglePainter(
                        color: color,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),

        // Labels - show all breakpoints (start and end of each segment)
        if (showLabels) ...[
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildLabel(_formatNumber(breakpoints[0])),
              _buildLabel(_formatNumber(breakpoints[1])),
              _buildLabel(_formatNumber(breakpoints[2])),
              _buildLabel(_formatNumber(breakpoints[3])),
              _buildLabel(_formatNumber(breakpoints[4]) + '+'),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        color: Colors.grey[600],
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

/// Custom painter for the triangle indicator
class _TrianglePainter extends CustomPainter {
  final Color color;

  _TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width / 2, size.height) // Bottom center (point)
      ..lineTo(0, 0) // Top left
      ..lineTo(size.width, 0) // Top right
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_TrianglePainter oldDelegate) =>
      color != oldDelegate.color;
}
