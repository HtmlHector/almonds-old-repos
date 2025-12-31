import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/two_up_compare.dart';

/// Screen 24: 7-day value proposition
class AlmondsValuePropScreen extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsValuePropScreen({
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
            AlmondsHeader(showBackButton: true, onBackPressed: onBack),
            OnboardingProgressBar(currentStep: 27, totalSteps: 31),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      state.priority == "energy"
                          ? "Feel more energy in just 7 days"
                          : state.priority == "family"
                              ? "Protect your family in just 7 days"
                              : "Feel the difference in just 7 days",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    TwoUpCompare(
                      leftTitle: "Before",
                      leftBody: "",
                      rightTitle: "After",
                      rightBody: "",
                      leftHighlights: [
                        "Additives hiding in 'healthy' brands",
                        "Bloating, brain fog, energy crashes",
                        "Wasted time decoding labels",
                      ],
                      rightHighlights: [
                        "Up to 95% of harmful additives filtered*",
                        "2× faster grocery trips—no guesswork",
                        "Clearer energy & easier digestion",
                      ],
                    ),
                    
                    SizedBox(height: 16),
                    
                    Text(
                      "*Early pilot survey, 2025.",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    
                    SizedBox(height: 60),
                  ],
                ),
              ),
            ),
            
            Padding(
              padding: EdgeInsets.only(bottom: 32),
              child: AlmondsButton(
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

