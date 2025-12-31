import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/testimonial_card.dart';

/// Screen 25: Social proof v2 (ratings)
class OasisRatingsFinalScreen extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisRatingsFinalScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final testimonials = [
      {
        'name': 'Sam R.',
        'quote': "I finally understand what's in my food without doom-scrolling labels.",
        'tag': 'Peace of Mind',
      },
      {
        'name': 'Dani M.',
        'quote': 'The clean swaps alone saved me hours and stopped the guesswork.',
        'tag': 'Must-Have',
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: onBack),
            OnboardingProgressBar(currentStep: 23, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Give us a rating",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 12),
                    
                    Text(
                      "Designed for ${state.genderText.isEmpty ? 'people' : state.genderText} like you · 350,000+ downloads",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    ...testimonials.map((testimonial) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: TestimonialCard(
                          name: testimonial['name'] as String,
                          quote: testimonial['quote'] as String,
                          tag: testimonial['tag'] as String,
                        ),
                      );
                    }),
                    
                    SizedBox(height: 60),
                  ],
                ),
              ),
            ),
            
            Padding(
              padding: EdgeInsets.only(bottom: 32),
              child: OasisButton(
                text: "Next",
                onPressed: onContinue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

