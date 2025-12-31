import 'package:almonds/features/authentication/presentation/screens/registration_screen.dart';
import 'package:almonds/features/paywall/presentations/screens/paywall_screen.dart';
import 'package:flutter/material.dart';
import '../../domain/models/onboarding_state.dart';

// Widgets
import '../widgets/almonds_header.dart';
import '../widgets/progress_bar.dart';

// Welcome screens
import 'almonds_welcome_screen.dart';

// Signup
import 'almonds_signup_screen.dart';

// Question screens
import 'almonds_why_healthy_screen.dart';
import 'almonds_nutrition_quality_screen.dart';
import 'almonds_feel_after_eat_screen.dart';
import 'almonds_worry_screen.dart';
import 'almonds_ultra_processed_screen.dart';
import 'almonds_water_filter_screen.dart';
import 'almonds_plastic_containers_screen.dart';
import 'almonds_canned_foods_screen.dart';
import 'almonds_understand_food_screen.dart';
import 'almonds_check_labels_screen.dart';
import 'almonds_easy_healthy_screen.dart';
import 'almonds_symptom_checker_screen.dart';

// Analysis screens
import 'almonds_calculating_screen.dart';
import 'almonds_analysis_complete_screen.dart';
import 'almonds_symptoms_lottie_flow.dart';
import 'almonds_symptoms_lottie_good_flow.dart';

// Allergies and Dietary Restrictions
import 'almonds_allergies_screen.dart';
import 'almonds_dietary_restrictions_screen.dart';

// Testimonials
import 'almonds_testimonials_benefits_screen.dart';
import 'almonds_diet_rewiring_process_screen.dart';

// Goals
import 'almonds_choose_goals_screen.dart';

// Notifications
import 'almonds_notifications_screen.dart';

// Signature and Welcome
import 'almonds_sign_commitment_screen.dart';
import 'almonds_welcome_typing_screen.dart';
import 'almonds_super_wall_screen.dart';

class AlmondsOnboardingFlowNew extends StatefulWidget {
  final VoidCallback onComplete;

  const AlmondsOnboardingFlowNew({
    super.key,
    required this.onComplete,
  });

  @override
  State<AlmondsOnboardingFlowNew> createState() =>
      _AlmondsOnboardingFlowNewState();
}

