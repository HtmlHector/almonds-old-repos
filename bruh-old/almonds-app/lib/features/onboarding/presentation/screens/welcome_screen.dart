import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// WIREFRAME: Welcome Screen (First Page)
///
/// Layout:
/// ┌─────────────────────────────────┐
/// │                                 │
/// │         [APP LOGO/ICON]         │
/// │           (Large)               │
/// │                                 │
/// │         Almonds App             │
/// │      (Large Bold Title)         │
/// │                                 │
/// │   Your Personal Health Guide    │
/// │      (Subtitle/Tagline)         │
/// │                                 │
/// │                                 │
/// │   Scan. Learn. Live Healthier.  │
/// │        (Description)            │
/// │                                 │
/// │                                 │
/// │    [Get Started Button]         │
/// │         (Primary)               │
/// │                                 │
/// └─────────────────────────────────┘

class WelcomeScreen extends StatelessWidget {
  final VoidCallback onContinue;

  const WelcomeScreen({
    super.key,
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

          // App Logo/Icon
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              color: Colors.green[100],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.spa_outlined,
              size: 80,
              color: Colors.green[700],
            ),
          ),

          SizedBox(height: 40),

          // App Name
          Text(
            "Almonds App",
            style: GoogleFonts.nunito(
              fontSize: 42,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),

          SizedBox(height: 12),

          // Tagline
          Text(
            "Your Personal Health Guide",
            style: GoogleFonts.nunito(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),

          SizedBox(height: 30),

          // Description
          Text(
            "Scan. Learn. Live Healthier.",
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: 16,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),

          Spacer(),

          // Get Started Button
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
                "Get Started",
                style: GoogleFonts.nunito(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}

