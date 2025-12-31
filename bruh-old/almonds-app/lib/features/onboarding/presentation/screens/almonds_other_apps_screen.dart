import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 13: Used other scanning apps? (single select)
class AlmondsOtherAppsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsOtherAppsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsOtherAppsScreen> createState() => _AlmondsOtherAppsScreenState();
}

class _AlmondsOtherAppsScreenState extends State<AlmondsOtherAppsScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 17, totalSteps: 31),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Have you used other scanning apps?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      iconData: Icons.check_circle_outline,
                      title: "Yes",
                      selected: widget.state.usedOtherApps == true,
                      onToggle: () {
                        setState(() {
                          widget.state.usedOtherApps = true;
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.cancel_outlined,
                      title: "No",
                      selected: widget.state.usedOtherApps == false,
                      onToggle: () {
                        setState(() {
                          widget.state.usedOtherApps = false;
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
                onPressed: widget.state.usedOtherApps != null ? widget.onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

