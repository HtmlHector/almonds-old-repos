import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Analysis Complete Page
class AlmondsAnalysisCompleteScreen extends StatefulWidget {
  const AlmondsAnalysisCompleteScreen({super.key});

  @override
  State<AlmondsAnalysisCompleteScreen> createState() =>
      _AlmondsAnalysisCompleteScreenState();
}

class _AlmondsAnalysisCompleteScreenState
    extends State<AlmondsAnalysisCompleteScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _bgTransitionController;
  late Animation<Color?> _backgroundColorAnimation;

  // Phase 1: Type "Analysis Complete" (0-2s)
  // Phase 2: Pause (2-2.5s)
  // Phase 3: Type "We've got some news..." (2.5-4.5s)
  // Phase 4: Pause (4.5-5s)
  // Phase 5: Push up to show key finding in center (5-5.5s)
  // Phase 6: Pause (5.5-6s)
  // Phase 7: Push to final position (6-6.5s)
  // Phase 8: Rectangle animations (6.5-10.5s)
  // Phase 9: Pause after rectangles (10.5-11s)
  // Phase 10: Fade in difference text (11-11.5s)
  // Phase 11: Fade in disclaimer and button (11.5-12s)

  late Animation<double> _titleTyping;
  late Animation<double> _subtitleTyping;
  late Animation<double> _keyFindingTyping;
  late Animation<double> _pushUpToCenter;
  late Animation<double> _pushToFinal;
  late Animation<double> _yourScoreAnimation;
  late Animation<double> _averageAnimation;
  late Animation<double> _yourScoreLabelFade; // Fade in for "Your Score" label
  late Animation<double> _averageLabelFade; // Fade in for "Average" label
  late Animation<double> _differenceFade;
  late Animation<double> _footerFade;

  final String _titleText = "Analysis Complete";
  final String _subtitleText = "We've got some news to break to you...";

  // Calculate seed oil/additive dependency score - always show high risk
  int _calculateHealthAwarenessScore() {
    return 64; // Fixed score showing high dependency
  }

  String _getKeyFinding() {
    return "Your responses indicate your current diet is significantly higher in seed oils and additives*";
  }

  @override
  void initState() {
    super.initState();

    // Total duration: ~16 seconds (reduced after shortening pauses)
    _controller = AnimationController(
      duration: Duration(milliseconds: 16000),
      vsync: this,
    );

    // Background color transition controller
    _bgTransitionController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _backgroundColorAnimation =
        ColorTween(
          begin: Colors.white,
          end: Color(0xFFEF4444),
        ).animate(
          CurvedAnimation(
            parent: _bgTransitionController,
            curve: Curves.easeInOut,
          ),
        );

    // Phase 1: Type "Analysis Complete" (0-2s = 0.0-0.125)
    _titleTyping = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.0, 0.125, curve: Curves.linear),
      ),
    );

    // Phase 2: Pause (2-2.5s = 0.125-0.156)
    // Phase 3: Type subtitle (2.5-4.5s = 0.156-0.281)
    _subtitleTyping = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.156, 0.281, curve: Curves.linear),
      ),
    );

    // Phase 4: Pause (4.5-5s = 0.281-0.313)
    // Phase 5: Push up to center (5-5.5s = 0.313-0.344)
    _pushUpToCenter = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.313, 0.344, curve: Curves.easeInOut),
      ),
    );

    // Phase 6: Type key finding AFTER push (5.5-9s = 0.344-0.563) - 2.5x slower, starts AFTER push
    _keyFindingTyping = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.344, 0.563, curve: Curves.linear),
      ),
    );

    // Phase 7: Pause after typing (9-9.5s = 0.563-0.594)
    // Phase 8: Push to final position (9.5-10s = 0.594-0.625)
    _pushToFinal = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.594, 0.625, curve: Curves.easeInOut),
      ),
    );

    // Phase 9: Pause before rectangles (10-10.5s = 0.625-0.656)
    // Phase 10: Sequential animations
    // "Your Score" label appears first (10.5-10.75s = 0.656-0.672)
    _yourScoreLabelFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.656, 0.672, curve: Curves.easeIn),
      ),
    );

    // Your Score rectangle animates after label (10.75-12.75s = 0.672-0.797)
    _yourScoreAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.672, 0.797, curve: Curves.easeOut), // Your Score: 2s
      ),
    );

    // "Average" label appears after Your Score rectangle completes (12.75-13s = 0.797-0.813)
    _averageLabelFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.797, 0.813, curve: Curves.easeIn),
      ),
    );

    // Average rectangle animates after Average label (13-14.5s = 0.813-0.906)
    _averageAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.813, 0.906, curve: Curves.easeInOut), // Average: 1.5s
      ),
    );

    // Phase 11: Pause after rectangles (14.75-15s = 0.922-0.938) - reduced pause (0.5s instead of 2s)
    // Phase 12: Fade in difference text (15-15.5s = 0.938-0.969)
    _differenceFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.938, 0.969, curve: Curves.easeIn),
      ),
    );

    // Phase 13: Fade in footer (15.5-16s = 0.969-1.0)
    _footerFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.969, 1.0, curve: Curves.easeIn),
      ),
    );

    // Start animation when screen appears
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  void _handleContinue() {
    // Navigate immediately for responsive feel
    if (mounted) {
      // widget.onContinue();
    }
    // Start background color transition in background (non-blocking)
    _bgTransitionController.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _bgTransitionController.dispose();
    super.dispose();
  }

  String _getTypedText(String fullText, Animation<double> typingAnimation) {
    if (typingAnimation.value <= 0) return '';
    final charCount = (fullText.length * typingAnimation.value).round();
    return fullText.substring(0, charCount.clamp(0, fullText.length));
  }

  @override
  Widget build(BuildContext context) {
    final score = _calculateHealthAwarenessScore(); // 64%
    final averageScore = 10; // 10%
    final screenHeight = MediaQuery.of(context).size.height;

    // Calculate positions
    final centerY = screenHeight * 0.5;
    final headerFinalTop = 0.0;

    return Scaffold(
      backgroundColor: _backgroundColorAnimation.value ?? Colors.white,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: Listenable.merge([_controller, _bgTransitionController]),
          builder: (context, child) {
            // Animation values for transitions
            final pushUpProgress = _pushUpToCenter.value;
            final pushFinalProgress = _pushToFinal.value;
            // Combined progress: 0 when in center, 1 when at final top position
            final combinedPushProgress =
                pushUpProgress * 0.5 + pushFinalProgress * 0.5;

            return Stack(
              children: [
                // Phase 1-7: Title - starts in center, smoothly moves to top
                Positioned(
                  top:
                      (centerY - 100) * (1 - combinedPushProgress) +
                      16 * combinedPushProgress,
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity: _titleTyping.value > 0 ? 1.0 : 0.0,
                    child: IgnorePointer(
                      ignoring: _titleTyping.value <= 0,
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _getTypedText(_titleText, _titleTyping),
                              style: GoogleFonts.inter(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                color: Colors.black,
                              ),
                            ),
                            if (_titleTyping.value >= 1.0) ...[
                              SizedBox(width: 12),
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: Color(0xFF10B981),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Subtitle - moves smoothly with title
                Positioned(
                  top:
                      (centerY - 40) * (1 - combinedPushProgress) +
                      60 * combinedPushProgress,
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity:
                        (_subtitleTyping.value > 0 && _titleTyping.value >= 1.0)
                        ? 1.0
                        : 0.0,
                    child: IgnorePointer(
                      ignoring:
                          _subtitleTyping.value <= 0 ||
                          _titleTyping.value < 1.0,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            _getTypedText(_subtitleText, _subtitleTyping),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Phase 5-7: Key finding text - types out in center, then moves to top (pulled down 1.3x for spacing)
                Positioned(
                  top:
                      centerY * (1 - pushFinalProgress) +
                      (screenHeight * 0.169) * pushFinalProgress,
                  // Pulled down 1.3x: 0.13 * 1.3 = 0.169
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity:
                        (_pushUpToCenter.value > 0 || _pushToFinal.value > 0)
                        ? 1.0
                        : 0.0,
                    child: IgnorePointer(
                      ignoring:
                          _pushUpToCenter.value <= 0 && _pushToFinal.value <= 0,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            _keyFindingTyping.value < 1.0
                                ? _getTypedText(
                                    _getKeyFinding(),
                                    _keyFindingTyping,
                                  )
                                : _getKeyFinding(),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFEF4444),
                              height: 1.3,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Phase 8: Rectangles (only show when pushed to final position)
                Positioned(
                  top: screenHeight * 0.25,
                  // Reduced spacing from "Your responses..." text
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity: _pushToFinal.value >= 1.0 ? 1.0 : 0.0,
                    child: IgnorePointer(
                      ignoring: _pushToFinal.value < 1.0,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 64),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Your Score bar
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          height: 288,
                                          // Fixed height for the container
                                          child: Align(
                                            alignment: Alignment.bottomCenter,
                                            child: AnimatedBuilder(
                                              animation: _yourScoreAnimation,
                                              builder: (context, child) {
                                                final yourScoreHeight =
                                                    288.0 *
                                                    _yourScoreAnimation.value;
                                                final animatedScore =
                                                    (score *
                                                            _yourScoreAnimation
                                                                .value)
                                                        .round();
                                                return Container(
                                                  width: double.infinity,
                                                  height: yourScoreHeight,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFEF4444),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          6,
                                                        ),
                                                  ),
                                                  child: yourScoreHeight > 0
                                                      ? Stack(
                                                          children: [
                                                            Positioned(
                                                              top: 14,
                                                              left: 0,
                                                              right: 0,
                                                              child: Text(
                                                                "$animatedScore%",
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style: GoogleFonts.inter(
                                                                  fontSize: 18,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      : SizedBox.shrink(),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        Opacity(
                                          opacity: _yourScoreLabelFade.value,
                                          child: Text(
                                            "Your Score",
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(width: 20),

                                  // Average bar
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          height: 288,
                                          // Fixed height matching Your Score container
                                          child: Align(
                                            alignment: Alignment.bottomCenter,
                                            child: AnimatedBuilder(
                                              animation: _averageAnimation,
                                              builder: (context, child) {
                                                final averageHeight =
                                                    60.0 *
                                                    _averageAnimation.value;
                                                final animatedAverage =
                                                    (averageScore *
                                                            _averageAnimation
                                                                .value)
                                                        .round();
                                                return Container(
                                                  width: double.infinity,
                                                  height: averageHeight,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFF10B981),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          6,
                                                        ),
                                                  ),
                                                  child: averageHeight > 0
                                                      ? Stack(
                                                          children: [
                                                            Positioned(
                                                              top: 10,
                                                              left: 0,
                                                              right: 0,
                                                              child: Text(
                                                                "$animatedAverage%",
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style: GoogleFonts.inter(
                                                                  fontSize: 18,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      : SizedBox.shrink(),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        Opacity(
                                          opacity: _averageLabelFade.value,
                                          child: Text(
                                            "Average",
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Phase 10: Difference statement (fades in) - positioned below rectangles
                Positioned(
                  top: screenHeight * 0.25 + 350,
                  // Below rectangles (pulled down 50px more: 288px height + 62px spacing)
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity:
                        (_differenceFade.value > 0 && _pushToFinal.value >= 1.0)
                        ? _differenceFade.value
                        : 0.0,
                    child: IgnorePointer(
                      ignoring:
                          _differenceFade.value <= 0 ||
                          _pushToFinal.value < 1.0,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "${score - averageScore}%",
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFFEF4444),
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      " higher exposure to seed oils and additives",
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Phase 11: Footer (disclaimer and button) - fades in at bottom
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity: _footerFade.value > 0 ? _footerFade.value : 0.0,
                    child: IgnorePointer(
                      // Allow clicks as soon as the footer fade interval starts (0.969)
                      // Or if animation value is >= 0.969, make it immediately clickable
                      ignoring: _controller.value < 0.969,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: 24,
                            ),
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(vertical: 14),
                                ),
                                onPressed: () {},
                                child: Text(
                                  "Get Started",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(24, 8, 24, 8),
                            child: Text(
                              "* This analysis is based on your responses and is for informational purposes only. It is not a medical diagnosis.",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: Color(0xFF6B7280),
                                height: 1.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
