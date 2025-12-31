import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/almonds_button.dart';
import '../widgets/pill_chip.dart';

/// Screen 22: Dietary restrictions (chips, multi)
class AlmondsDietaryRestrictionsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsDietaryRestrictionsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsDietaryRestrictionsScreen> createState() =>
      _AlmondsDietaryRestrictionsScreenState();
}

class _AlmondsDietaryRestrictionsScreenState
    extends State<AlmondsDietaryRestrictionsScreen> {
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
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // "Finally" centered
                    Center(
                      child: Text(
                        "Finally",
                        style: GoogleFonts.inter(
                          fontSize: 31.671,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 12),
                    
                    // Question content
                    Text(
                      "Do you have any dietary restrictions?",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    Center(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: _restrictions.map((restriction) {
                          return PillChip(
                            label: restriction,
                            selected: widget.state.dietaryRestrictions.contains(restriction),
                            onTap: () => _toggleChip(restriction),
                          );
                        }).toList(),
                      ),
                    ),
                    
                    SizedBox(height: 60),
                  ],
                ),
              ),
            ),
            
            Padding(
              padding: EdgeInsets.fromLTRB(24, 8, 24, 8),
              child: Text(
                "* Not medical advice",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: Color(0xFF6B7280),
                  height: 1.3,
                ),
              ),
            ),
            
            Padding(
              padding: EdgeInsets.only(bottom: 32),
              child: AlmondsButton(
                text: "Complete Quiz",
                onPressed: widget.onContinue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

