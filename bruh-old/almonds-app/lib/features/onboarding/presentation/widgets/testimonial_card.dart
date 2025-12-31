import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Testimonial card component
class TestimonialCard extends StatelessWidget {
  final String name;
  final String quote;
  final String? tag;
  final int stars;

  const TestimonialCard({
    super.key,
    required this.name,
    required this.quote,
    this.tag,
    this.stars = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (tag != null) ...[
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Color(0xFF8B4513).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                tag!,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF8B4513),
                ),
              ),
            ),
            SizedBox(height: 12),
          ],
          Text(
            quote,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              ...List.generate(stars, (index) {
                return Icon(
                  Icons.star,
                  size: 16,
                  color: Colors.amber[700],
                );
              }),
              SizedBox(width: 8),
              Text(
                "— $name",
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

