import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:in_app_review/in_app_review.dart';

/// Rating Screen - Final onboarding screen with testimonials
class RatingScreen extends StatefulWidget {
  final VoidCallback onContinue;
  
  const RatingScreen({
    super.key,
    required this.onContinue,
  });

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

// Static testimonials list to avoid recreation on every rebuild
const _testimonials = [
  {
    'name': 'Michael Stevens',
    'handle': '@michaels',
    'quote': "Almonds has been a lifesaver for me. The instant health ratings and toxin detection have helped me make better choices. I've eliminated harmful additives from my diet and feel more in control of my health.",
    'avatar': 'assets/aipeople/person2-modified.png',
  },
  {
    'name': 'Tony Coleman',
    'handle': '@tcoleman23',
    'quote': "I was skeptical at first, but Almonds' detailed nutritional analysis has opened my eyes to what's really in my food. The scan feature is incredibly fast and the health insights are spot-on. Highly recommend!",
    'avatar': 'assets/aipeople/person1-modified.png',
  },
  {
    'name': 'Emma Klein',
    'handle': '@healthymomma23',
    'quote': "Almonds has been incredible for protecting my family. I discovered which products contain toxic levels of harmful ingredients—things I was feeding my own child. I sleep better now knowing what's safe.",
    'avatar': 'assets/aipeople/person1-modified.png',
  },
  {
    'name': 'Jack Thompson',
    'handle': '@jackt_recovery',
    'quote': "I feel like a completely different person. After eliminating processed foods using Almonds' guidance, I'm so much more aware and energetic. At work, I'm on top of everything instead of forgetting things.",
    'avatar': 'assets/aipeople/person2-modified.png',
  },
  {
    'name': 'Maya Chen',
    'handle': '@mayachen91',
    'quote': "I want to go out, workout, and live! Everyday things have started to take on new meaning. Almonds helped me understand my food choices and I haven't felt this good in years.",
    'avatar': 'assets/aipeople/person3-modified.png',
  },
  {
    'name': 'Sarah Martinez',
    'handle': '@sarahenergized',
    'quote': "My energy levels have completely transformed. I used to struggle with constant fatigue, but now I feel alive and motivated every single day. Almonds made all the difference.",
    'avatar': 'assets/aipeople/person4-modified.png',
  },
  {
    'name': 'Jessica Williams',
    'handle': '@jesswilliams7',
    'quote': "I can't believe how much clearer my thinking has become. Brain fog is completely gone, and I can focus on my work like never before. All thanks to making better food choices with Almonds.",
    'avatar': 'assets/aipeople/person5-modified.png',
  },
];

class _RatingScreenState extends State<RatingScreen> {
  Timer? _ratingTimer;

  @override
  void initState() {
    super.initState();
    // Show native rating dialog after 3 seconds
    _ratingTimer = Timer(Duration(seconds: 3), () {
      if (mounted) {
        _requestReview();
      }
    });
  }

  @override
  void dispose() {
    _ratingTimer?.cancel();
    super.dispose();
  }

  Future<void> _requestReview() async {
    if (!mounted) return;
    
    final InAppReview inAppReview = InAppReview.instance;
    
    if (await inAppReview.isAvailable()) {
      if (mounted) {
        inAppReview.requestReview();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final testimonials = _testimonials;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        child: SafeArea(
          child: Column(
            children: [
              // Back button
              Padding(
                padding: EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
              ),
              
              // Scrollable content
              Expanded(
                child: Container(
                  color: Colors.white,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                    children: [
                      SizedBox(height: 20),
                      
                      // Title
                      Text(
                        "Give us a rating",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.nunito(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                        ),
                      ),
                      
                      SizedBox(height: 40),
                      
                      // Laurels and Stars
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Left laurel (silver wreath - circular decorative element)
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey[400]!,
                                width: 2.5,
                              ),
                            ),
                            child: Center(
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.grey[400]!,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          
                          SizedBox(width: 20),
                          
                          // Five stars in center
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(5, (index) {
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 3),
                                child: Icon(
                                  Icons.star,
                                  color: Color(0xFFFFB800), // Gold
                                  size: 38,
                                ),
                              );
                            }),
                          ),
                          
                          SizedBox(width: 20),
                          
                          // Right laurel (silver wreath - circular decorative element)
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey[400]!,
                                width: 2.5,
                              ),
                            ),
                            child: Center(
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.grey[400]!,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 32),
                      
                      // Subtitle
                      Text(
                        "This app was designed for people like you.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.nunito(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      
                      SizedBox(height: 24),
                      
                      // Profile pictures with count
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ...List.generate(3, (index) {
                            return Transform.translate(
                              offset: Offset(index > 0 ? -12.0 * index : 0, 0),
                              child: Container(
                                key: ValueKey('profile_$index'),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                child: RepaintBoundary(
                                child: ClipOval(
                                  child: Image.asset(
                                    testimonials[index]['avatar'] as String,
                                    width: 40,
                                    height: 40,
                                    fit: BoxFit.cover,
                                    gaplessPlayback: true,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 40,
                                        height: 40,
                                        color: Colors.grey[300],
                                        child: Icon(Icons.person, color: Colors.grey[600]),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          );
                          }),
                          SizedBox(width: 12),
                          Text(
                            "+ 100,000 people",
                            style: GoogleFonts.nunito(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 40),
                      
                      // Testimonials
                      ...testimonials.asMap().entries.map((entry) {
                        final index = entry.key;
                        final testimonial = entry.value;
                        return Container(
                          key: ValueKey('testimonial_$index'),
                          margin: EdgeInsets.only(bottom: 16),
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.grey[50], // Light grey
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.grey[300]!,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Profile picture
                              RepaintBoundary(
                                child: ClipOval(
                                  child: Image.asset(
                                    testimonial['avatar'] as String,
                                    width: 48,
                                    height: 48,
                                    fit: BoxFit.cover,
                                    gaplessPlayback: true,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 48,
                                        height: 48,
                                        color: Colors.grey[600],
                                        child: Icon(Icons.person, color: Colors.grey[400]),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              
                              SizedBox(width: 12),
                              
                              // Content
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Name and stars row
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                testimonial['name'] as String,
                                                style: GoogleFonts.nunito(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                              Text(
                                                testimonial['handle'] as String,
                                                style: GoogleFonts.nunito(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.black54,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // Five stars
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: List.generate(5, (starIndex) {
                                            return Icon(
                                              Icons.star,
                                              color: Color(0xFFFFB800), // Gold
                                              size: 16,
                                            );
                                          }),
                                        ),
                                      ],
                                    ),
                                    
                                    SizedBox(height: 12),
                                    
                                    // Quote
                                    Text(
                                      '"${testimonial['quote'] as String}"',
                                      style: GoogleFonts.nunito(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black87,
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      
                      SizedBox(height: 32),
                    ],
                  ),
                ),
                ),
              ),
              
              // Next button
              Padding(
                padding: EdgeInsets.all(24),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: widget.onContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      "Next",
                      style: GoogleFonts.nunito(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

