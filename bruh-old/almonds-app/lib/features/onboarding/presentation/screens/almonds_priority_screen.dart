import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 10: Top priority (single select)
class AlmondsPriorityScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsPriorityScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsPriorityScreen> createState() => _AlmondsPriorityScreenState();
}

class _AlmondsPriorityScreenState extends State<AlmondsPriorityScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 12, totalSteps: 31),
            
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
                      iconData: Icons.health_and_safety,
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
                      iconData: Icons.bolt,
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
                      iconData: Icons.restaurant,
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
                      iconData: Icons.family_restroom,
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
              child: AlmondsButton(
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

