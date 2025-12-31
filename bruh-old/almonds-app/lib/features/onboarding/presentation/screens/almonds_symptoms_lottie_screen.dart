import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../../domain/models/onboarding_state.dart';

class AlmondsSymptomsLottieScreen extends StatelessWidget {
  final OnboardingState state;
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final int currentIndex;
  final int totalScreens;

  const AlmondsSymptomsLottieScreen({
    super.key,
    required this.state,
    required this.onContinue,
    required this.onBack,
    required this.currentIndex,
    required this.totalScreens,
  });

  // Lottie files and their corresponding titles/subtitles
  static const List<Map<String, String>> _lottieData = [
    {
      'file': 'assets/animations/Bad/Oops.json',
      'title': 'Oops!',
      'subtitle': 'Your symptoms suggest you may be consuming too many seed oils and additives.',
    },
    {
      'file': 'assets/animations/Bad/sad emotion (1).json',
      'title': 'Feeling Down?',
      'subtitle': 'These toxins can affect your mood, energy, and overall well-being.',
    },
    {
      'file': 'assets/animations/Bad/Tired Woman.json',
      'title': 'Constant Fatigue',
      'subtitle': 'Your body is working overtime to process harmful additives in your diet.',
    },
    {
      'file': 'assets/animations/Bad/Brainy questions (1).json',
      'title': 'Brain Fog?',
      'subtitle': 'Seed oils and additives can impact your cognitive function and mental clarity.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final lottieInfo = _lottieData[currentIndex];
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Scaffold(
      backgroundColor: Color(0xFFEF4444), // Solid red background
      body: SafeArea(
        child: Column(
          children: [
            // Lottie Animation - Bigger and centered
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 300,
                  height: 300,
                  child: Lottie.asset(
                    lottieInfo['file']!,
                    repeat: true,
                    animate: true,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
              
              // Title
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Text(
                  lottieInfo['title']!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              
              // Subtitle
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Text(
                  lottieInfo['subtitle']!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    height: 1.4,
                  ),
                ),
              ),
              
              // Spacer
              Spacer(),
              
              // Dot indicator
              Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    totalScreens,
                    (index) => Container(
                      width: 8,
                      height: 8,
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: index == currentIndex
                            ? Colors.white
                            : Colors.white.withOpacity(0.3),
                      ),
                    ),
                  ),
                ),
              ),
              
              // Next Button
              Padding(
                padding: EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: onContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      "Next >",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

