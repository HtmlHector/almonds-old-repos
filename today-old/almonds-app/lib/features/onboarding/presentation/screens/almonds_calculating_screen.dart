import 'package:flutter/material.dart';
import 'dart:async';
import '../../../../widgets/animations/circular_progress_animation.dart';

/// Calculating… Page with animated circular progress
class AlmondsCalculatingScreen extends StatefulWidget {
  const AlmondsCalculatingScreen({super.key});

  @override
  State<AlmondsCalculatingScreen> createState() =>
      _AlmondsCalculatingScreenState();
}

class _AlmondsCalculatingScreenState extends State<AlmondsCalculatingScreen>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _fadeController;
  late Animation<double> _progressAnimation;
  late Animation<double> _fadeAnimation;
  double _currentProgress = 0.0;
  String _subLabel = "Understanding responses";
  Timer? _progressTimer;

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      duration: Duration(seconds: 6), // Total duration for smooth animation
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: Duration(milliseconds: 800), // 0.8 seconds fade out
      vsync: this,
    );

    // Direct animation without custom curve
    _progressAnimation = _progressController;

    // Fade out animation
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeOut,
      ),
    );

    _progressController.addListener(() {
      setState(() {
        _currentProgress = _progressAnimation.value;

        // Update sub-label based on progress
        if (_currentProgress < 0.3) {
          _subLabel = "Understanding responses";
        } else if (_currentProgress < 0.6) {
          _subLabel = "Analyzing patterns";
        } else if (_currentProgress < 0.7) {
          _subLabel = "Processing data";
        } else if (_currentProgress < 0.85) {
          _subLabel = "Building custom plan";
        } else {
          _subLabel = "Finalizing analysis";
        }
      });
    });

    // Start animation
    _startProgressAnimation();
  }

  void _startProgressAnimation() async {
    // Animate to 60% smoothly (2.5 seconds)
    await _progressController.animateTo(
      0.6,
      duration: Duration(milliseconds: 2500),
      curve: Curves.easeOut,
    );

    // Slow down between 60-70% (2 seconds for just 10% progress)
    await _progressController.animateTo(
      0.7,
      duration: Duration(milliseconds: 2000),
      curve: Curves.easeInOut,
    );

    // Continue smoothly to 100% (3 seconds)
    await _progressController.animateTo(
      1.0,
      duration: Duration(milliseconds: 3000),
      curve: Curves.easeInOut,
    );

    // Wait a moment at 100%, then fade out
    await Future.delayed(Duration(milliseconds: 300));
    if (mounted) {
      // Start fade out animation
      await _fadeController.forward();
      // Complete after fade out
      if (mounted) {
        print("Hello World!");
        // widget.onComplete();
      }
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    _fadeController.dispose();
    _progressTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Center(
            child: CircularProgressAnimation(
              progress: _currentProgress.clamp(0.0, 1.0),
              label: "Calculating...",
              subLabel: _subLabel,
              size: 192,
              // 240 * 0.8
              strokeWidth: 19, // 24 * 0.8
            ),
          ),
        ),
      ),
    );
  }
}
