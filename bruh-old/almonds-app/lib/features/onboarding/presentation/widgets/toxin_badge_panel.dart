import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Clean pill-shaped toxin badge component
class ToxinBadge extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color textColor;
  final Color iconColor;

  const ToxinBadge({
    super.key,
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.textColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(9999), // Fully rounded pill
        border: Border.all(
          color: textColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: iconColor,
          ),
          SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: textColor,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}

/// Panel displaying grouped toxin status badges
class ToxinBadgePanel extends StatelessWidget {
  const ToxinBadgePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey[200]!,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title with caution symbol
          Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: Color(0xFFDC2626),
                size: 24,
              ),
              SizedBox(width: 8),
              Text(
                "Detected Toxins",
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 12),
          
          // Subtitle
          Text(
            "We maintain the largest independent database of lab-verified food products.",
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Color(0xFF6B7280),
              height: 1.4,
            ),
          ),
          
          SizedBox(height: 16),
          
          // Badge rows - compact
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.start,
            children: [
              // Heavy Metals (Red) - filled dangerous icon
              ToxinBadge(
                label: "Heavy Metals",
                icon: Icons.dangerous,
                backgroundColor: Color(0xFFFFEBEE),
                textColor: Color(0xFFDC2626),
                iconColor: Color(0xFFDC2626),
              ),
              
              // Industrial Chemicals (Purple) - filled warning
              ToxinBadge(
                label: "Industrial Chemicals",
                icon: Icons.warning_rounded,
                backgroundColor: Color(0xFFFCE4EC),
                textColor: Color(0xFF9333EA),
                iconColor: Color(0xFF9333EA),
              ),
              
              // Plasticizers (Orange) - filled drop for toxic liquid
              ToxinBadge(
                label: "Plasticizers",
                icon: Icons.water_drop,
                backgroundColor: Color(0xFFFFF3E0),
                textColor: Color(0xFFEA580C),
                iconColor: Color(0xFFEA580C),
              ),
              
              // Additives (Yellow) - filled science/chemical icon
              ToxinBadge(
                label: "Additives",
                icon: Icons.science,
                backgroundColor: Color(0xFFFFFDE7),
                textColor: Color(0xFFCA8A04),
                iconColor: Color(0xFFCA8A04),
              ),
              
              // Colorants (Red) - bolt for danger
              ToxinBadge(
                label: "Colorants",
                icon: Icons.bolt,
                backgroundColor: Color(0xFFFFEBEE),
                textColor: Color(0xFFDC2626),
                iconColor: Color(0xFFDC2626),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

