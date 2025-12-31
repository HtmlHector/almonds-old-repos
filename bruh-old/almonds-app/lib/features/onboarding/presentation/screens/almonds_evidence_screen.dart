import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/info_panel.dart';

/// Screen 20: Evidence-based risk framing
class AlmondsEvidenceScreen extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsEvidenceScreen({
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
            OnboardingProgressBar(currentStep: 23, totalSteps: 31),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Ultra-processed diets hit harder than you think.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    InfoPanel(
                      body: (state.gender == "man")
                          ? "Men with ultra-processed diets face ~6× higher odds of low testosterone vs whole-food eaters."
                          : (state.gender == "woman")
                              ? "Women with ultra-processed diets face higher inflammation and hormonal disruption vs whole-food eaters."
                              : "People with ultra-processed diets face significant health risks vs whole-food eaters.",
                      tone: InfoPanelTone.danger,
                    ),
                    
                    SizedBox(height: 16),
                    
                    Text(
                      "Source: peer-reviewed nutritional epidemiology; not medical advice.",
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

