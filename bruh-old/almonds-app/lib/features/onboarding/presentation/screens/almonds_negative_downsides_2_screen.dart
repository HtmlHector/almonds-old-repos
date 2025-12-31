import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/almonds_button.dart';
import '../widgets/almonds_header.dart';
import '../../domain/models/onboarding_state.dart';

class AlmondsNegativeDownsides2Screen extends StatelessWidget {
  final OnboardingState state;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsNegativeDownsides2Screen({
    super.key,
    required this.state,
    required this.onContinue,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFEF2F2),
      body: SafeArea(
        child: Column(
          children: [
            AlmondsHeader(showBackButton: true, onBackPressed: onBack),
            
            SizedBox(height: 60),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Color(0xFFDC2626),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.trending_down,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    Text(
                      "Don't Let Poor Food\nChoices Control Your Life",
                      style: GoogleFonts.inter(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFDC2626),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    SizedBox(height: 24),
                    
                    Text(
                      "Every unhealthy choice compounds over time. The longer you wait, the harder it becomes to reverse the damage.",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF7F1D1D),
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    SizedBox(height: 40),
                    
                    Container(
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Color(0xFFDC2626).withValues(alpha: 0.3)),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFDC2626).withValues(alpha: 0.1),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            "The Downward Spiral",
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFDC2626),
                            ),
                          ),
                          
                          SizedBox(height: 20),
                          
                          _buildProgressiveIssue("Month 1", "Increased cravings for processed foods"),
                          _buildProgressiveIssue("Month 3", "Noticeable weight gain and energy dips"),
                          _buildProgressiveIssue("Month 6", "Digestive issues and skin problems"),
                          _buildProgressiveIssue("Year 1+", "Chronic health conditions develop"),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFDC2626).withValues(alpha: 0.1),
                            Color(0xFFEF4444).withValues(alpha: 0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Color(0xFFDC2626).withValues(alpha: 0.2)),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "💔",
                            style: TextStyle(fontSize: 32),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Don't become another statistic. Take control of your health today.",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFDC2626),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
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
                text: "Show Me the Solution",
                onPressed: onContinue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressiveIssue(String timeframe, String issue) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Color(0xFFDC2626),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              timeframe,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              issue,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }
}