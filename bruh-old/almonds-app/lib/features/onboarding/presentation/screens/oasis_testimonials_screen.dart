import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';

/// Screen 6: Spread the word (Testimonials)
/// WIREFRAME: Header, progress (5/7), title, subtitle, rating section, testimonials cards, Rate button, "Not now"
class OasisTestimonialsScreen extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisTestimonialsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final testimonials = [
      {
        'name': 'Sarah M.',
        'text': 'Oasis has completely changed how I shop. I feel so much more confident in my choices!',
        'rating': 5,
      },
      {
        'name': 'Michael T.',
        'text': 'Finally, an app that actually tests products independently. Trustworthy and reliable.',
        'rating': 5,
      },
      {
        'name': 'Emma L.',
        'text': 'Love discovering healthier options I never knew existed. Game changer!',
        'rating': 5,
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: onBack),
            OnboardingProgressBar(currentStep: 4, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    // Title
                    Text(
                      state.whoShops == "family"
                          ? "Families trust Oasis"
                          : state.gender == "man"
                              ? "Men trust Oasis"
                              : state.gender == "woman"
                                  ? "Women trust Oasis"
                                  : "People like you trust Oasis",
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
                      "5.0 average rating",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Color(0xFF808080),
                        height: 1.5,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    // Rating Section
                    Container(
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.star_rounded,
                                color: Colors.amber[700],
                                size: 32,
                              ),
                              SizedBox(width: 8),
                              Text(
                                "5.0",
                                style: GoogleFonts.inter(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(width: 4),
                              Text(
                                "Avg rating",
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  color: Color(0xFF808080),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Text(
                            state.gender == "man"
                                ? "100,000+ men in our community"
                                : state.gender == "woman"
                                    ? "100,000+ women in our community"
                                    : "100,000+ community",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Color(0xFF808080),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    // Testimonials List
                    ...testimonials.map((testimonial) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 16),
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey[200]!),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                // Profile picture placeholder
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    testimonial['name'] as String,
                                    style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            Text(
                              testimonial['text'] as String,
                              style: GoogleFonts.inter(
                                fontSize: 15,
                                color: Colors.black87,
                                height: 1.5,
                              ),
                            ),
                            SizedBox(height: 12),
                            // Stars
                            Row(
                              children: List.generate(
                                testimonial['rating'] as int,
                                (index) => Icon(
                                  Icons.star,
                                  size: 16,
                                  color: Colors.amber[700],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    
                    SizedBox(height: 60), // Space for sticky button
                  ],
                ),
              ),
            ),
            
            // Sticky Rate Button
            Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: OasisButton(
                text: "Rate Oasis",
                onPressed: onContinue,
              ),
            ),
            
            // Secondary Link
            TextButton(
              onPressed: onContinue,
              child: Text(
                "Not now",
                style: GoogleFonts.inter(
                  fontSize: 15,
                  color: Color(0xFF808080),
                ),
              ),
            ),
            
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

