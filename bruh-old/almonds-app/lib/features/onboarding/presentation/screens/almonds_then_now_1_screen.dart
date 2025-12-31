import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/almonds_button.dart';
import '../../domain/models/onboarding_state.dart';

class AlmondsThenNow1Screen extends StatefulWidget {
  final OnboardingState state;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsThenNow1Screen({
    super.key,
    required this.state,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<AlmondsThenNow1Screen> createState() => _AlmondsThenNow1ScreenState();
}

class _AlmondsThenNow1ScreenState extends State<AlmondsThenNow1Screen>
    with TickerProviderStateMixin {
  late AnimationController _typingController;
  late Animation<double> _typingAnimation;
  late AnimationController _imageFadeController;
  late Animation<double> _imageFadeAnimation;
  late AnimationController _snickersFadeOutController;
  late Animation<double> _snickersFadeOutAnimation;
  late AnimationController _oreoFadeInController;
  late Animation<double> _oreoFadeInAnimation;
  late AnimationController _secondTypingController;
  late Animation<double> _secondTypingAnimation;
  late AnimationController _contentFadeController;
  late Animation<double> _contentFadeAnimation;
  
  bool _isInitialized = false;
  bool _hasTransitionedImages = false;
  
  final String _baseText = "Avoiding harmful ingredients can be tough";
  final String _ellipsis = "...";
  final String _secondText = "Because the ingredients in our foods have changed drastically.";
  
  @override
  void initState() {
    super.initState();
    _typingController = AnimationController(
      duration: Duration(milliseconds: 3500), // Total duration - longer for slower ellipsis
      vsync: this,
    );
    
    // Base text animation (0-0.5 of the duration = 1.75s)
    // Ellipsis animation (0.5-1.0, much slower = 1.75s for 3 dots)
    _typingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _typingController,
        curve: Interval(0.0, 1.0, curve: Curves.linear),
      ),
    );
    
    _imageFadeController = AnimationController(
      duration: Duration(milliseconds: 1200), // Slower fade
      vsync: this,
    );
    
    _imageFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _imageFadeController,
        curve: Curves.easeIn,
      ),
    );
    
    _snickersFadeOutController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    
    _snickersFadeOutAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _snickersFadeOutController,
        curve: Curves.easeOut,
      ),
    );
    
    _oreoFadeInController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    
    _oreoFadeInAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _oreoFadeInController,
        curve: Curves.easeIn,
      ),
    );
    
    _secondTypingController = AnimationController(
      duration: Duration(milliseconds: 4000), // Slower typing
      vsync: this,
    );
    
    _secondTypingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _secondTypingController,
        curve: Curves.linear,
      ),
    );
    
    _contentFadeController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    
    _contentFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _contentFadeController,
        curve: Curves.easeIn,
      ),
    );
    
    // Mark as initialized
    _isInitialized = true;
    
    // Start typing animation when screen appears
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _typingController.forward().then((_) {
          // After first typing completes, fade in snickers image
          if (mounted) {
            _imageFadeController.forward().then((_) {
              // After image fades in, start second typing animation
              if (mounted) {
                _secondTypingController.forward().then((_) {
                  // After second typing completes, fade in the continue button
                  if (mounted) {
                    _contentFadeController.forward();
                  }
                });
              }
            });
          }
        });
      }
    });
  }
  
  void _handleContinue() async {
    if (!_hasTransitionedImages) {
      // First press: fade out snickers and fade in oreo
      _hasTransitionedImages = true;
      if (mounted) {
        await _snickersFadeOutController.forward();
        if (mounted) {
          await _oreoFadeInController.forward();
        }
      }
    } else {
      // Second press: navigate to next screen
      widget.onContinue();
    }
  }
  
  @override
  void dispose() {
    _typingController.dispose();
    _imageFadeController.dispose();
    _snickersFadeOutController.dispose();
    _oreoFadeInController.dispose();
    _secondTypingController.dispose();
    _contentFadeController.dispose();
    super.dispose();
  }
  
  String _getTypedText() {
    final progress = _typingAnimation.value;
    
    // Base text completes at 0.6 (60% of animation)
    final baseTextProgress = (progress / 0.6).clamp(0.0, 1.0);
    final baseTextLength = (_baseText.length * baseTextProgress).round();
    final typedBaseText = _baseText.substring(0, baseTextLength.clamp(0, _baseText.length));
    
    // Ellipsis appears after base text (from 0.6 to 1.0) - faster animation
    if (progress >= 0.6) {
      final ellipsisProgress = ((progress - 0.6) / 0.4).clamp(0.0, 1.0); // 40% of animation for ellipsis (faster)
      // Each dot appears sequentially
      final ellipsisCount = (ellipsisProgress * 3).round().clamp(0, 3);
      return typedBaseText + _ellipsis.substring(0, ellipsisCount);
    }
    
    return typedBaseText;
  }
  
  String _getSecondTypedText() {
    final progress = _secondTypingAnimation.value;
    final textLength = (_secondText.length * progress).round();
    return _secondText.substring(0, textLength.clamp(0, _secondText.length));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 100), // Spacing to compensate for removed header
                    // Typing animation - always visible, fixed height to prevent layout shifts
                    SizedBox(
                      height: 60, // Fixed height for first typing text
                      child: AnimatedBuilder(
                        animation: _typingAnimation,
                        builder: (context, child) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24),
                              child: Text(
                                _getTypedText(),
                                style: GoogleFonts.inter(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                  height: 1.4,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    
                    SizedBox(height: 48), // Spacing above image
                    
                    // Images fade in/out after first typing completes - in fixed position
                    AnimatedBuilder(
                      animation: Listenable.merge([
                        _isInitialized ? _imageFadeAnimation : AlwaysStoppedAnimation(0.0),
                        _isInitialized ? _snickersFadeOutAnimation : AlwaysStoppedAnimation(0.0),
                        _isInitialized ? _oreoFadeInAnimation : AlwaysStoppedAnimation(0.0),
                      ]),
                      builder: (context, child) {
                        final imageFadeValue = _isInitialized ? _imageFadeAnimation.value : 0.0;
                        final snickersOpacity = _isInitialized
                            ? imageFadeValue * _snickersFadeOutAnimation.value
                            : 0.0;
                        final oreoOpacity = _isInitialized
                            ? _oreoFadeInAnimation.value
                            : 0.0;
                        
                        return SizedBox(
                          height: 300, // Fixed height to maintain position
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Snickers image - fades in then out
                              Opacity(
                                opacity: snickersOpacity,
                                child: Image.asset(
                                  'assets/then_now/thennowsnickers.png',
                                  fit: BoxFit.contain,
                                  width: double.infinity,
                                ),
                              ),
                              // Oreo image - fades in after snickers
                              Opacity(
                                opacity: oreoOpacity,
                                child: Image.asset(
                                  'assets/then_now/thennoworeo.png',
                                  fit: BoxFit.contain,
                                  width: double.infinity,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    
                    SizedBox(height: 48), // Spacing below image
                    
                    // Second typing animation below image - fixed height to prevent layout shifts
                    SizedBox(
                      height: 60, // Fixed height for second typing text
                      child: AnimatedBuilder(
                        animation: _isInitialized ? _secondTypingAnimation : AlwaysStoppedAnimation(0.0),
                        builder: (context, child) {
                          if (!_isInitialized || _secondTypingAnimation.value == 0.0) {
                            return SizedBox.shrink();
                          }
                          
                          final typedText = _getSecondTypedText();
                          final beforeDrastically = "Because the ingredients in our foods have changed ";
                          
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24),
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  style: GoogleFonts.inter(
                                    fontSize: 20, // Same size as "Avoiding harmful ingredients"
                                    fontWeight: FontWeight.w600, // Same weight
                                    color: Colors.black87, // Same color
                                    height: 1.4,
                                  ),
                                  children: [
                                    if (typedText.length <= beforeDrastically.length)
                                      TextSpan(
                                        text: typedText,
                                      )
                                    else ...[
                                      TextSpan(
                                        text: beforeDrastically,
                                      ),
                                      TextSpan(
                                        text: typedText.substring(beforeDrastically.length),
                                        style: TextStyle(fontStyle: FontStyle.italic),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    
                  ],
                ),
              ),
            ),
            
            Padding(
              padding: EdgeInsets.only(bottom: 32),
              child: AnimatedBuilder(
                animation: _isInitialized ? _contentFadeAnimation : AlwaysStoppedAnimation(0.0),
                builder: (context, child) {
                  return Opacity(
                    opacity: _isInitialized ? _contentFadeAnimation.value : 0.0,
                    child: AlmondsButton(
                      text: "Continue",
                      onPressed: _handleContinue,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}