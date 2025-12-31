import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Question 2: Do you ever feel like eating healthy is harder than it should be?
class AlmondsHealthyHardScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsHealthyHardScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsHealthyHardScreen> createState() => _AlmondsHealthyHardScreenState();
}

class _AlmondsHealthyHardScreenState extends State<AlmondsHealthyHardScreen> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 3, totalSteps: 31),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Do you ever feel like eating healthy is harder than it should be?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      iconData: Icons.sentiment_very_dissatisfied,
                      title: "😫 Yes — it feels confusing and overwhelming",
                      selected: _selected == "yes",
                      onToggle: () {
                        setState(() {
                          _selected = "yes";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.sentiment_dissatisfied,
                      title: "😕 Sometimes — I try, but it's not easy to stay consistent",
                      selected: _selected == "sometimes",
                      onToggle: () {
                        setState(() {
                          _selected = "sometimes";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.sentiment_satisfied,
                      title: "🙂 Not really — I've found what works for me",
                      selected: _selected == "not_really",
                      onToggle: () {
                        setState(() {
                          _selected = "not_really";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.fitness_center,
                      title: "💪 No — I eat pretty healthy already",
                      selected: _selected == "no",
                      onToggle: () {
                        setState(() {
                          _selected = "no";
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

