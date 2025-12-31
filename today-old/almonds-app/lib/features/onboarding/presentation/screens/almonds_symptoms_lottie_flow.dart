import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class AlmondsSymptomsLottieFlow extends StatefulWidget {
  const AlmondsSymptomsLottieFlow({super.key});

  @override
  State<AlmondsSymptomsLottieFlow> createState() =>
      _AlmondsSymptomsLottieFlowState();
}

class _AlmondsSymptomsLottieFlowState extends State<AlmondsSymptomsLottieFlow>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  static const int _totalScreens = 5; // 4 red screens + 1 transition screen
  late AnimationController _colorTransitionController;
  late Animation<Color?> _backgroundColorAnimation;

  void _nextScreen() {
    if (_currentIndex < _totalScreens - 1) {
      final nextIndex = _currentIndex + 1;
      setState(() {
        _currentIndex = nextIndex;
      });
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // widget.onComplete();
    }
  }

  void _previousScreen() {
    if (_currentIndex > 0) {
      final prevIndex = _currentIndex - 1;
      setState(() {
        _currentIndex = prevIndex;
      });
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      // Reverse color transition when leaving the transition screen
      if (_currentIndex < 4 && _colorTransitionController.value > 0) {
        _colorTransitionController.reverse();
      }
    } else {
      // widget.onBack();
    }
  }

  @override
  void initState() {
    super.initState();
    _colorTransitionController = AnimationController(
      duration: Duration(milliseconds: 250),
      vsync: this,
    );
    _backgroundColorAnimation =
        ColorTween(
          begin: Color(0xFFEF4444), // Red
          end: Color(0xFF8B4513), // Brown (transition screen ends at brown)
        ).animate(
          CurvedAnimation(
            parent: _colorTransitionController,
            curve: Curves.easeInOut,
          ),
        );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _colorTransitionController.dispose();
    super.dispose();
  }

  Widget _buildBoldSubtitle(String text, List<String> boldPhrases) {
    List<TextSpan> spans = [];
    String remaining = text;

    // Find all bold phrases and their positions
    List<MapEntry<int, String>> boldMatches = [];
    for (String phrase in boldPhrases) {
      int index = remaining.indexOf(phrase);
      if (index != -1) {
        boldMatches.add(MapEntry(index, phrase));
      }
    }
    boldMatches.sort((a, b) => a.key.compareTo(b.key));

    int lastIndex = 0;
    for (var match in boldMatches) {
      // Add text before bold phrase
      if (match.key > lastIndex) {
        spans.add(
          TextSpan(
            text: remaining.substring(lastIndex, match.key),
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              height: 1.4,
            ),
          ),
        );
      }
      // Add bold phrase
      spans.add(
        TextSpan(
          text: match.value,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            height: 1.4,
          ),
        ),
      );
      lastIndex = match.key + match.value.length;
    }
    // Add remaining text
    if (lastIndex < remaining.length) {
      spans.add(
        TextSpan(
          text: remaining.substring(lastIndex),
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            height: 1.4,
          ),
        ),
      );
    }

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(children: spans),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Lottie files and their corresponding titles/subtitles with bold phrases
    final List<Map<String, dynamic>> lottieData = [
      {
        'file': 'assets/animations/onboarding/attention.json',
        'title': 'Your Food Is Lying to You',
        'subtitle':
            'Over 55% of U.S. adult calories come from ultra-processed foods that hide thousands of additives and seed oils behind friendly packaging designed to look healthy.',
        'boldPhrases': ['55% of U.S. adult calories', 'thousands of additives'],
      },
      {
        'file': 'assets/animations/onboarding/sad_emotion.json',
        'title': 'Your Energy\'s Been Stolen',
        'subtitle':
            'Many packaged foods rely on industrial seed oils and additives that may contribute to fatigue and brain fog. Your body works overtime processing these toxins without you even noticing.',
        'boldPhrases': [
          'industrial seed oils and additives',
          'fatigue and brain fog',
        ],
      },
      {
        'file': 'assets/animations/onboarding/tired_person.json',
        'title': 'Mood Swings, Fog, and Fatigue',
        'subtitle':
            'Hidden chemicals in your diet are directly linked to cognitive issues, low mood and unclear thinking. These warning signs appear long before more serious health problems develop.',
        'boldPhrases': ['hidden chemicals in your diet', 'cognitive issues'],
      },
      {
        'file': 'assets/animations/onboarding/brainy_question.json',
        'title': 'Your Body\'s Warning Signs',
        'subtitle':
            'Skin breakouts, bloating, unexplained tiredness or mood dips are your body\'s way of flagging dietary overload. These signals demand attention before they worsen.',
        'boldPhrases': [
          'unexplained tiredness or mood dips',
          'flagging dietary overload',
        ],
      },
      {
        'file': 'assets/animations/onboarding/plant_loader.json',
        'title': 'It\'s Not Too Late to Fix Your Diet',
        'subtitle':
            'With Almonds you\'ll scan ingredients, spot hidden toxins, and make smarter food choices. Give your body the reset it\'s been waiting for and take control of your health.',
        'boldPhrases': [
          'scan ingredients',
          'spot hidden toxins',
          'make smarter food choices',
        ],
      },
    ];

    return AnimatedBuilder(
      animation: _colorTransitionController,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: _backgroundColorAnimation.value ?? Color(0xFFEF4444),
          body: SafeArea(
            child: Column(
              children: [
                // Scrollable content area with PageView
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: PageScrollPhysics(), // Allow swiping
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                      // Start smooth color transition when reaching the transition screen (index 4)
                      if (index == 4) {
                        // Animate to blue
                        _colorTransitionController.forward();
                      } else if (index < 4) {
                        // Animate back to red
                        _colorTransitionController.reverse();
                      }
                    },
                    children: List.generate(
                      _totalScreens,
                      (index) {
                        final lottieInfo = lottieData[index];
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Lottie Animation - Bigger and centered
                              SizedBox(
                                width: 300,
                                height: 300,
                                child: Lottie.asset(
                                  lottieInfo['file']!,
                                  repeat: true,
                                  animate: true,
                                  fit: BoxFit.contain,
                                ),
                              ),

                              // Title
                              Padding(
                                padding: EdgeInsets.fromLTRB(24, 16, 24, 8),
                                child: Text(
                                  lottieInfo['title']!,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),

                              // Subtitle with bold formatting
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 4,
                                ),
                                child: _buildBoldSubtitle(
                                  lottieInfo['subtitle'] as String,
                                  lottieInfo['boldPhrases'] as List<String>,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Anchored bottom section with dots and Next button
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _totalScreens,
                      (index) => Container(
                        width: 8,
                        height: 8,
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: index == _currentIndex
                              ? Colors.white
                              : Colors.white.withOpacity(0.3),
                        ),
                      ),
                    ),
                  ),
                ),

                // Next Button
                Padding(
                  padding: EdgeInsets.fromLTRB(48, 0, 48, 32),
                  child: Center(
                    child: SizedBox(
                      width: 280,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _currentIndex < _totalScreens - 1
                            ? _nextScreen
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          _currentIndex < _totalScreens - 1
                              ? "Next >"
                              : "Next >",
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
