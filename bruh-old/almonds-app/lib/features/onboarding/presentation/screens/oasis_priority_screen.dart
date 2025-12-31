import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 10: Top priority (single select)
class OasisPriorityScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisPriorityScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<OasisPriorityScreen> createState() => _OasisPriorityScreenState();
}

class _OasisPriorityScreenState extends State<OasisPriorityScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 8, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "What is your #1 priority?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      title: "Eat and live healthier",
                      selected: widget.state.priority == "healthier",
                      onToggle: () {
                        setState(() {
                          widget.state.priority = "healthier";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      title: "Boost my energy and mood",
                      selected: widget.state.priority == "energy",
                      onToggle: () {
                        setState(() {
                          widget.state.priority = "energy";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      title: "Eat out without second-guessing",
                      selected: widget.state.priority == "eatout",
                      onToggle: () {
                        setState(() {
                          widget.state.priority = "eatout";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      title: "Feel confident about what I feed my family",
                      selected: widget.state.priority == "family",
                      onToggle: () {
                        setState(() {
                          widget.state.priority = "family";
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
                onPressed: widget.state.priority != null ? widget.onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

