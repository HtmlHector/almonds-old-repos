import 'package:flutter/material.dart';

class ScannerOverlay extends StatelessWidget {
  final double width;
  final double height;

  const ScannerOverlay({this.width = 340, this.height = 260, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomPaint(
        size: Size(width, height),
        painter: _ScannerPainter(),
      ),
    );
  }
}

class _ScannerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    const double cornerLength = 25;
    const double cornerRadius = 2;

    // Top-left corner
    final tlRect = Rect.fromLTWH(0, 0, cornerRadius * 2, cornerRadius * 2);
    canvas.drawArc(tlRect, 3.14, 1.57, false, paint);
    canvas.drawLine(Offset(cornerRadius, 0), Offset(cornerLength, 0), paint);
    canvas.drawLine(Offset(0, cornerRadius), Offset(0, cornerLength), paint);

    // Top-right corner
    final trRect = Rect.fromLTWH(
      size.width - 2 * cornerRadius,
      0,
      cornerRadius * 2,
      cornerRadius * 2,
    );
    canvas.drawArc(trRect, -1.57, 1.57, false, paint);
    canvas.drawLine(
      Offset(size.width - cornerLength, 0),
      Offset(size.width - cornerRadius, 0),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, cornerRadius),
      Offset(size.width, cornerLength),
      paint,
    );

    // Bottom-left corner
    final blRect = Rect.fromLTWH(
      0,
      size.height - 2 * cornerRadius,
      cornerRadius * 2,
      cornerRadius * 2,
    );
    canvas.drawArc(blRect, 1.57, 1.57, false, paint);
    canvas.drawLine(
      Offset(cornerRadius, size.height),
      Offset(cornerLength, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height - cornerLength),
      Offset(0, size.height - cornerRadius),
      paint,
    );

    // Bottom-right corner
    final brRect = Rect.fromLTWH(
      size.width - 2 * cornerRadius,
      size.height - 2 * cornerRadius,
      cornerRadius * 2,
      cornerRadius * 2,
    );
    canvas.drawArc(brRect, 0, 1.57, false, paint);
    canvas.drawLine(
      Offset(size.width - cornerLength, size.height),
      Offset(size.width - cornerRadius, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, size.height - cornerLength),
      Offset(size.width, size.height - cornerRadius),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
