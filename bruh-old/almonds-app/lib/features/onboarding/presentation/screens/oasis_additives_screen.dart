import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 17: Additives to avoid (multi + expandable)
class OasisAdditivesScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisAdditivesScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<OasisAdditivesScreen> createState() => _OasisAdditivesScreenState();
}

class _OasisAdditivesScreenState extends State<OasisAdditivesScreen> {
  final Map<String, bool> _expanded = {};

  final List<String> _additives = [
    "Seed Oils",
    "Artificial Additives",
    "Heavy Metals",
    "All of the above",
  ];

  final Map<String, String> _additiveDescriptions = {
    "Seed Oils": "Highly processed oils from seeds (soybean, canola, sunflower) that can cause inflammation and are linked to chronic health issues when consumed in excess.",
    "Artificial Additives": "Synthetic chemicals added to foods including preservatives, artificial colors, flavors, and sweeteners that may have negative health effects.",
    "Heavy Metals": "Toxic metals like lead, mercury, cadmium, and arsenic that can contaminate foods through soil, water, or processing, posing serious health risks.",
    "All of the above": "Select all additives you want to avoid.",
  };

  void _toggleSelection(String item) {
    setState(() {
      if (item == "All of the above") {
        // Select all when "All of the above" is chosen
        widget.state.additivesToAvoid.clear();
        widget.state.additivesToAvoid.addAll([
          "Seed Oils",
          "Artificial Additives",
          "Heavy Metals",
          "All of the above",
        ]);
      } else {
        // Remove "All of the above" if individual item is selected/deselected
        widget.state.additivesToAvoid.remove("All of the above");
        if (widget.state.additivesToAvoid.contains(item)) {
          widget.state.additivesToAvoid.remove(item);
        } else {
          widget.state.additivesToAvoid.add(item);
        }
        // If all three are selected, add "All of the above"
        if (widget.state.additivesToAvoid.contains("Seed Oils") &&
            widget.state.additivesToAvoid.contains("Artificial Additives") &&
            widget.state.additivesToAvoid.contains("Heavy Metals")) {
          widget.state.additivesToAvoid.add("All of the above");
        }
      }
    });
  }

  void _toggleExpand(String item) {
    setState(() {
      _expanded[item] = !(_expanded[item] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 15, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Which additives do you want to avoid most?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    ..._additives.map((additive) {
                      final isExpanded = _expanded[additive] ?? false;
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () => _toggleSelection(additive),
                              child: Container(
                                padding: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: widget.state.additivesToAvoid.contains(additive)
                                      ? Colors.white
                                      : Colors.grey[50],
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: widget.state.additivesToAvoid.contains(additive) ||
                                            (additive != "All of the above" && 
                                             widget.state.additivesToAvoid.contains("All of the above"))
                                        ? Color(0xFF8B4513)
                                        : Colors.grey[300]!,
                                    width: widget.state.additivesToAvoid.contains(additive) ||
                                            (additive != "All of the above" && 
                                             widget.state.additivesToAvoid.contains("All of the above"))
                                        ? 2 : 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        additive,
                                        style: GoogleFonts.inter(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    if (additive != "All of the above")
                                      IconButton(
                                        icon: Icon(
                                          isExpanded
                                              ? Icons.expand_less
                                              : Icons.expand_more,
                                        ),
                                        onPressed: () => _toggleExpand(additive),
                                      ),
                                    if (widget.state.additivesToAvoid.contains(additive))
                                      Icon(
                                        Icons.check_circle,
                                        color: Color(0xFF8B4513),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            if (isExpanded && additive != "All of the above")
                              Container(
                                margin: EdgeInsets.only(top: 8),
                                padding: EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.grey[50],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  _additiveDescriptions[additive] ?? "Learn more about ${additive.toLowerCase()} and why they're flagged.",
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: Color(0xFF6B7280),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    }),
                    
                    SizedBox(height: 60),
                  ],
                ),
              ),
            ),
            
            Padding(
              padding: EdgeInsets.only(bottom: 32),
              child: OasisButton(
                text: "Next",
                onPressed: widget.state.additivesToAvoid.isNotEmpty ? widget.onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

