import 'package:flutter/material.dart';

/// Thin progress bar showing onboarding progress with smooth animation
class OnboardingProgressBar extends StatefulWidget {
  final int currentStep;
  final int totalSteps;

  const OnboardingProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  State<OnboardingProgressBar> createState() => _OnboardingProgressBarState();
}

class _OnboardingProgressBarState extends State<OnboardingProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _previousProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );

    // Calculate current progress
    final currentProgress = widget.totalSteps > 1
        ? widget.currentStep / (widget.totalSteps - 1)
        : 0.0;

    // Calculate previous step's progress to animate from
    final previousStepProgress = widget.totalSteps > 1 && widget.currentStep > 0
        ? (widget.currentStep - 1) / (widget.totalSteps - 1)
        : 0.0;

    _previousProgress = currentProgress;

    // Animate from previous step to current step
    _animation =
        Tween<double>(
          begin: previousStepProgress,
          end: currentProgress,
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.easeInOut,
          ),
        );

    // Start animation immediately when widget is created
    _controller.forward();
  }

  @override
  void didUpdateWidget(OnboardingProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentStep != widget.currentStep) {
      // Calculate new progress
      final newProgress = widget.totalSteps > 1
          ? widget.currentStep / (widget.totalSteps - 1)
          : 0.0;

      // Update animation to animate from previous to new progress
      _animation =
          Tween<double>(
            begin: _previousProgress,
            end: newProgress,
          ).animate(
            CurvedAnimation(
              parent: _controller,
              curve: Curves.easeInOut,
            ),
          );

      _previousProgress = newProgress;
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 12,
      margin: EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Stack(
        children: [
          // Background (full width)
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          // Animated progress fill with gradient
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: _animation.value,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF86EFAC), // Light green
                          Color(0xFF10B981), // Dark green
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
