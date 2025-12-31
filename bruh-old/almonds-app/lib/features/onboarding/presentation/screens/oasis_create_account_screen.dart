import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';

/// Screen 7: Create account to save progress
/// WIREFRAME: Header, progress full (6/7), title, subtitle, Google/Apple/Email buttons
class OasisCreateAccountScreen extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const OasisCreateAccountScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: onBack),
            OnboardingProgressBar(currentStep: 5, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Title
                    Text(
                      "Create account to save progress",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 16),
                    
                    // Subtitle
                    Text(
                      "Save your products and get personalized recommendations.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Color(0xFF808080),
                        height: 1.5,
                      ),
                    ),
                    
                    SizedBox(height: 48),
                    
                    // Google Button
                    OasisButton(
                      text: "Continue with Google",
                      isSecondary: true,
                      icon: Icon(
                        Icons.g_mobiledata,
                        size: 24,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        // TODO: Google sign in
                        onContinue();
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    // Apple Button
                    OasisButton(
                      text: "Continue with Apple",
                      icon: Icon(
                        Icons.apple,
                        size: 24,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        // TODO: Apple sign in
                        onContinue();
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    // Email Button (Tertiary)
                    TextButton(
                      onPressed: () {
                        // TODO: Email sign up
                        onContinue();
                      },
                      child: Text(
                        "Continue with email",
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF808080),
                        ),
                      ),
                    ),
                  ],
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

