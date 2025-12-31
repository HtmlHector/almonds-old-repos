import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum InfoPanelTone { neutral, success, warning, danger }

class InfoPanel extends StatelessWidget {
  final String? title;
  final String? badge;
  final String body;
  final InfoPanelTone tone;
  final List<String>? items;

  const InfoPanel({
    super.key,
    this.title,
    this.badge,
    required this.body,
    this.tone = InfoPanelTone.neutral,
    this.items,
  });

  Color get _backgroundColor {
    switch (tone) {
      case InfoPanelTone.success:
        return Color(0xFFECFDF5);
      case InfoPanelTone.warning:
        return Color(0xFFFEF3C7);
      case InfoPanelTone.danger:
        return Color(0xFFFEE2E2);
      case InfoPanelTone.neutral:
        return Color(0xFFF4F6F8);
    }
  }

  Color get _borderColor {
    switch (tone) {
      case InfoPanelTone.success:
        return Color(0xFF22C55E);
      case InfoPanelTone.warning:
        return Color(0xFFF59E0B);
      case InfoPanelTone.danger:
        return Color(0xFFEF4444);
      case InfoPanelTone.neutral:
        return Colors.grey[300]!;
    }
  }

  Color get _textColor {
    switch (tone) {
      case InfoPanelTone.success:
        return Color(0xFF065F46);
      case InfoPanelTone.warning:
        return Color(0xFF92400E);
      case InfoPanelTone.danger:
        return Color(0xFF991B1B);
      case InfoPanelTone.neutral:
        return Colors.black87;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _borderColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (badge != null) ...[
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _borderColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                badge!,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 12),
          ],
          if (title != null) ...[
            Text(
              title!,
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: _textColor,
              ),
            ),
            SizedBox(height: 8),
          ],
          Text(
            body,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: _textColor,
              height: 1.5,
            ),
          ),
          if (items != null && items!.isNotEmpty) ...[
            SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: items!.map((item) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: _borderColor),
                  ),
                  child: Text(
                    item,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _textColor,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}