class _AlmondsOnboardingFlowNewState extends State<AlmondsOnboardingFlowNew> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  int _previousPageIndex = 0;
  bool _isNavigating = false;
  late final OnboardingState _state = OnboardingState();

  late final List<Widget> _pages = [
    // 1. Welcome Screens (internal PageView)
    AlmondsWelcomeScreen(
      state: _state,
      onContinue: _nextPage,
    ),

    // 2. Signup Page (or skip)
    // AlmondsSignupScreen(
    //   onContinue: _nextPage,
    //   onSkip: _nextPage,
    // ),
    RegistrationScreen(
      onContinue: _nextPage,
    ),

    // 3-10. Question screens with progress bar (Questions 3-10)
    AlmondsWhyHealthyScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    AlmondsNutritionQualityScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    AlmondsFeelAfterEatScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    AlmondsWorryScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    AlmondsUltraProcessedScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    AlmondsWaterFilterScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    AlmondsPlasticContainersScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    AlmondsCannedFoodsScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 9. Understand Food Question
    AlmondsUnderstandFoodScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 10. Check Labels Question
    AlmondsCheckLabelsScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 11. Easy Healthy Question
    AlmondsEasyHealthyScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 12. Allergies
    AlmondsAllergiesScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 13. Dietary Restrictions
    AlmondsDietaryRestrictionsScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 14. Calculating Page
    AlmondsCalculatingScreen(
      onComplete: _transitionToAnalysisComplete,
      onBack: _previousPage,
    ),

    // 13. Analysis Complete Page
    AlmondsAnalysisCompleteScreen(
      state: _state,
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 14. Symptom Checker (no question number)
    AlmondsSymptomCheckerScreen(
      state: _state,
      onContinue: _transitionToRedScreens,
      onBack: _previousPage,
    ),

    // 15-18. Symptoms Lottie Flow (4 red screens + 1 transition)
    AlmondsSymptomsLottieFlow(
      state: _state,
      onComplete: _transitionToGreenScreens,
      onBack: _previousPage,
    ),

    // 19-22. Good Lottie Flow (4 green screens)
    AlmondsSymptomsLottieGoodFlow(
      state: _state,
      onComplete: _nextPage,
      onBack: _previousPage,
    ),

    // 23. Testimonials Benefits Screen
    AlmondsTestimonialsBenefitsScreen(
      onContinue: _transitionToDietRewiringProcess,
      onBack: _previousPage,
    ),

    // 24. Diet Rewiring Process Screen
    AlmondsDietRewiringProcessScreen(
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 25. Notifications Screen
    AlmondsNotificationsScreen(
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 26. Choose Goals Screen (Rating)
    AlmondsChooseGoalsScreen(
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 27. Sign Commitment Screen
    AlmondsSignCommitmentScreen(
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 28. Welcome Typing Screen
    AlmondsWelcomeTypingScreen(
      onContinue: _nextPage,
      onBack: _previousPage,
    ),

    // 29. Super Wall Screen
  ];

  void _nextPage() {
    if (_isNavigating) return; // Prevent multiple rapid calls

    if (_currentPage < _pages.length - 1) {
      _isNavigating = true;
      final nextPage = _currentPage + 1;

      setState(() {
        _currentPage = nextPage;
      });

      // Ensure PageController is attached before navigating
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_pageController.hasClients) {
          // Use animateToPage for smoother transitions
          _pageController
              .animateToPage(
                nextPage,
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              )
              .then((_) {
                _isNavigating = false;
              })
              .catchError((error) {
                // If animation fails, try jumpToPage as fallback
                if (_pageController.hasClients) {
                  _pageController.jumpToPage(nextPage);
                }
                _isNavigating = false;
              });
        } else {
          _isNavigating = false;
        }
      });
    }
  }

  void _transitionToRedScreens() {
    // Specific animated transition from symptoms screen to red screens
    if (_isNavigating) return;

    if (_currentPage < _pages.length - 1) {
      _isNavigating = true;
      final nextPage = _currentPage + 1;

      setState(() {
        _currentPage = nextPage;
      });

      _pageController
          .animateToPage(
            nextPage,
            duration: Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          )
          .then((_) {
            _isNavigating = false;
          });
    }
  }

  void _transitionToGreenScreens() {
    // Specific animated transition from transition (blue) screen to green screens
    if (_isNavigating) return;

    if (_currentPage < _pages.length - 1) {
      _isNavigating = true;
      final nextPage = _currentPage + 1;

      setState(() {
        _currentPage = nextPage;
      });

      _pageController
          .animateToPage(
            nextPage,
            duration: Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          )
          .then((_) {
            _isNavigating = false;
          });
    }
  }

  void _transitionToAnalysisComplete() {
    // Instant transition from calculating to analysis complete (no slide animation)
    if (_isNavigating) return;

    if (_currentPage < _pages.length - 1) {
      _isNavigating = true;
      final nextPage = _currentPage + 1;

      setState(() {
        _currentPage = nextPage;
      });

      // Use jumpToPage for instant transition (no animation)
      _pageController.jumpToPage(nextPage);
      _isNavigating = false;
    }
  }

  void _transitionToDietRewiringProcess() {
    // Fade transition from testimonials to diet rewiring process screen
    if (_isNavigating) return;

    // Find the index of diet rewiring process screen (should be testimonials + 1)
    final testimonialsIndex = _pages.indexWhere(
      (page) => page is AlmondsTestimonialsBenefitsScreen,
    );
    final dietRewiringIndex = testimonialsIndex + 1;

    if (dietRewiringIndex < _pages.length) {
      _isNavigating = true;

      // Update state first to trigger fade
      setState(() {
        _previousPageIndex = _currentPage;
        _currentPage = dietRewiringIndex;
      });

      // Use jumpToPage for instant fade (no slide animation)
      _pageController.jumpToPage(dietRewiringIndex);

      _isNavigating = false;
    }
  }

  void _previousPage() {
    if (_isNavigating) return; // Prevent multiple rapid calls

    if (_currentPage > 0) {
      _isNavigating = true;
      final prevPage = _currentPage - 1;

      setState(() {
        _currentPage = prevPage;
      });

      _pageController
          .animateToPage(
            prevPage,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          )
          .then((_) {
            _isNavigating = false;
          });
    }
  }

  void _skipToSecondTestimonial() {
    // Skip to Diet Rewiring Process Screen (second testimonial screen)
    final dietRewiringIndex = _pages.indexWhere(
      (page) => page is AlmondsDietRewiringProcessScreen,
    );
    print(
      'Skip called: dietRewiringIndex=$dietRewiringIndex, _currentPage=$_currentPage',
    ); // Debug

    if (dietRewiringIndex != -1) {
      // Reset navigation flag to allow skip
      _isNavigating = false;

      setState(() {
        _previousPageIndex = _currentPage;
        _currentPage = dietRewiringIndex;
      });

      print('Navigating to page $dietRewiringIndex'); // Debug

      _pageController
          .animateToPage(
            dietRewiringIndex,
            duration: Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          )
          .then((_) {
            print('Navigation complete'); // Debug
            _isNavigating = false;
          })
          .catchError((error) {
            print('Navigation error: $error'); // Debug
            _isNavigating = false;
          });
    } else {
      print('dietRewiringIndex not found!'); // Debug
    }
  }

  void _skipToBlueScreens() {
    // Skip to Good Lottie Flow (index 16 based on the pages list)
    // Welcome(0), Signup(1), Questions(2-11), Calculating(12), Analysis(13),
    // Symptoms(14), Bad+Transition(15), Good Flow at 16
    const int goodFlowIndex = 16;
    if (_currentPage < goodFlowIndex) {
      setState(() {
        _currentPage = goodFlowIndex;
      });
      _pageController.animateToPage(
        goodFlowIndex,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  // Helper to check if current page is a numbered question screen (indices 2-12)
  // These are the 11 question screens (Question #1 through Question #11)
  bool _isQuestionScreen() {
    return _currentPage >= 2 && _currentPage <= 12;
  }

  // Get the current question step (0-10 for questions 1-11)
  int _getQuestionStep() {
    if (!_isQuestionScreen()) return 0;
    return _currentPage - 2; // Page 2 = step 0, Page 3 = step 1, etc.
  }

  @override
  Widget build(BuildContext context) {
    // Check if transitioning to/from diet rewiring screen for fade transition
    final testimonialsIndex = _pages.indexWhere(
      (page) => page is AlmondsTestimonialsBenefitsScreen,
    );
    final dietRewiringIndex = _pages.indexWhere(
      (page) => page is AlmondsDietRewiringProcessScreen,
    );
    final isTransitioningToDietRewiring =
        _currentPage == dietRewiringIndex &&
        _previousPageIndex == testimonialsIndex;

    // Use fade transition when going to diet rewiring screen, otherwise use PageView with fixed header
    if (isTransitioningToDietRewiring) {
      return AnimatedSwitcher(
        duration: Duration(milliseconds: 400),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: IndexedStack(
          key: ValueKey(_currentPage),
          index: _currentPage,
          children: _pages,
        ),
      );
    } else {
      return Stack(
        children: [
          // Main PageView with all pages
          PageView(
            controller: _pageController,
            physics: NeverScrollableScrollPhysics(),
            onPageChanged: (index) {
              setState(() {
                _previousPageIndex = _currentPage;
                _currentPage = index;
              });
            },
            children: _pages,
          ),

          // Fixed header and progress bar overlay for question screens
          if (_isQuestionScreen())
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.white,
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AlmondsHeader(
                        showBackButton: true,
                        onBackPressed: _previousPage,
                      ),
                      OnboardingProgressBar(
                        currentStep: _getQuestionStep(),
                        totalSteps: 11,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      );
    }
  }
}
