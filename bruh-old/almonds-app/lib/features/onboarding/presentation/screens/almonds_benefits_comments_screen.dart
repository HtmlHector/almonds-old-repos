import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/almonds_button.dart';
import '../widgets/almonds_header.dart';
import '../../domain/models/onboarding_state.dart';

class AlmondsBenefitsCommentsScreen extends StatelessWidget {
  final OnboardingState state;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsBenefitsCommentsScreen({
    super.key,
    required this.state,
    required this.onContinue,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AlmondsHeader(showBackButton: true, onBackPressed: onBack),
            
            SizedBox(height: 40),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "What Our Users Say",
                      style: GoogleFonts.inter(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    SizedBox(height: 32),
                    
                    _buildTestimonial(
                      "Sarah M.",
                      "⭐⭐⭐⭐⭐",
                      "\"I've lost 15 pounds and my energy is through the roof! Almonds helped me identify all the hidden sugars and chemicals I was consuming.\"",
                      "assets/images/avatar1.png",
                    ),
                    
                    SizedBox(height: 24),
                    
                    _buildTestimonial(
                      "Mike R.",
                      "⭐⭐⭐⭐⭐",
                      "\"My digestive issues completely disappeared after using Almonds for 2 months. I can't believe how much better I feel.\"",
                      "assets/images/avatar2.png",
                    ),
                    
                    SizedBox(height: 24),
                    
                    _buildTestimonial(
                      "Jennifer L.",
                      "⭐⭐⭐⭐⭐",
                      "\"Finally, an app that tells me the truth about food! My skin cleared up and I sleep so much better now.\"",
                      "assets/images/avatar3.png",
                    ),
                    
                    SizedBox(height: 24),
                    
                    _buildTestimonial(
                      "David K.",
                      "⭐⭐⭐⭐⭐",
                      "\"Shopping used to take forever. Now I scan, see the rating, and make confident choices in seconds. Game changer!\"",
                      "assets/images/avatar4.png",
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

  Widget _buildTestimonial(String name, String stars, String quote, String avatarPath) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xFF8B4513),
                child: Text(
                  name[0],
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              
              SizedBox(width: 12),
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    
                    Text(
                      stars,
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          SizedBox(height: 16),
          
          Text(
            quote,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}