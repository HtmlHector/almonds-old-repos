import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/two_up_compare.dart';

/// Screen 18: Then vs Now (comparison #1 - ketchup)
class OasisThenNow1Screen extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisThenNow1Screen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: onBack),
            OnboardingProgressBar(currentStep: 16, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Avoiding bad ingredients can be tough…",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    TwoUpCompare(
                      leftTitle: "Simple Label",
                      leftBody: "Tomatoes, vinegar, salt",
                      rightTitle: "Modern Label",
                      rightBody: "High fructose corn syrup, natural flavors, preservatives",
                      rightHighlights: [
                        "HFCS",
                        "Artificial preservatives",
                      ],
                      leftImage: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Icon(Icons.fastfood, size: 40),
                        ),
                      ),
                      rightImage: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Icon(Icons.warning, size: 40, color: Color(0xFFEF4444)),
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 60),
                  ],
                ),
              ),
            ),
            
            Padding(
              padding: EdgeInsets.only(bottom: 32),
              child: OasisButton(
                text: "Continue",
                onPressed: onContinue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

