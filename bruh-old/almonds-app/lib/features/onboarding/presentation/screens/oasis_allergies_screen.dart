import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/pill_chip.dart';
import '../widgets/info_panel.dart';

/// Screen 23: Allergies (chips, multi)
class OasisAllergiesScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisAllergiesScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<OasisAllergiesScreen> createState() => _OasisAllergiesScreenState();
}

class _OasisAllergiesScreenState extends State<OasisAllergiesScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.state.allergies.isEmpty) {
      widget.state.allergies.add("None");
    }
  }

  final List<String> _allergies = [
    "None",
    "Fish",
    "Dairy",
    "Eggs",
    "Soy/Soybeans",
    "All Nuts",
    "Peanuts",
    "Sesame",
    "Sulfites",
    "Gluten",
    "Corn",
  ];

  void _toggleChip(String allergy) {
    setState(() {
      if (allergy == "None") {
        widget.state.allergies.clear();
        widget.state.allergies.add("None");
      } else {
        widget.state.allergies.remove("None");
        if (widget.state.allergies.contains(allergy)) {
          widget.state.allergies.remove(allergy);
        } else {
          widget.state.allergies.add(allergy);
        }
        if (widget.state.allergies.isEmpty) {
          widget.state.allergies.add("None");
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 21, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Any allergies we should know about?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 24),
                    
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _allergies.map((allergy) {
                        return PillChip(
                          label: allergy,
                          selected: widget.state.allergies.contains(allergy),
                          onTap: () => _toggleChip(allergy),
                        );
                      }).toList(),
                    ),
                    
                    SizedBox(height: 24),
                    
                    InfoPanel(
                      body: "Not a substitute for medical advice.",
                      tone: InfoPanelTone.warning,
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
                onPressed: widget.onContinue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

