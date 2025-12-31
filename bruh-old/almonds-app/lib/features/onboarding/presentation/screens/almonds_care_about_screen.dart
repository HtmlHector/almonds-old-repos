import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Question 5: When choosing what to eat, what do you usually care about most?
class AlmondsCareAboutScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsCareAboutScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsCareAboutScreen> createState() => _AlmondsCareAboutScreenState();
}

class _AlmondsCareAboutScreenState extends State<AlmondsCareAboutScreen> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 6, totalSteps: 31),
            
            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      "When choosing what to eat, what do you usually care about most?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      iconData: Icons.restaurant,
                      title: "😋 Taste",
                      selected: _selected == "taste",
                      onToggle: () {
                        setState(() {
                          _selected = "taste";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.bolt,
                      title: "⚡ Convenience",
                      selected: _selected == "convenience",
                      onToggle: () {
                        setState(() {
                          _selected = "convenience";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.local_dining,
                      title: "🥦 Nutrition",
                      selected: _selected == "nutrition",
                      onToggle: () {
                        setState(() {
                          _selected = "nutrition";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.shield,
                      title: "🛡️ Safety / Clean ingredients",
                      selected: _selected == "safety",
                      onToggle: () {
                        setState(() {
                          _selected = "safety";
                        });
                      },
                    ),
                    
                    SizedBox(height: 16),
                    
                    SelectableCard(
                      iconData: Icons.attach_money,
                      title: "💸 Cost",
                      selected: _selected == "cost",
                      onToggle: () {
                        setState(() {
                          _selected = "cost";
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

