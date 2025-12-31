import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Question #3: Why do you want to be healthy?
class AlmondsPlasticContainersScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsPlasticContainersScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsPlasticContainersScreen> createState() => _AlmondsPlasticContainersScreenState();
}

class _AlmondsPlasticContainersScreenState extends State<AlmondsPlasticContainersScreen> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.state.heatInPlastic;
    // Handle legacy "often" value
    if (_selected == "often") {
      _selected = "always";
      widget.state.heatInPlastic = "always";
    }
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
                        "Question #7",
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
                      "Do you heat food in plastic containers?",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    
                    SizedBox(height: 32),
                    
                    SelectableCard(
                      index: 1,
                      title: "Always",
                      selected: _selected == "always",
                      onToggle: () {
                        setState(() {
                          _selected = "always";
                          widget.state.heatInPlastic = "always";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 2,
                      title: "Sometimes",
                      selected: _selected == "sometimes",
                      onToggle: () {
                        setState(() {
                          _selected = "sometimes";
                          widget.state.heatInPlastic = "sometimes";
                        });
                      },
                    ),
                    
                    SizedBox(height: 18),
                    
                    SelectableCard(
                      index: 3,
                      title: "Never",
                      selected: _selected == "never",
                      onToggle: () {
                        setState(() {
                          _selected = "never";
                          widget.state.heatInPlastic = "never";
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
