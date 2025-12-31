import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/oasis_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/oasis_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 14: Frustrations with health apps (multi-select)
class OasisFrustrationsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const OasisFrustrationsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<OasisFrustrationsScreen> createState() => _OasisFrustrationsScreenState();
}

class _OasisFrustrationsScreenState extends State<OasisFrustrationsScreen> {

  final List<String> _frustrations = [
    "Greenwashing and vague 'clean' labels",
    "Paid partnerships and biased picks",
    "Clunky and slow to use",
    "Only mainstream nutrition advice",
    "All of the above",
  ];

  void _toggleSelection(String item) {
    setState(() {
      if (item == "All of the above") {
        widget.state.frustrations.clear();
        widget.state.frustrations.add(item);
      } else {
        widget.state.frustrations.remove("All of the above");
        if (widget.state.frustrations.contains(item)) {
          widget.state.frustrations.remove(item);
        } else {
          widget.state.frustrations.add(item);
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
            OnboardingProgressBar(currentStep: 12, totalSteps: 26),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "What frustrates you about other health apps?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    ..._frustrations.map((frustration) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: SelectableCard(
                          title: frustration,
                          selected: widget.state.frustrations.contains(frustration),
                          onToggle: () => _toggleSelection(frustration),
                          multiSelect: true,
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
                onPressed: widget.state.frustrations.isNotEmpty ? widget.onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

