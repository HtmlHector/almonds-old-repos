import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 8: Who do you shop for? (single select)
class OasisWhoShopsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisWhoShopsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<OasisWhoShopsScreen> createState() => _OasisWhoShopsScreenState();
}

class _OasisWhoShopsScreenState extends State<OasisWhoShopsScreen> {
  @override
  void initState() {
    super.initState();
    // Restore previous selection if exists
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 6, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Who do you shop for?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      icon: Icon(Icons.person, size: 24),
                      title: "Myself",
                      selected: widget.state.whoShops == "myself",
                      onToggle: () {
                        setState(() {
                          widget.state.whoShops = "myself";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      icon: Icon(Icons.child_care, size: 24),
                      title: "My Kids",
                      selected: widget.state.whoShops == "kids",
                      onToggle: () {
                        setState(() {
                          widget.state.whoShops = "kids";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      icon: Icon(Icons.family_restroom, size: 24),
                      title: "Me & My Family",
                      selected: widget.state.whoShops == "family",
                      onToggle: () {
                        setState(() {
                          widget.state.whoShops = "family";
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
              child: OasisButton(
                text: "Next",
                onPressed: widget.state.whoShops != null ? widget.onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

