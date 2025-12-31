import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 12: Acquisition source (single select, scrollable)
class OasisSourceScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisSourceScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<OasisSourceScreen> createState() => _OasisSourceScreenState();
}

class _OasisSourceScreenState extends State<OasisSourceScreen> {

  final List<String> _sources = [
    "Podcast",
    "Other",
    "Instagram Story",
    "Reddit",
    "TikTok",
    "Instagram Post/Reel",
    "Facebook",
    "From a Friend",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OasisHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 10, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "How did you hear about us?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    ..._sources.map((source) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: SelectableCard(
                          title: source,
                          selected: widget.state.source == source,
                          onToggle: () {
                            setState(() {
                              widget.state.source = source;
                            });
                          },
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
                onPressed: widget.state.source != null ? widget.onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

