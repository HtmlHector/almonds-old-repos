import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/almonds_button.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/selectable_card.dart';
import '../../domain/models/onboarding_state.dart';

class AlmondsNutritionQualityScreen extends StatefulWidget {
  final OnboardingState state;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsNutritionQualityScreen({
    super.key,
    required this.state,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<AlmondsNutritionQualityScreen> createState() => _AlmondsNutritionQualityScreenState();
}

class _AlmondsNutritionQualityScreenState extends State<AlmondsNutritionQualityScreen> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.state.nutritionQuality;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header and progress bar are now managed by parent onboarding flow
            SizedBox(height: 100), // Space for fixed header and progress bar

            SizedBox(height: 32),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Question # centered, bigger by 1.7x (0.9 size)
                    Center(
                      child: Text(
                        "Question #2",
                        style: GoogleFonts.inter(
                          fontSize: 27.54, // 30.6 * 0.9 = 27.54
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 12),
                    
                    // Question content
                    Text(
                      "How good is your nutrition?",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      index: 1,
                      title: "It's okay",
                      selected: _selected == "okay",
                      onToggle: () {
                        setState(() {
                          _selected = "okay";
                          widget.state.nutritionQuality = "okay";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 2,
                      title: "Could be better",
                      selected: _selected == "better",
                      onToggle: () {
                        setState(() {
                          _selected = "better";
                          widget.state.nutritionQuality = "better";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 3,
                      title: "Not great",
                      selected: _selected == "not_great",
                      onToggle: () {
                        setState(() {
                          _selected = "not_great";
                          widget.state.nutritionQuality = "not_great";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 4,
                      title: "Pretty bad",
                      selected: _selected == "bad",
                      onToggle: () {
                        setState(() {
                          _selected = "bad";
                          widget.state.nutritionQuality = "bad";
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