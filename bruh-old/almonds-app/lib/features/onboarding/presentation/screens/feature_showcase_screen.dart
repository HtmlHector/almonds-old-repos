import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// WIREFRAME: Feature Showcase Screen (Pages 2-4)
/// 
/// Layout:
/// ┌─────────────────────────────────┐
/// │                                 │
/// │                                 │
/// │         [FEATURE ICON]          │
/// │        (Large, Colored)         │
/// │                                 │
/// │                                 │
/// │       Feature Title             │
/// │      (Large Bold Text)          │
/// │                                 │
/// │   Detailed description of the   │
/// │   feature explaining benefits   │
/// │   and how it works for users    │
/// │        (Body Text)              │
/// │                                 │
/// │                                 │
/// │    [Continue Button]            │
/// │        (Primary)                │
/// │                                 │
/// │      ● ○ ○ (Indicators)         │
/// │                                 │
/// └─────────────────────────────────┘

class FeatureShowcaseScreen extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onContinue;

  const FeatureShowcaseScreen({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          
          // Feature Icon
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 90,
              color: color,
            ),
          ),
          
          SizedBox(height: 50),
          
          // Feature Title
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          
          SizedBox(height: 20),
          
          // Feature Description
          Text(
            description,
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: 17,
              color: Colors.grey[600],
              height: 1.6,
            ),
          ),
          
          Spacer(),
          
          // Continue Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Text(
                "Continue",
                style: GoogleFonts.nunito(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          
          SizedBox(height: 40),
        ],
      ),
    );
  }
}

