import 'package:flutter/material.dart';
import '../../domain/models/onboarding_state.dart';
import 'oasis_welcome_screen.dart';
import 'oasis_toxins_screen.dart';
import 'oasis_testing_screen.dart';
import 'oasis_discover_screen.dart';
import 'oasis_updates_screen.dart';
import 'oasis_testimonials_screen.dart';
import 'oasis_create_account_screen.dart';
import 'oasis_who_shops_screen.dart';
import 'oasis_gender_screen.dart';
import 'oasis_priority_screen.dart';
import 'oasis_affirmation_screen.dart';
import 'oasis_source_screen.dart';
import 'oasis_other_apps_screen.dart';
import 'oasis_frustrations_screen.dart';
import 'oasis_different_screen.dart';
import 'oasis_independence_screen.dart';
import 'oasis_additives_screen.dart';
import 'oasis_then_now_1_screen.dart';
import 'oasis_then_now_2_screen.dart';
import 'oasis_evidence_screen.dart';
import 'oasis_scanner_help_screen.dart';
import 'oasis_dietary_restrictions_screen.dart';
import 'oasis_allergies_screen.dart';
import 'oasis_value_prop_screen.dart';
import 'oasis_ratings_final_screen.dart';

/// Complete 26-screen Oasis-style onboarding flow
class OasisOnboardingFlow26 extends StatefulWidget {
  final VoidCallback onComplete;
  
  const OasisOnboardingFlow26({
    super.key,
    required this.onComplete,
  });

  @override
  State<OasisOnboardingFlow26> createState() => _OasisOnboardingFlow26State();
}

class _OasisOnboardingFlow26State extends State<OasisOnboardingFlow26> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final OnboardingState _state = OnboardingState();

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _buildPages();
  }

  void _buildPages() {
    final pages = <Widget>[
      // Screens 1-7 (Original)
      OasisWelcomeScreen(onContinue: _nextPage),
      OasisToxinsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisTestingScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisDiscoverScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisUpdatesScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisTestimonialsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisCreateAccountScreen(onContinue: _nextPage, onBack: _previousPage),
      
      // Screens 8-26
      OasisWhoShopsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisGenderScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisPriorityScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisAffirmationScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisSourceScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisOtherAppsScreen(
        onContinue: () {
          setState(() {
            // Calculate next page index based on user's answer
            final currentIndex = _currentPage;
            if (_state.usedOtherApps == false) {
              // Skip frustrations screen (index + 1), go directly to different screen (index + 2)
              final targetIndex = currentIndex + 2;
              if (targetIndex < _pages.length) {
                _currentPage = targetIndex;
                _pageController.jumpToPage(targetIndex);
              } else {
                _nextPage();
              }
            } else {
              _nextPage();
            }
          });
        },
        onBack: _previousPage,
        state: _state,
      ),
    ];

    // Conditionally add frustrations screen only if user has used other apps
    if (_state.usedOtherApps == true) {
      pages.add(OasisFrustrationsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state));
    }

    // Continue with remaining screens
    pages.addAll([
      OasisDifferentScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisIndependenceScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisAdditivesScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisThenNow1Screen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisThenNow2Screen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisEvidenceScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisScannerHelpScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisDietaryRestrictionsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisAllergiesScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisValuePropScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      OasisRatingsFinalScreen(onContinue: widget.onComplete, onBack: _previousPage, state: _state),
    ]);

    _pages = pages;
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      setState(() {
        _currentPage = _currentPage + 1;
      });
      _pageController.jumpToPage(_currentPage);
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      setState(() {
        _currentPage = _currentPage - 1;
      });
      _pageController.jumpToPage(_currentPage);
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

