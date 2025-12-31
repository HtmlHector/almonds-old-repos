import 'package:almonds/constants/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Welcome Screen with 4 swipeable pages
/// Page 1: Welcome to Almonds
/// Page 2: Check products for hidden toxins
/// Page 3: Independent and unbiased testing
/// Page 4: Find Clean Swaps Instantly
class AlmondsWelcomeScreen extends StatefulWidget {
  const AlmondsWelcomeScreen({super.key});

  @override
  State<AlmondsWelcomeScreen> createState() => _AlmondsWelcomeScreenState();
}

class _AlmondsWelcomeScreenState extends State<AlmondsWelcomeScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isNavigating = false;

  late AnimationController _imageAnimationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    // Animation for image fade in and slide up
    _imageAnimationController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _imageAnimationController,
        curve: Curves.easeOut,
      ),
    );

    _slideAnimation =
        Tween<Offset>(
          begin: Offset(0, 0.3), // Start 30% down from final position
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _imageAnimationController,
            curve: Curves.easeOut,
          ),
        );

    // Start animation immediately
    _imageAnimationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _imageAnimationController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_isNavigating) return; // Prevent multiple rapid calls

    if (_currentPage < 2) {
      _isNavigating = true;
      _pageController
          .nextPage(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          )
          .then((_) {
            _isNavigating = false;
          });
    } else {
      // Last page - navigate to next screen in flow
      if (!_isNavigating) {
        _isNavigating = true;
        Navigator.pushReplacementNamed(context, AppRoutes.register);
        // Reset after a delay to allow navigation to complete
        Future.delayed(Duration(milliseconds: 500), () {
          if (mounted) {
            _isNavigating = false;
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Swipeable pages
                Expanded(
                  child: Stack(
                    children: [
                      PageView(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() {
                            _currentPage = index;
                          });
                        },
                        children: [
                          // Page 1: Welcome to Almonds
                          _buildWelcomePage(),
                          // Page 2: Check products for hidden toxins
                          _buildToxinsPage(),
                          // Page 3: Independent and unbiased testing
                          _buildTestingPage(),
                        ],
                      ),

                      // White blur fade at bottom near indicators
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: IgnorePointer(
                          child: Container(
                            height: 200,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.white,
                                  Colors.white.withValues(alpha: 0.95),
                                  Colors.white.withValues(alpha: 0.7),
                                  Colors.white.withValues(alpha: 0),
                                ],
                                stops: [0.0, 0.3, 0.6, 1.0],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Page indicators and button
                Padding(
                  padding: EdgeInsets.only(bottom: 32),
                  child: Column(
                    children: [
                      // Page indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (index) {
                          return Container(
                            width: 8,
                            height: 8,
                            margin: EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _currentPage == index
                                  ? Colors.black
                                  : Colors.grey[300],
                            ),
                          );
                        }),
                      ),

                      SizedBox(height: 20),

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
                            onPressed: _nextPage,
                            child: Text(
                              _currentPage == 2 ? "Get Started" : "Continue",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Profile image anchored at top middle - completely stationary across all pages
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: Transform.translate(
                  offset: Offset(0, -50),
                  child: Image.asset(
                    'assets/images/onboarding/AlmondsPROF.png',
                    width: 182.4, // 228 * 0.8
                    height: 182.4, // 228 * 0.8
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 182.4,
                        height: 182.4,
                        color: Colors.grey[200],
                        child: Icon(
                          Icons.error_outline,
                          size: 40,
                          color: Colors.grey[400],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomePage() {
    return Stack(
      children: [
        // Main content - no scrolling
        Column(
          children: [
            SizedBox(height: 120), // Reduced space for header
            // Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Welcome to Almonds",
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
            ),

            SizedBox(height: 20),

            // Ben Jerry Image centered
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Image.asset(
                      'assets/images/onboarding/benjerry.png',
                      width: double.infinity,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: Center(
                            child: Icon(
                              Icons.error_outline,
                              size: 60,
                              color: Colors.grey[400],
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
      ],
    );
  }

  Widget _buildToxinsPage() {
    return Stack(
      children: [
        // Main content - no scrolling
        Column(
          children: [
            SizedBox(height: 120), // Reduced space for header
            // Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Check products for hidden toxins",
                textAlign: TextAlign.left,
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                  height: 1.425, // 1.5 * 0.95
                ),
              ),
            ),

            SizedBox(height: 16),

            // Subtitle
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Plastics, metals, and sketchy additives slip into everyday foods. We flag them in seconds.",
                textAlign: TextAlign.left,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Color(0xFF808080),
                  height: 1.425, // 1.5 * 0.95
                ),
              ),
            ),

            SizedBox(height: 20),

            // Image with rounded corners
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    'assets/images/onboarding/viewlabresults.png',
                    width: double.infinity,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: Center(
                          child: Icon(
                            Icons.error_outline,
                            size: 60,
                            color: Colors.grey[400],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTestingPage() {
    return Stack(
      children: [
        // Main content - no scrolling
        Column(
          children: [
            SizedBox(height: 120), // Reduced space for header
            // Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Independent and unbiased testing",
                textAlign: TextAlign.left,
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                  height: 1.425, // 1.5 * 0.95
                ),
              ),
            ),

            SizedBox(height: 16),

            // Subtitle
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Ratings come from published science and verified lab data, never ads.",
                textAlign: TextAlign.left,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Color(0xFF808080),
                  height: 1.425, // 1.5 * 0.95
                ),
              ),
            ),

            SizedBox(height: 20),

            // Image
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Image.asset(
                  'assets/images/onboarding/checkorigin.png',
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: Center(
                        child: Icon(
                          Icons.error_outline,
                          size: 60,
                          color: Colors.grey[400],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
