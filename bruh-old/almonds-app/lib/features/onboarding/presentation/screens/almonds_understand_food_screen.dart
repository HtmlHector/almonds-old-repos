import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Question: Would you say you understand what's actually in your food?
class AlmondsUnderstandFoodScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsUnderstandFoodScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsUnderstandFoodScreen> createState() => _AlmondsUnderstandFoodScreenState();
}

class _AlmondsUnderstandFoodScreenState extends State<AlmondsUnderstandFoodScreen> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.state.understandFood;
  }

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
                    // Question # centered
                    Center(
                      child: Text(
                        "Question #9",
                        style: GoogleFonts.inter(
                          fontSize: 27.54,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 12),
                    
                    // Question content
                    Text(
                      "Would you say you understand what's actually in your food?",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      index: 1,
                      title: "I know what's in it",
                      selected: _selected == "know_whats_in_it",
                      onToggle: () {
                        setState(() {
                          _selected = "know_whats_in_it";
                          widget.state.understandFood = "know_whats_in_it";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 2,
                      title: "Kind of",
                      selected: _selected == "kind_of",
                      onToggle: () {
                        setState(() {
                          _selected = "kind_of";
                          widget.state.understandFood = "kind_of";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 3,
                      title: "Not really sure",
                      selected: _selected == "not_really_sure",
                      onToggle: () {
                        setState(() {
                          _selected = "not_really_sure";
                          widget.state.understandFood = "not_really_sure";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 4,
                      title: "No clue",
                      selected: _selected == "no_clue",
                      onToggle: () {
                        setState(() {
                          _selected = "no_clue";
                          widget.state.understandFood = "no_clue";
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

