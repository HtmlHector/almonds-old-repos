import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/almonds_button.dart';

/// Testimonial Screen 2 (after affirmation)
class AlmondsTestimonial2Screen extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsTestimonial2Screen({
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
            
            SizedBox(height: 40),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    // Profile Picture
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey[300],
                        border: Border.all(color: Colors.grey[400]!, width: 2),
                      ),
                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: Colors.grey[600],
                      ),
                    ),
                    
                    SizedBox(height: 16),
                    
                    // Name
                    Text(
                      "Michael R.",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 8),
                    
                    // 5 Stars
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return Icon(
                          Icons.star,
                          color: Color(0xFFFFD700),
                          size: 24,
                        );
                      }),
                    ),
                    
                    SizedBox(height: 24),
                    
                    // Quote
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Text(
                        "The clean swaps alone saved me hours and stopped the guesswork. Now I know exactly what to buy at the grocery store.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.black87,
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

