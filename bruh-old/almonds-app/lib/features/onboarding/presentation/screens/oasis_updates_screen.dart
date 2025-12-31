import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';

/// Screen 5: Stay updated on product quality
/// WIREFRAME: Header, progress (4/7), title, subtitle, image grid, toggle, Continue, "Not now" link
class OasisUpdatesScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisUpdatesScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<OasisUpdatesScreen> createState() => _OasisUpdatesScreenState();
}

class _OasisUpdatesScreenState extends State<OasisUpdatesScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 3, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    // Title
                    Text(
                      "Stay on top of product quality",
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
                      "If a brand changes ingredients, you'll know.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Color(0xFF808080),
                        height: 1.5,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    // Image Grid (2 rows x 3 columns)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.2,
                      ),
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Center(
                              child: Icon(
                                Icons.article,
                                size: 30,
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    
                    SizedBox(height: 32),
                    
                    // Toggle
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              "Yes, email me",
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Switch(
                            value: widget.state.emailUpdates,
                            onChanged: (value) {
                              setState(() {
                                widget.state.emailUpdates = value;
                              });
                            },
                            activeColor: Color(0xFF8B4513), // Oasis brown
                          ),
                          SizedBox(width: 16),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 60), // Space for sticky button
                  ],
                ),
              ),
            ),
            
            // Sticky Continue Button
            Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: OasisButton(
                text: "Continue",
                onPressed: widget.onContinue,
              ),
            ),
            
            // Secondary Link
            TextButton(
              onPressed: widget.onContinue,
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

