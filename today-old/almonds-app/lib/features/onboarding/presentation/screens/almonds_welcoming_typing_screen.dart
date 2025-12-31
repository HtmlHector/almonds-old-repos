import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AlmondsWelcomeTypingScreen extends StatefulWidget {
  const AlmondsWelcomeTypingScreen({super.key});

  @override
  State<AlmondsWelcomeTypingScreen> createState() =>
      _AlmondsWelcomeTypingScreenState();
}

class _AlmondsWelcomeTypingScreenState extends State<AlmondsWelcomeTypingScreen>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  double _scrollViewOffset = 0.0;

  late AnimationController _titleTypingController;
  late Animation<double> _titleTypingAnimation;
  late AnimationController _subtitleTypingController;
  late Animation<double> _subtitleTypingAnimation;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _secondTitleFadeController;
  late Animation<double> _secondTitleFadeAnimation;
  late AnimationController _secondTitleTypingController;
  late Animation<double> _secondTitleTypingAnimation;

  final String _titleText = "Welcome to Almonds";
  final String _subtitleText =
      "Designed to keep you safe from toxic ingredients and build lasting health.";
  final String _secondTitleText = "Now, it's time to invest in yourself.";

  int _currentPhase =
      0; // 0: title+subtitle typing, 1: fade out, 2: second title typing

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateScrollOffset();
    });

    // Title typing animation
    _titleTypingController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    _titleTypingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _titleTypingController,
        curve: Curves.linear,
      ),
    );

    // Subtitle typing animation (starts after title)
    _subtitleTypingController = AnimationController(
      duration: Duration(milliseconds: 2500),
      vsync: this,
    );
    _subtitleTypingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _subtitleTypingController,
        curve: Curves.linear,
      ),
    );

    // Fade out animation
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeOut,
      ),
    );

    // Second title fade in
    _secondTitleFadeController = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );
    _secondTitleFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _secondTitleFadeController,
        curve: Curves.easeIn,
      ),
    );

    // Second title typing animation - variable speed (fast for "Now", slow for rest)
    // "Now" (4 chars) types fast, rest types slow
    final String fastPart = "Now"; // 3 chars
    final String slowPart = ", it's time to invest in yourself."; // 38 chars
    // Fast part: 200ms for 3 chars = ~67ms per char
    // Slow part: 3000ms for 38 chars = ~79ms per char (slower, more impactful)
    _secondTitleTypingController = AnimationController(
      duration: Duration(milliseconds: 3200), // 200ms fast + 3000ms slow
      vsync: this,
    );
    _secondTitleTypingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _secondTitleTypingController,
        curve: Curves.linear,
      ),
    );

    // Start the sequence
    _startAnimationSequence();
  }

  void _startAnimationSequence() {
    // Start title typing
    _titleTypingController.forward().then((_) {
      // Start subtitle typing after title completes
      _subtitleTypingController.forward().then((_) {
        // Wait 2.8 seconds (1.4x longer), then fade out
        Future.delayed(Duration(milliseconds: 2800), () {
          if (mounted) {
            setState(() {
              _currentPhase = 1;
            });
            _fadeController.forward().then((_) {
              // After fade out, show second title
              if (mounted) {
                setState(() {
                  _currentPhase = 2;
                });
                _secondTitleFadeController.forward().then((_) {
                  // Start typing second title
                  if (mounted) {
                    _secondTitleTypingController.forward().then((_) {
                      // Wait a moment, then auto-navigate to Super Wall
                      // Give extra time to ensure PageView is ready
                      Future.delayed(Duration(milliseconds: 1200), () {
                        if (mounted) {}
                      });
                    });
                  }
                });
              }
            });
          }
        });
      });
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _titleTypingController.dispose();
    _subtitleTypingController.dispose();
    _fadeController.dispose();
    _secondTitleFadeController.dispose();
    _secondTitleTypingController.dispose();
    super.dispose();
  }

  String _getTypedText(String fullText, Animation<double> animation) {
    if (animation.value <= 0) return '';

    // Special handling for second title - variable speed typing
    if (fullText == _secondTitleText) {
      final String fastPart = "Now";
      final String slowPart = ", it's time to invest in yourself.";
      final double fastDuration = 200.0 / 3200.0; // Fast part duration ratio

      if (animation.value <= fastDuration) {
        // Fast typing for "Now"
        final fastProgress = animation.value / fastDuration;
        final fastChars = (fastPart.length * fastProgress).round();
        return fastPart.substring(0, fastChars.clamp(0, fastPart.length));
      } else {
        // Slow typing for the rest
        final slowProgress =
            (animation.value - fastDuration) / (1.0 - fastDuration);
        final slowChars = (slowPart.length * slowProgress).round();
        return fastPart +
            slowPart.substring(0, slowChars.clamp(0, slowPart.length));
      }
    }

    // Normal typing for other text
    final charCount = (fullText.length * animation.value).round();
    return fullText.substring(0, charCount.clamp(0, fullText.length));
  }

  void _onScroll() {
    _updateScrollOffset();
  }

  void _updateScrollOffset() {
    if (_scrollController.hasClients) {
      setState(() {
        _scrollViewOffset = -_scrollController.offset;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Content area
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // First phase: Title and subtitle typing
                  if (_currentPhase == 0 || _currentPhase == 1)
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        children: [
                          // Title
                          AnimatedBuilder(
                            animation: _titleTypingAnimation,
                            builder: (context, child) {
                              return Text(
                                _getTypedText(
                                  _titleText,
                                  _titleTypingAnimation,
                                ),
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                  height: 1.2,
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 24),

                          // Subtitle
                          AnimatedBuilder(
                            animation: _subtitleTypingAnimation,
                            builder: (context, child) {
                              return Text(
                                _getTypedText(
                                  _subtitleText,
                                  _subtitleTypingAnimation,
                                ),
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black87,
                                  height: 1.5,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                  // Second phase: Second title typing
                  if (_currentPhase == 2)
                    FadeTransition(
                      opacity: _secondTitleFadeAnimation,
                      child: AnimatedBuilder(
                        animation: _secondTitleTypingAnimation,
                        builder: (context, child) {
                          return Text(
                            _getTypedText(
                              _secondTitleText,
                              _secondTitleTypingAnimation,
                            ),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                              height: 1.2,
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
