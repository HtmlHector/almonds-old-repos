import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Two-up comparison component for "Then vs Now" screens
class TwoUpCompare extends StatelessWidget {
  final String leftTitle;
  final String leftBody;
  final String rightTitle;
  final String rightBody;
  final Widget? leftImage;
  final Widget? rightImage;
  final List<String>? leftHighlights;
  final List<String>? rightHighlights;

  const TwoUpCompare({
    super.key,
    required this.leftTitle,
    required this.leftBody,
    required this.rightTitle,
    required this.rightBody,
    this.leftImage,
    this.rightImage,
    this.leftHighlights,
    this.rightHighlights,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildSide(
            title: leftTitle,
            body: leftBody,
            image: leftImage,
            highlights: leftHighlights,
            isLeft: true,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: _buildSide(
            title: rightTitle,
            body: rightBody,
            image: rightImage,
            highlights: rightHighlights,
            isLeft: false,
          ),
        ),
      ],
    );
  }

  Widget _buildSide({
    required String title,
    required String body,
    Widget? image,
    List<String>? highlights,
    required bool isLeft,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isLeft ? Colors.grey[300]! : Color(0xFFEF4444),
          width: isLeft ? 1 : 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (image != null) ...[
            image,
            SizedBox(height: 12),
          ],
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8),
          Text(
            body,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: Color(0xFF6B7280),
              height: 1.4,
            ),
          ),
          if (highlights != null && highlights.isNotEmpty) ...[
            SizedBox(height: 12),
            ...highlights.map((highlight) {
              return Padding(
                padding: EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Icon(
                      isLeft ? Icons.check_circle_outline : Icons.warning_amber_rounded,
                      size: 16,
                      color: isLeft ? Colors.grey[600] : Color(0xFFEF4444),
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        highlight,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: isLeft ? Colors.grey[600] : Color(0xFFEF4444),
                          fontWeight: isLeft ? FontWeight.normal : FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ],
      ),
    );
  }
}

