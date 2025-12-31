import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/almonds_button.dart';
import '../widgets/selectable_card.dart';
import '../widgets/progressive_blur_header.dart';
import '../../domain/models/onboarding_state.dart';

class AlmondsSymptomCheckerScreen extends StatefulWidget {
  final OnboardingState state;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsSymptomCheckerScreen({
    super.key,
    required this.state,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<AlmondsSymptomCheckerScreen> createState() => _AlmondsSymptomCheckerScreenState();
}

class _AlmondsSymptomCheckerScreenState extends State<AlmondsSymptomCheckerScreen> {
  final List<String> _selectedSymptoms = [];
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _scrollKey = GlobalKey();
  double _scrollViewOffset = 0.0;

  final Map<String, List<String>> _symptomsByCategory = {
    "Mental / Emotional": [
      "Constant brain fog",
      "Mood swings",
      "Cravings that control you",
      "Low motivation",
      "Poor focus",
    ],
    "Physical": [
      "Afternoon energy crashes",
      "Bloating or stomach discomfort",
      "Inflamed skin",
      "Weight fluctuations",
      "Digestive issues",
    ],
    "Social / Lifestyle": [
      "Fear of eating out",
      "Hiding bloating or fatigue",
      "Starting over every Monday",
      "Snapping after sugar crashes",
      "Avoiding photos after meals",
    ],
  };

  @override
  void initState() {
    super.initState();
    _selectedSymptoms.addAll(widget.state.symptoms);
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateScrollOffset();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    _updateScrollOffset();
  }

  void _updateScrollOffset() {
    if (_scrollController.hasClients) {
      // SwiftUI: scrollViewOffset is negative when scrolling down
      // We use negative scroll offset to match SwiftUI behavior
      setState(() {
        _scrollViewOffset = -_scrollController.offset;
      });
    }
  }

  void _toggleSymptom(String symptom) {
    setState(() {
      if (_selectedSymptoms.contains(symptom)) {
        _selectedSymptoms.remove(symptom);
      } else {
        _selectedSymptoms.add(symptom);
      }
      widget.state.symptoms = List.from(_selectedSymptoms);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Main content with scroll (similar to ReadableScrollView)
          Column(
            children: [
              Expanded(
                child: NotificationListener<ScrollNotification>(
                  onNotification: (notification) {
                    if (notification is ScrollUpdateNotification) {
                      _updateScrollOffset();
                    }
                    return false;
                  },
                  child: SingleChildScrollView(
                    key: _scrollKey,
                    controller: _scrollController,
                    padding: EdgeInsets.fromLTRB(24, 120, 24, 24), // Reduced top padding
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 16), // Pull it down a bit
                        
                        // Warning message above subtitle
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24), // Horizontal spacing
                          child: Transform.scale(
                            scale: 1.2,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: Color(0xFFFF6B6B), // Brighter red
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                "Excess toxins & additives in your diet can have severe negative impacts psychologically.",
                                textAlign: TextAlign.left,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        
                        SizedBox(height: 24),
                        
                        // Subtitle only (title is in header)
                        Text(
                          "Select any symptoms below:",
                          style: GoogleFonts.inter(
                            fontSize: 18 * 0.85, // 0.85 the size
                            fontWeight: FontWeight.w600, // Reduced by 1 level from w700
                            color: Colors.black87,
                          ),
                        ),
                        
                        SizedBox(height: 16),
                        
                        // Symptoms grouped by category
                        ..._symptomsByCategory.entries.toList().asMap().entries.expand((categoryIndexed) {
                          final categoryIndex = categoryIndexed.key;
                          final categoryEntry = categoryIndexed.value;
                          final categoryName = categoryEntry.key;
                          final symptoms = categoryEntry.value;
                          final widgets = <Widget>[];
                          
                          // Category header
                          widgets.add(
                            Padding(
                              padding: EdgeInsets.only(bottom: 16, top: categoryIndex == 0 ? 0 : 32),
                              child: Text(
                                categoryName,
                                style: GoogleFonts.inter(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          );
                          
                          // Symptoms in this category (numbered 1-5 per section)
                          widgets.addAll(symptoms.asMap().entries.map((entry) {
                            int indexInCategory = entry.key;
                            String symptom = entry.value;
                            return Padding(
                              padding: EdgeInsets.only(bottom: 18),
                              child: SelectableCard(
                                index: indexInCategory + 1, // Reset to 1 for each section
                                title: symptom,
                                selected: _selectedSymptoms.contains(symptom),
                                onToggle: () => _toggleSymptom(symptom),
                                multiSelect: true,
                                useRedColor: true, // Use red colors for symptoms screen
                              ),
                            );
                          }));
                          
                          return widgets;
                        }),
                        
                        SizedBox(height: 80), // Reduced space for button
                      ],
                    ),
                  ),
                ),
              ),
              
              // Button at bottom
              Container(
                color: Colors.white,
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(24, 8, 24, 16),
                    child: AlmondsButton(
                      text: "Reboot my Health",
                      onPressed: _selectedSymptoms.isNotEmpty ? widget.onContinue : null,
                      backgroundColor: Color(0xFFEF4444), // Red background
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // Progressive blur header - always on top
          ProgressiveBlurHeader(
            title: "Symptoms",
            onBackPressed: widget.onBack,
            scrollViewOffset: _scrollViewOffset,
          ),
        ],
      ),
    );
  }
}