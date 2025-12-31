import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Question #3: Why do you want to be healthy?
class AlmondsFeelAfterEatScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsFeelAfterEatScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsFeelAfterEatScreen> createState() => _AlmondsFeelAfterEatScreenState();
}

class _AlmondsFeelAfterEatScreenState extends State<AlmondsFeelAfterEatScreen> {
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
                        "Question #3",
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
                      "How do you want to feel after you eat?",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      index: 1,
                      title: "Energized and ready to move",
                      selected: _selected == "energized" || _selected == "all",
                      onToggle: () {
                        setState(() {
                          _selected = "energized";
                          widget.state.feelAfterEat = "energized";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 2,
                      title: "Calm and satisfied",
                      selected: _selected == "calm" || _selected == "all",
                      onToggle: () {
                        setState(() {
                          _selected = "calm";
                          widget.state.feelAfterEat = "calm";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 3,
                      title: "Strong and nourished",
                      selected: _selected == "strong" || _selected == "all",
                      onToggle: () {
                        setState(() {
                          _selected = "strong";
                          widget.state.feelAfterEat = "strong";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 4,
                      title: "Clear and focused",
                      selected: _selected == "focused" || _selected == "all",
                      onToggle: () {
                        setState(() {
                          _selected = "focused";
                          widget.state.feelAfterEat = "focused";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 5,
                      title: "All of the above",
                      selected: _selected == "all",
                      onToggle: () {
                        setState(() {
                          if (_selected == "all") {
                            _selected = null;
                          } else {
                            _selected = "all";
                          }
                          widget.state.feelAfterEat = _selected;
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
