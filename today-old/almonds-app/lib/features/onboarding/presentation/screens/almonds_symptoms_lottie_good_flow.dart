import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class AlmondsSymptomsLottieGoodFlow extends StatefulWidget {
  const AlmondsSymptomsLottieGoodFlow({super.key});

  @override
  State<AlmondsSymptomsLottieGoodFlow> createState() =>
      _AlmondsSymptomsLottieGoodFlowState();
}

class _AlmondsSymptomsLottieGoodFlowState
    extends State<AlmondsSymptomsLottieGoodFlow>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  static const int _totalScreens = 4;
  late AnimationController _colorTransitionController;
  late Animation<Color?> _backgroundColorAnimation;

  bool _isInitialized = false;

  void _nextScreen() {
    if (_currentIndex < _totalScreens - 1) {
      setState(() {
        _currentIndex++;
      });
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to testimonials screen
      // Add a small delay to ensure state is ready
      Future.microtask(() {
        if (mounted) {
          // widget.onComplete();
        }
      });
    }
  }

  void _previousScreen() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // widget.onBack();
    }
  }

  @override
  void initState() {
    super.initState();
    _colorTransitionController = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );
    _backgroundColorAnimation =
        ColorTween(
          begin: Color(0xFF8B4513), // Brown (transition from brown screen)
          end: Color(0xFF059669), // More vibrant green (Good screens)
        ).animate(
          CurvedAnimation(
            parent: _colorTransitionController,
            curve: Curves.easeInOut,
          ),
        );

    // Start transition immediately when screen appears
    _colorTransitionController.forward();
    _isInitialized = true;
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
    // Good Lottie files and their corresponding titles/subtitles with bold phrases
    final List<Map<String, dynamic>> lottieData = [
      {
        'file': 'assets/animations/onboarding/trophy.json',
        'title': 'Welcome to Almonds',
        'subtitle':
            'With over 100,000 users and more than 50,000 products scanned, Almonds is class-leading and based on 5+ years of research into additives, seed oils, and their impact on your body and mind.',
        'boldPhrases': [
          '100,000 users',
          '50,000 products scanned',
          '5+ years of research',
        ],
      },
      {
        'file': 'assets/animations/onboarding/muscle.json',
        'title': 'Fuel Your Energy Naturally',
        'subtitle':
            'Swap processed foods for nutrient-rich whole foods and experience steady, sustained energy all day. Say goodbye to energy crashes and constant uncertainty about what you\'re eating.',
        'boldPhrases': ['sustained energy all day', 'energy crashes'],
      },
      {
        'file': 'assets/animations/onboarding/breathing_excercise.json',
        'title': 'Restore Your Body\'s Balance',
        'subtitle':
            'By scanning products and understanding what ingredients mean for your body\'s energy, cognitive function, and overall health, you\'ll rebuild the foundation for long-term wellness, resilience and mental clarity that lasts.',
        'boldPhrases': [
          'scanning products and understanding what ingredients mean',
          'foundation for long-term wellness',
        ],
      },
      {
        'file': 'assets/animations/onboarding/healthy_food.json',
        'title': 'Live Cleaner, Feel Better',
        'subtitle':
            'Celebrate the evolution of your habits as Almonds guides you toward a clearer mind, stronger body and more confident life. This is just the beginning of your transformation.',
        'boldPhrases': ['clearer mind, stronger body', 'more confident life'],
      },
    ];

    return AnimatedBuilder(
      animation: _isInitialized
          ? _colorTransitionController
          : AlwaysStoppedAnimation(1.0),
      builder: (context, child) {
        // Use the blue-to-green transition background color
        Color backgroundColor;
        if (_isInitialized) {
          backgroundColor =
              _backgroundColorAnimation.value ?? Color(0xFF059669);
        } else {
          backgroundColor = Color(0xFF059669);
        }

        return Scaffold(
          backgroundColor: backgroundColor,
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
                            : _nextScreen,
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
