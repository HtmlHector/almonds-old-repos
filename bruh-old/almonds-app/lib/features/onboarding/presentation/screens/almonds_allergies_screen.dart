import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/almonds_button.dart';
import '../widgets/pill_chip.dart';

/// Screen 23: Allergies (chips, multi)
class AlmondsAllergiesScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsAllergiesScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsAllergiesScreen> createState() => _AlmondsAllergiesScreenState();
}

class _AlmondsAllergiesScreenState extends State<AlmondsAllergiesScreen> {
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
                      "Do you have any allergies?",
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
                        children: _allergies.map((allergy) {
                          final displayLabel = allergy == "Soy/Soybeans" ? "Soy" : allergy;
                          return PillChip(
                            label: displayLabel,
                            selected: widget.state.allergies.contains(allergy),
                            onTap: () => _toggleChip(allergy),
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

