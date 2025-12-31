import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 9: Gender (single select)
class OasisGenderScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisGenderScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<OasisGenderScreen> createState() => _OasisGenderScreenState();
}

class _OasisGenderScreenState extends State<OasisGenderScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 7, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Gender",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      title: "Man",
                      selected: widget.state.gender == "man",
                      onToggle: () {
                        setState(() {
                          widget.state.gender = "man";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      title: "Woman",
                      selected: widget.state.gender == "woman",
                      onToggle: () {
                        setState(() {
                          widget.state.gender = "woman";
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
              child: OasisButton(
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

