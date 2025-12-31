import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/progressive_blur_header.dart';
import '../widgets/almonds_button.dart';

class AlmondsTestimonialsBenefitsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsTestimonialsBenefitsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<AlmondsTestimonialsBenefitsScreen> createState() => _AlmondsTestimonialsBenefitsScreenState();
}

class _AlmondsTestimonialsBenefitsScreenState extends State<AlmondsTestimonialsBenefitsScreen>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  double _scrollViewOffset = 0.0;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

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
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _handleContinue() {
    // Start fade-out animation
    _fadeController.forward().then((_) {
      // After fade-out completes, trigger navigation
      widget.onContinue();
    });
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
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    return Stack(
      children: [
        // Scrollable content
        SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              // Top spacing for header
              SizedBox(height: 140),
              
              // Testimonials list
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    _buildTestimonial(
                      title: "What you eat shapes how you think and perform",
                      name: "Andrew Huberman",
                      handle: "@neurooptimize",
                      text: "What you eat directly impacts your brain function and energy. Eliminating processed foods and toxins is one of the most powerful interventions for optimizing performance.",
                      imagePath: "assets/aipeople/andrewhuberman-modified.png",
                      stars: null,
                    ),
                    
                    SizedBox(height: 24),
                    
                    _buildTestimonial(
                      title: "Quality over calories, always",
                      name: "Peter Attia",
                      handle: "@longevitycoach",
                      text: "Food quality matters more than calories. Understanding what's in your food and avoiding harmful additives is fundamental to longevity and metabolic health.",
                      imagePath: "assets/aipeople/peterattia.png",
                      stars: null,
                    ),
                    
                    SizedBox(height: 24),
                    
                    _buildTestimonial(
                      title: "Protecting my family is everything",
                      name: "Emma Klein",
                      handle: "@healthymomma23",
                      text: "Almonds has been a lifesaver. I discovered which Gerber baby products contain toxic levels of lead—things I was feeding my own child. I sleep better now.",
                      imagePath: "assets/aipeople/person1-modified.png",
                      stars: 5,
                    ),
                    
                    SizedBox(height: 24),
                    
                    _buildTestimonial(
                      title: "Finally feel like myself again",
                      name: "Jack Thompson",
                      handle: "@jackt_recovery",
                      text: "I feel like a completely different person. After only 11 days, I'm so much more talkative and aware. At work, I'm on top of everything instead of forgetting things.",
                      imagePath: "assets/aipeople/person2-modified.png",
                      stars: 5,
                    ),
                    
                    SizedBox(height: 24),
                    
                    _buildTestimonial(
                      title: "I actually want to live again",
                      name: "Maya Chen",
                      handle: "@mayachen91",
                      text: "I want to go out, workout, and live! Everyday things have started to take on new meaning. I haven't felt these emotions in 4 years.",
                      imagePath: "assets/aipeople/person3-modified.png",
                      stars: 5,
                    ),
                    
                    SizedBox(height: 24),
                    
                    _buildTestimonial(
                      title: "No more crashing in the afternoon",
                      name: "Sarah Martinez",
                      handle: "@sarahenergized",
                      text: "My energy levels have completely transformed. I used to struggle with constant fatigue, but now I feel alive and motivated every single day.",
                      imagePath: "assets/aipeople/person4-modified.png",
                      stars: 5,
                    ),
                    
                    SizedBox(height: 24),
                    
                    _buildTestimonial(
                      title: "Brain fog is finally gone",
                      name: "Jessica Williams",
                      handle: "@jesswilliams7",
                      text: "I can't believe how much clearer my thinking has become. Brain fog is completely gone, and I can focus on my work like never before.",
                      imagePath: "assets/aipeople/person5-modified.png",
                      stars: 5,
                    ),
                    
                    SizedBox(height: 100), // Bottom spacing for button
                  ],
                ),
              ),
            ],
          ),
        ),
        
        // Header with blur
        ProgressiveBlurHeader(
          title: "Diet Rewiring Benefits",
          onBackPressed: widget.onBack,
          scrollViewOffset: _scrollViewOffset,
        ),
        
        // Continue button at bottom
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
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
                onPressed: _handleContinue,
                backgroundColor: Color(0xFF8B4513), // Brown button
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTestimonial({
    required String title,
    required String name,
    required String handle,
    required String text,
    required String imagePath,
    int? stars,
  }) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey[300]!,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Avatar, Name/Handle, Stars
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile picture
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    imagePath,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      // Fallback if image fails to load
                      return Container(
                        color: Colors.grey[300],
                        child: Icon(
                          Icons.person,
                          color: Colors.grey[600],
                          size: 32,
                        ),
                      );
                    },
                  ),
                ),
              ),
              
              SizedBox(width: 12),
              
              // Name and handle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            name,
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        SizedBox(width: 8),
                        Image.asset(
                          "assets/checkmark-removebg-preview.png",
                          width: 20,
                          height: 20,
                          errorBuilder: (context, error, stackTrace) {
                            return SizedBox(width: 20, height: 20);
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 2),
                    Text(
                      handle,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Star rating (only show if stars is provided)
              if (stars != null)
                Row(
                  children: List.generate(
                    stars,
                    (index) => Icon(
                      Icons.star,
                      color: Color(0xFFFFB800), // Gold color
                      size: 20,
                    ),
                  ),
                ),
            ],
          ),
          
          SizedBox(height: 16),
          
          // Bold title (right above the quote)
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: Colors.black87,
            ),
          ),
          
          SizedBox(height: 8),
          
          // Testimonial quote
          Text(
            '"$text"',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

