import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Green circular rating badge for product scores
class RatingsBadge extends StatelessWidget {
  final int value;

  const RatingsBadge({
    super.key,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Color(0xFF22C55E).withValues(alpha: 0.1),
        shape: BoxShape.circle,
        border: Border.all(color: Color(0xFF22C55E), width: 2),
      ),
      child: Center(
        child: Text(
          "$value",
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xFF22C55E),
          ),
        ),
      ),
    );
  }
}

