import 'package:flutter/material.dart';
import '../../domain/models/onboarding_state.dart';
import 'almonds_welcome_screen.dart';
import 'almonds_worry_screen.dart';
import 'almonds_healthy_hard_screen.dart';
import 'almonds_confidence_screen.dart';
import 'almonds_check_labels_screen.dart';
import 'almonds_care_about_screen.dart';
import 'almonds_feel_after_eat_screen.dart';
import 'almonds_easy_healthy_screen.dart';
import 'almonds_used_scanning_apps_screen.dart';
import 'almonds_who_shops_screen.dart';
import 'almonds_gender_screen.dart';
import 'almonds_priority_screen.dart';
import 'almonds_affirmation_screen.dart';
import 'almonds_testimonial_1_screen.dart';
import 'almonds_testimonial_2_screen.dart';
import 'almonds_source_screen.dart';
import 'almonds_other_apps_screen.dart';
import 'almonds_frustrations_screen.dart';
import 'almonds_different_screen.dart';
import 'almonds_additives_screen.dart';
import 'almonds_then_now_1_screen.dart';
import 'almonds_then_now_2_screen.dart';
import 'almonds_evidence_screen.dart';
import 'almonds_scanner_help_screen.dart';
import 'almonds_dietary_restrictions_screen.dart';
import 'almonds_allergies_screen.dart';
import 'almonds_value_prop_screen.dart';
import 'almonds_ratings_final_screen.dart';
import 'almonds_create_account_screen.dart';

/// Complete 26-screen Almonds-style onboarding flow
class AlmondsOnboardingFlow26 extends StatefulWidget {
  final VoidCallback onComplete;
  
  const AlmondsOnboardingFlow26({
    super.key,
    required this.onComplete,
  });

  @override
  State<AlmondsOnboardingFlow26> createState() => _AlmondsOnboardingFlow26State();
}

class _AlmondsOnboardingFlow26State extends State<AlmondsOnboardingFlow26> {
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
    _pages = [
      // Welcome screen with 4 swipeable pages (toxins, testing, discover included)
      AlmondsWelcomeScreen(onContinue: _nextPage, state: _state),
      
      // NEW: 8 Question screens at the beginning
      AlmondsWorryScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsHealthyHardScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsConfidenceScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsCheckLabelsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsCareAboutScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsFeelAfterEatScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsEasyHealthyScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsUsedScanningAppsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      
      // Existing screens
      AlmondsWhoShopsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsGenderScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsPriorityScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsAffirmationScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsTestimonial1Screen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsTestimonial2Screen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsSourceScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsOtherAppsScreen(
        onContinue: () {
          setState(() {
            // If user selected "No", skip frustrations screen and go directly to "Different" screen
            // OtherApps is now at index 17, frustrations at 18, different at 19
            if (_state.usedOtherApps == false) {
              _currentPage = 19;
              _pageController.jumpToPage(19);
            } else {
              _nextPage();
            }
          });
        },
        onBack: _previousPage,
        state: _state,
      ),
      // Always include frustrations screen - will be skipped if user selected "No"
      AlmondsFrustrationsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      // Continue with remaining screens
      AlmondsDifferentScreen(
        onContinue: _nextPage,
        onBack: () {
          // If user selected "No" (skipped frustrations), go back 2 pages instead of 1
          if (_state.usedOtherApps == false) {
            setState(() {
              _currentPage = _currentPage - 2;
              _pageController.jumpToPage(_currentPage);
            });
          } else {
            _previousPage();
          }
        },
        state: _state,
      ),
      AlmondsAdditivesScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsThenNow1Screen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsThenNow2Screen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsEvidenceScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsScannerHelpScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsDietaryRestrictionsScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsAllergiesScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsValuePropScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsRatingsFinalScreen(onContinue: _nextPage, onBack: _previousPage, state: _state),
      AlmondsCreateAccountScreen(onContinue: widget.onComplete, onBack: _previousPage),
    ];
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

