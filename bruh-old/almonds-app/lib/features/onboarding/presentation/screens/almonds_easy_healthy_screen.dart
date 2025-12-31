import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Question #3: Why do you want to be healthy?
class AlmondsEasyHealthyScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsEasyHealthyScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsEasyHealthyScreen> createState() => _AlmondsEasyHealthyScreenState();
}

class _AlmondsEasyHealthyScreenState extends State<AlmondsEasyHealthyScreen> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.state.easyHealthy;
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
                    // Question # centered, bigger by 1.7x (0.9 size)
                    Center(
                      child: Text(
                        "Question #11",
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
                      "What would make eating healthy feel easy for you?",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      index: 1,
                      title: "Knowing which foods are actually safe",
                      selected: _selected == "safe" || _selected == "all",
                      onToggle: () {
                        setState(() {
                          _selected = "safe";
                          widget.state.easyHealthy = "safe";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 2,
                      title: "Being able to scan and know instantly",
                      selected: _selected == "scan" || _selected == "all",
                      onToggle: () {
                        setState(() {
                          _selected = "scan";
                          widget.state.easyHealthy = "scan";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 3,
                      title: "Finding healthier swaps for foods I already love",
                      selected: _selected == "better_versions" || _selected == "all",
                      onToggle: () {
                        setState(() {
                          _selected = "better_versions";
                          widget.state.easyHealthy = "better_versions";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 4,
                      title: "Not wasting time decoding ingredients",
                      selected: _selected == "no_research" || _selected == "all",
                      onToggle: () {
                        setState(() {
                          _selected = "no_research";
                          widget.state.easyHealthy = "no_research";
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
                          widget.state.easyHealthy = _selected;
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
