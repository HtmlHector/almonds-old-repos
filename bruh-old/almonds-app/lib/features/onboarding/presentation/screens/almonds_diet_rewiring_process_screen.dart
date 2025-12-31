import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/progressive_blur_header.dart';
import '../widgets/almonds_button.dart';

class AlmondsDietRewiringProcessScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsDietRewiringProcessScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<AlmondsDietRewiringProcessScreen> createState() => _AlmondsDietRewiringProcessScreenState();
}

class _AlmondsDietRewiringProcessScreenState extends State<AlmondsDietRewiringProcessScreen>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  double _scrollViewOffset = 0.0;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _typingController;
  late Animation<double> _typingAnimation;
  
  final String _textToType = "Almonds makes you 3× more likely to feel healthier, stronger, and in control of what you eat.";
  double? _fullTextWidth;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateScrollOffset();
    });
    
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeIn,
      ),
    );
    
    // Typing animation controller
    _typingController = AnimationController(
      duration: Duration(milliseconds: 2500), // 2.5 seconds to type the text
      vsync: this,
    );
    _typingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _typingController,
        curve: Curves.linear,
      ),
    );
    
    // Calculate full text width once to prevent layout shifts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: _textToType,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            height: 1.4,
            letterSpacing: -0.48,
          ),
        ),
        maxLines: null,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout(maxWidth: double.infinity);
      setState(() {
        _fullTextWidth = textPainter.maxIntrinsicWidth;
      });
    });
    
    // Start fade in immediately
    _fadeController.forward();
    
    // Start typing animation after fade completes
    _fadeController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(Duration(milliseconds: 300), () {
          if (mounted) {
            _typingController.forward();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _fadeController.dispose();
    _typingController.dispose();
    super.dispose();
  }
  
  String _getTypedText() {
    if (_typingAnimation.value <= 0) return '';
    final charCount = (_textToType.length * _typingAnimation.value).round();
    return _textToType.substring(0, charCount.clamp(0, _textToType.length));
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
          // Main content with fade animation
          Column(
            children: [
              // Header spacing
              SizedBox(height: 140),
              
              // Image content - takes available space but leaves room for text
              Expanded(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Center(
                    child: Transform.translate(
                      offset: Offset(0, -40),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24),
                        child: Image.asset(
                          "assets/dietrewiringprocess.png",
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 400,
                              color: Colors.grey[200],
                              child: Center(
                                child: Icon(
                                  Icons.error_outline,
                                  color: Colors.grey[400],
                                  size: 48,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              
              // Text between graph and button - positioned above button with typing animation
              FadeTransition(
                opacity: _fadeAnimation,
                child: Transform.translate(
                  offset: Offset(0, -150), // Move up 150px (200px - 50px)
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(24, 16, 24, 100), // Bottom padding to account for button
                    child: SizedBox(
                      height: 70, // Fixed height to prevent layout shifts (accommodates 3-4 lines)
                      width: double.infinity, // Full width to prevent horizontal shifts
                      child: AnimatedBuilder(
                        animation: _typingAnimation,
                        builder: (context, child) {
                          // Use pre-calculated width to prevent layout shifts when emoji appears
                          return Center(
                            child: Container(
                              width: _fullTextWidth ?? double.infinity,
                              alignment: Alignment.center,
                              child: Text(
                                _getTypedText(),
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                  height: 1.4,
                                  letterSpacing: -0.48, // -3% of fontSize (16 * -0.03)
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // Header with blur (always visible, no fade)
          ProgressiveBlurHeader(
            title: "Diet Rewiring Benefits",
            onBackPressed: widget.onBack,
            scrollViewOffset: _scrollViewOffset,
          ),
          
          // Continue button anchored at bottom (always visible, no fade)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: AlmondsButton(
                    text: "Continue",
                    onPressed: widget.onContinue,
                    backgroundColor: Color(0xFF8B4513), // Brown button
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

