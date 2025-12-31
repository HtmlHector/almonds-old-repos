import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'welcome_screen.dart';
import 'feature_showcase_screen.dart';
import 'create_account_screen.dart';
import 'paywall_screen.dart';
import 'rating_screen.dart';

/// Main onboarding flow controller
/// Manages the multi-step onboarding process for first-time users
class OnboardingFlow extends StatefulWidget {
  final VoidCallback onComplete;
  
  const OnboardingFlow({
    super.key,
    required this.onComplete,
  });

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      WelcomeScreen(onContinue: _nextPage),
      FeatureShowcaseScreen(
        title: "Scan Any Product",
        description: "Simply scan a barcode to instantly get detailed nutritional information and health insights",
        icon: Icons.qr_code_scanner,
        color: Colors.brown,
        onContinue: _nextPage,
      ),
      FeatureShowcaseScreen(
        title: "Track Your Health",
        description: "Keep a history of all scanned products and monitor your dietary choices over time",
        icon: Icons.favorite,
        color: Colors.red,
        onContinue: _nextPage,
      ),
      FeatureShowcaseScreen(
        title: "Make Better Choices",
        description: "Get personalized recommendations and insights to help you make healthier food decisions",
        icon: Icons.lightbulb,
        color: Colors.amber,
        onContinue: _nextPage,
      ),
      CreateAccountScreen(onContinue: _nextPage),
      PaywallScreen(
        onStartTrial: _nextPage,
        onContinueFree: _nextPage,
      ),
      RatingScreen(
        onContinue: widget.onComplete,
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

  void _skipToEnd() {
    _pageController.animateToPage(
      _pages.length - 2, // Go to create account screen
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button (hidden on last three pages)
            if (_currentPage < _pages.length - 3)
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: _skipToEnd,
                  child: Text(
                    "Skip",
                    style: GoogleFonts.nunito(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              )
            else
              SizedBox(height: 48),

            // Page content
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: _pages,
              ),
            ),

            // Page indicators (hidden on last three pages)
            if (_currentPage < _pages.length - 3)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _pages.length - 2, // Don't show indicators for account/paywall
                    (index) => Container(
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? Colors.black
                            : Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              )
            else
              SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

