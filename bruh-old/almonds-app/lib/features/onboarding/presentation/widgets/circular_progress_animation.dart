import 'package:flutter/material.dart';
import 'dart:math' as math;

class CircularProgressAnimation extends StatefulWidget {
  final double progress; // 0.0 to 1.0
  final String label;
  final String subLabel;
  final double size;
  final double strokeWidth;

  const CircularProgressAnimation({
    super.key,
    required this.progress,
    required this.label,
    required this.subLabel,
    this.size = 120,
    this.strokeWidth = 12,
  });

  @override
  State<CircularProgressAnimation> createState() => _CircularProgressAnimationState();
}

class _CircularProgressAnimationState extends State<CircularProgressAnimation> {
  // No animation needed - we use the progress value directly from parent

  @override
  Widget build(BuildContext context) {
    // Use progress directly from widget
    final currentProgress = widget.progress.clamp(0.0, 1.0);
    final percentage = (currentProgress * 100).round();
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Circular progress bar with gradient
        SizedBox(
          width: widget.size,
          height: widget.size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background circle (dark track)
              CustomPaint(
                size: Size(widget.size, widget.size),
                painter: CircularProgressPainter(
                  progress: 1.0, // Full circle as background
                  strokeWidth: widget.strokeWidth,
                  color: Colors.grey[300]!,
                  useGradient: false,
                ),
              ),
              // Animated progress circle with gradient
              CustomPaint(
                size: Size(widget.size, widget.size),
                painter: CircularProgressPainter(
                  progress: currentProgress,
                  strokeWidth: widget.strokeWidth,
                  color: Colors.green,
                  useGradient: true,
                ),
              ),
              // Percentage text - 0.8x size
              Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: 41.6, // 52 * 0.8
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
        
        SizedBox(height: 24),
        
        // Main label - 0.8x size
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 28.8, // 36 * 0.8
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        
        SizedBox(height: 8),
        
        // Sub-label - 0.8x size
        Text(
          widget.subLabel,
          style: TextStyle(
            fontSize: 17.6, // 22 * 0.8
            fontWeight: FontWeight.w400,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}

class CircularProgressPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color color;
  final bool useGradient;

  CircularProgressPainter({
    required this.progress,
    required this.strokeWidth,
    required this.color,
    required this.useGradient,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    
    // Draw the progress arc
    final paint = Paint()
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    if (useGradient && progress > 0) {
      // Create gradient from green to teal
      // Use SweepGradient with proper angle range
      // SweepGradient doesn't use startAngle/endAngle - it uses center and angle parameters
      final rect = Rect.fromCircle(center: center, radius: radius);
      
      // Create a sweep gradient that goes around the circle - solid green
      // SweepGradient uses Alignment, not Offset for center
      final gradient = SweepGradient(
        startAngle: -math.pi / 2, // Start at top
        endAngle: -math.pi / 2 + (2 * math.pi * progress), // End based on progress
        colors: [
          Color(0xFF10B981), // Green
          Color(0xFF22C55E), // Brighter green
          Color(0xFF10B981), // Green (back to original for smooth loop)
        ],
        stops: [0.0, 0.5, 1.0],
      );
      
      paint.shader = gradient.createShader(rect);
    } else {
      paint.color = color;
    }

    // Draw the arc (starting from top, going clockwise)
    final startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;
    
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.color != color ||
        oldDelegate.useGradient != useGradient;
  }
}
