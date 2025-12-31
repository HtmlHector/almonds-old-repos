import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 8: Who do you shop for? (single select)
class AlmondsWhoShopsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsWhoShopsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsWhoShopsScreen> createState() => _AlmondsWhoShopsScreenState();
}

class _AlmondsWhoShopsScreenState extends State<AlmondsWhoShopsScreen> {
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
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 10, totalSteps: 31),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Who do you usually shop for?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      iconData: Icons.person,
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
                      iconData: Icons.child_care,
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
                      iconData: Icons.family_restroom,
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
              child: AlmondsButton(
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

