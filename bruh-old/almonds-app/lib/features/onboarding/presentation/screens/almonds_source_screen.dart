import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/onboarding_state.dart';
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';

/// Screen 12: Acquisition source (single select, scrollable)
class AlmondsSourceScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final OnboardingState state;

  const AlmondsSourceScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
    required this.state,
  });

  @override
  State<AlmondsSourceScreen> createState() => _AlmondsSourceScreenState();
}

class _AlmondsSourceScreenState extends State<AlmondsSourceScreen> {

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
            AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
            OnboardingProgressBar(currentStep: 16, totalSteps: 31),
            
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
                    
                    ..._sources.asMap().entries.map((entry) {
                      final source = entry.value;
                      final iconMap = {
                        "Podcast": Icons.podcasts,
                        "Other": Icons.more_horiz,
                        "Instagram Story": Icons.photo_camera,
                        "Reddit": Icons.forum,
                        "TikTok": Icons.video_library,
                        "Instagram Post/Reel": Icons.photo_library,
                        "Facebook": Icons.facebook,
                        "From a Friend": Icons.people,
                      };
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: SelectableCard(
                          iconData: iconMap[source] ?? Icons.public,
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
              child: AlmondsButton(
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

