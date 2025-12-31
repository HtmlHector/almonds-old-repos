import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Question #3: Why do you want to be healthy?
class AlmondsWhyHealthyScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsWhyHealthyScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsWhyHealthyScreen> createState() => _AlmondsWhyHealthyScreenState();
}

class _AlmondsWhyHealthyScreenState extends State<AlmondsWhyHealthyScreen> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header and progress bar are now managed by parent onboarding flow
            SizedBox(height: 100), // Space for fixed header and progress bar

            SizedBox(height: 32),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Question # centered, bigger by 1.7x (0.9 size)
                    Center(
                      child: Text(
                        "Question #1",
                        style: GoogleFonts.inter(
                          fontSize: 27.54, // 30.6 * 0.9 = 27.54
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 12),
                    
                    // Question content
                    Text(
                      "Why do you want to be healthy?",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      index: 1,
                      title: "To feel better and have more energy",
                      selected: _selected == "energy",
                      onToggle: () {
                        setState(() {
                          _selected = "energy";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 2,
                      title: "To look and feel more confident",
                      selected: _selected == "confident",
                      onToggle: () {
                        setState(() {
                          _selected = "confident";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 3,
                      title: "To prevent future health issues",
                      selected: _selected == "prevent",
                      onToggle: () {
                        setState(() {
                          _selected = "prevent";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 4,
                      title: "To live a longer, fuller life",
                      selected: _selected == "longer",
                      onToggle: () {
                        setState(() {
                          _selected = "longer";
                        });
                      },
                    ),
                    
                    SizedBox(height: 60),
                  ],
                ),
              ),
            ),
            
            Padding(
              padding: EdgeInsets.only(bottom: 32),
              child: AlmondsButton(
                text: "Next",
                onPressed: _selected != null ? widget.onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
