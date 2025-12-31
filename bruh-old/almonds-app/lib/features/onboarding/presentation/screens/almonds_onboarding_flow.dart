import 'package:flutter/material.dart';
import '../../domain/models/onboarding_state.dart';
import 'oasis_welcome_screen.dart';
import 'oasis_toxins_screen.dart';
import 'oasis_testing_screen.dart';
import 'oasis_discover_screen.dart';
import 'oasis_updates_screen.dart';
import 'oasis_testimonials_screen.dart';
import 'oasis_create_account_screen.dart';

/// Almonds-style onboarding flow with 7 screens
class OasisOnboardingFlow extends StatefulWidget {
  final VoidCallback onComplete;
  
  const OasisOnboardingFlow({
    super.key,
    required this.onComplete,
  });

  @override
  State<OasisOnboardingFlow> createState() => _OasisOnboardingFlowState();
}

class _OasisOnboardingFlowState extends State<OasisOnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final OnboardingState _state = OnboardingState();

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      OasisWelcomeScreen(onContinue: _nextPage),
      OasisToxinsScreen(
        onContinue: _nextPage,
        onBack: _previousPage,
        state: _state,
      ),
      OasisTestingScreen(
        onContinue: _nextPage,
        onBack: _previousPage,
        state: _state,
      ),
      OasisDiscoverScreen(
        onContinue: _nextPage,
        onBack: _previousPage,
        state: _state,
      ),
      OasisUpdatesScreen(
        onContinue: _nextPage,
        onBack: _previousPage,
        state: _state,
      ),
      OasisTestimonialsScreen(
        onContinue: _nextPage,
        onBack: _previousPage,
        state: _state,
      ),
      OasisCreateAccountScreen(
        onContinue: widget.onComplete,
        onBack: _previousPage,
      ),
    ];
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: _pageController,
      physics: NeverScrollableScrollPhysics(), // Disable swipe, use buttons only
      onPageChanged: (index) {
        setState(() {
          _currentPage = index;
        });
      },
      children: _pages,
    );
  }
}

