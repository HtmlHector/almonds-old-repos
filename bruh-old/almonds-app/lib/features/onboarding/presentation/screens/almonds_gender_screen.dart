import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 9: Gender (single select)
class AlmondsGenderScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsGenderScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsGenderScreen> createState() => _AlmondsGenderScreenState();
}

class _AlmondsGenderScreenState extends State<AlmondsGenderScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 11, totalSteps: 31),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    SizedBox(height: 32),

                    Text(
                      "What is your Gender?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      iconData: Icons.man,
                      title: "Male",
                      selected: widget.state.gender == "man",
                      onToggle: () {
                        setState(() {
                          widget.state.gender = "man";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.woman,
                      title: "Female",
                      selected: widget.state.gender == "woman",
                      onToggle: () {
                        setState(() {
                          widget.state.gender = "woman";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.help_outline,
                      title: "Prefer Not to Answer",
                      selected: widget.state.gender == "prefer_not_to_answer",
                      onToggle: () {
                        setState(() {
                          widget.state.gender = "prefer_not_to_answer";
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
                onPressed: widget.state.gender != null ? widget.onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

