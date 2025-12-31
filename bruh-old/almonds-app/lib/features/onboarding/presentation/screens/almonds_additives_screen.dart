import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 17: Additives to avoid (multi + expandable)
class AlmondsAdditivesScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsAdditivesScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsAdditivesScreen> createState() => _AlmondsAdditivesScreenState();
}

class _AlmondsAdditivesScreenState extends State<AlmondsAdditivesScreen> {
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
        // Expand all descriptions when "All of the above" is selected
        for (var additive in ["Seed Oils", "Artificial Additives", "Heavy Metals"]) {
          _expanded[additive] = true;
        }
      } else {
        // Remove "All of the above" if individual item is selected/deselected
        widget.state.additivesToAvoid.remove("All of the above");
        final wasSelected = widget.state.additivesToAvoid.contains(item);
        if (wasSelected) {
          widget.state.additivesToAvoid.remove(item);
          // Collapse description when deselected
          _expanded[item] = false;
        } else {
          widget.state.additivesToAvoid.add(item);
          // Expand description when selected
          _expanded[item] = true;
        }
        // If all three are selected, add "All of the above"
        if (widget.state.additivesToAvoid.contains("Seed Oils") &&
            widget.state.additivesToAvoid.contains("Artificial Additives") &&
            widget.state.additivesToAvoid.contains("Heavy Metals")) {
          widget.state.additivesToAvoid.add("All of the above");
          // Expand all descriptions
          for (var additive in ["Seed Oils", "Artificial Additives", "Heavy Metals"]) {
            _expanded[additive] = true;
          }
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
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 20, totalSteps: 31),
            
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
                    
                    ..._additives.asMap().entries.map((entry) {
                      final additive = entry.value;
                      final iconMap = {
                        "Seed Oils": Icons.oil_barrel,
                        "Artificial Additives": Icons.science,
                        "Heavy Metals": Icons.warning,
                        "All of the above": Icons.select_all,
                      };
                      // When "All of the above" is selected, all options should appear selected
                      final allSelected = widget.state.additivesToAvoid.contains("All of the above");
                      final isSelected = widget.state.additivesToAvoid.contains(additive) ||
                          (allSelected && additive != "All of the above");
                      final isExpanded = _expanded[additive] ?? false;
                      final showDescription = isSelected && isExpanded && additive != "All of the above";
                      
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: GestureDetector(
                          onTap: () => _toggleSelection(additive),
                          child: Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.white : Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected ? Color(0xFF8B4513) : Colors.grey[300]!,
                                width: isSelected ? 2 : 1,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: Color(0xFF8B4513).withValues(alpha: 0.3),
                                        blurRadius: 12,
                                        offset: Offset(0, 4),
                                      ),
                                    ]
                                  : [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.12),
                                        blurRadius: 6,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    // Icon in circle on the left
                                    if (iconMap[additive] != null) ...[
                                      Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: isSelected 
                                              ? Color(0xFF8B4513).withValues(alpha: 0.1)
                                              : Colors.white,
                                          border: Border.all(
                                            color: isSelected ? Color(0xFF8B4513) : Colors.grey[300]!,
                                            width: isSelected ? 2 : 1,
                                          ),
                                        ),
                                        child: Center(
                                          child: Icon(
                                            iconMap[additive]!,
                                            size: 20,
                                            color: isSelected ? Color(0xFF8B4513) : Color(0xFF6B7280),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 16),
                                    ],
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
                                      Icon(
                                        isExpanded
                                            ? Icons.expand_less
                                            : Icons.expand_more,
                                        color: isSelected ? Color(0xFF8B4513) : Colors.grey[400],
                                      ),
                                    if (isSelected)
                                      SizedBox(width: 8),
                                    if (isSelected)
                                      Icon(
                                        Icons.check_circle,
                                        color: Color(0xFF8B4513),
                                        size: 24,
                                      ),
                                  ],
                                ),
                                if (showDescription) ...[
                                  SizedBox(height: 12),
                                  Text(
                                    _additiveDescriptions[additive] ?? "Learn more about ${additive.toLowerCase()} and why they're flagged.",
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: Color(0xFF6B7280),
                                      height: 1.4,
                                    ),
                                    textAlign: TextAlign.left,
                                  ),
                                ],
                              ],
                            ),
                          ),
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
              child: AlmondsButton(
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

