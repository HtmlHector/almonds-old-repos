import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/pill_chip.dart';

/// Screen 22: Dietary restrictions (chips, multi)
class OasisDietaryRestrictionsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisDietaryRestrictionsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<OasisDietaryRestrictionsScreen> createState() =>
      _OasisDietaryRestrictionsScreenState();
}

class _OasisDietaryRestrictionsScreenState
    extends State<OasisDietaryRestrictionsScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.state.dietaryRestrictions.isEmpty) {
      widget.state.dietaryRestrictions.add("None");
    }
  }

  final List<String> _restrictions = [
    "None",
    "Gluten-Free",
    "Vegan",
    "Vegetarian",
    "Pescatarian",
    "Kosher",
    "Halal",
    "Pork-Free",
    "Palm-Oil-Free",
    "Seed-Oil-Free",
    "Lactose-Free",
    "Folic-Acid-Free",
    "Fluoride-Free",
  ];

  void _toggleChip(String restriction) {
    setState(() {
      if (restriction == "None") {
        widget.state.dietaryRestrictions.clear();
        widget.state.dietaryRestrictions.add("None");
      } else {
        widget.state.dietaryRestrictions.remove("None");
        if (widget.state.dietaryRestrictions.contains(restriction)) {
          widget.state.dietaryRestrictions.remove(restriction);
        } else {
          widget.state.dietaryRestrictions.add(restriction);
        }
        if (widget.state.dietaryRestrictions.isEmpty) {
          widget.state.dietaryRestrictions.add("None");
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
            OnboardingProgressBar(currentStep: 20, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Do you have any dietary restrictions?",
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
                      children: _restrictions.map((restriction) {
                        return PillChip(
                          label: restriction,
                          selected: widget.state.dietaryRestrictions.contains(restriction),
                          onTap: () => _toggleChip(restriction),
                        );
                      }).toList(),
                    ),
                    
                    SizedBox(height: 24),
                    
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "We'll alert you to matching products.",
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Color(0xFF6B7280),
                        ),
                      ),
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

