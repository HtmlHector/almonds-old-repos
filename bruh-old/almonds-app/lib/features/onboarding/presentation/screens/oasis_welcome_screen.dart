import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/oasis_button.dart';

/// Screen 1: Welcome Screen
/// WIREFRAME: Centered logo, title, image placeholder, Get Started button
class OasisWelcomeScreen extends StatelessWidget {
  final VoidCallback onContinue;

  const OasisWelcomeScreen({
    super.key,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 40),
            
            // Logo
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Color(0xFF8B4513).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.water_drop,
                size: 50,
                color: Color(0xFF8B4513),
              ),
            ),
            
            SizedBox(height: 24),
            
            // Title
            Text(
              "Welcome to Oasis",
              style: GoogleFonts.inter(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
            
            SizedBox(height: 40),
            
            // Image Placeholder (9:16 aspect ratio)
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      children: [
                        // Gradient fade bottom
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          height: 100,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.white,
                                  Colors.white.withValues(alpha: 0),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Placeholder content
                        Center(
                          child: Icon(
                            Icons.phone_iphone,
                            size: 120,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 32),
            
            // Get Started Button
            OasisButton(
              text: "Get Started",
              onPressed: onContinue,
            ),
            
            SizedBox(height: 16),
            
            // Secondary Text
            TextButton(
              onPressed: () {
                // TODO: Navigate to sign in
              },
              child: Text(
                "Already have an account?",
                style: GoogleFonts.inter(
                  fontSize: 15,
                  color: Color(0xFFB0B0B0),
                ),
              ),
            ),
            
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

