import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/info_panel.dart';

/// Screen 11: Affirmation screen (dynamic based on priority)
class AlmondsAffirmationScreen extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsAffirmationScreen({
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
            OnboardingProgressBar(currentStep: 13, totalSteps: 31),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "We can help ${state.whoText} do that.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    InfoPanel(
                      body: "92% of ${state.genderText.isEmpty ? 'users' : state.genderText} discover cleaner swaps in their first week.",
                      tone: InfoPanelTone.success,
                    ),
                    
                    SizedBox(height: 32),
                    
                    // Illustration placeholder
                    Container(
                      width: double.infinity,
                      height: 300,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.lightbulb_outline,
                          size: 80,
                          color: Colors.grey[400],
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

