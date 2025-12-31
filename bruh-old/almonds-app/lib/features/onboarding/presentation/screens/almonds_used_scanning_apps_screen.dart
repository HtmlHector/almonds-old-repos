import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Question 8: Have you used other food scanning apps before?
class AlmondsUsedScanningAppsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsUsedScanningAppsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsUsedScanningAppsScreen> createState() => _AlmondsUsedScanningAppsScreenState();
}

class _AlmondsUsedScanningAppsScreenState extends State<AlmondsUsedScanningAppsScreen> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 9, totalSteps: 31),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "Have you used other food scanning apps before?",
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
                      title: "✅ Yes, I've tried one or more",
                      selected: _selected == "yes",
                      onToggle: () {
                        setState(() {
                          _selected = "yes";
                          widget.state.usedOtherApps = true;
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.help_outline,
                      title: "🤔 Maybe — not sure if they count",
                      selected: _selected == "maybe",
                      onToggle: () {
                        setState(() {
                          _selected = "maybe";
                          widget.state.usedOtherApps = true;
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.close,
                      title: "❌ No, never",
                      selected: _selected == "no",
                      onToggle: () {
                        setState(() {
                          _selected = "no";
                          widget.state.usedOtherApps = false;
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.new_releases,
                      title: "🆕 No, but I've wanted to",
                      selected: _selected == "wanted",
                      onToggle: () {
                        setState(() {
                          _selected = "wanted";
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
                onPressed: _selected != null ? widget.onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

