import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Question #3: Why do you want to be healthy?
class AlmondsCheckLabelsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsCheckLabelsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsCheckLabelsScreen> createState() => _AlmondsCheckLabelsScreenState();
}

class _AlmondsCheckLabelsScreenState extends State<AlmondsCheckLabelsScreen> {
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
                        "Question #10",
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
                      "How often do you check food labels?",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      index: 1,
                      title: "Pretty much always",
                      selected: _selected == "pretty_much_always",
                      onToggle: () {
                        setState(() {
                          _selected = "pretty_much_always";
                          widget.state.checkLabels = "pretty_much_always";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 2,
                      title: "Sometimes",
                      selected: _selected == "sometimes",
                      onToggle: () {
                        setState(() {
                          _selected = "sometimes";
                          widget.state.checkLabels = "sometimes";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 3,
                      title: "Hardly ever",
                      selected: _selected == "hardly_ever",
                      onToggle: () {
                        setState(() {
                          _selected = "hardly_ever";
                          widget.state.checkLabels = "hardly_ever";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 4,
                      title: "Never do",
                      selected: _selected == "never_do",
                      onToggle: () {
                        setState(() {
                          _selected = "never_do";
                          widget.state.checkLabels = "never_do";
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
