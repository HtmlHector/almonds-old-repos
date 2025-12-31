import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Progressive blur header that becomes more opaque as user scrolls
/// Inspired by SwiftUI VariableBlurView implementation
class ProgressiveBlurHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final double scrollViewOffset; // Negative when scrolling down

  const ProgressiveBlurHeader({
    super.key,
    required this.title,
    this.onBackPressed,
    this.scrollViewOffset = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    // scrollViewOffset is negative when scrolling down
    final isScrollingDown = scrollViewOffset < 0;
    final scrollProgress = isScrollingDown
        ? (-scrollViewOffset / 100.0).clamp(0.0, 1.0)
        : 0.0;

    // Calculate header opacity
    final headerOpacity = (1.0 - (scrollViewOffset / 50.0)).clamp(0.0, 1.0);

    // Title size: large when at top, smaller when scrolling
    final titleFontSize =
        40.0 - (scrollProgress * 22.0); // 40px at top, 18px when scrolled
    final titleFontWeight = scrollProgress > 0.5
        ? FontWeight
              .w400 // Regular when scrolled
        : FontWeight.w700; // Bold when at top

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: IgnorePointer(
        ignoring: headerOpacity < 0.01,
        child: Opacity(
          opacity: headerOpacity,
          child: Stack(
            children: [
              // Background with blur
              Container(
                height: 120.0,
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: 10.0,
                      sigmaY: 10.0,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(
                          alpha: 0.8,
                        ), // Semi-transparent white with blur
                      ),
                    ),
                  ),
                ),
              ),

              // Arrow and title overlay
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 120.0,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 16.0,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Back arrow on the left
                        Transform.translate(
                          offset: Offset(0, -4), // Move arrow up slightly
                          child: Material(
                            color: Colors.transparent,
                            elevation: 0,
                            shadowColor: Colors.transparent,
                            child: InkWell(
                              onTap: onBackPressed,
                              borderRadius: BorderRadius.circular(24),
                              splashColor: Colors.grey.withValues(alpha: 0.1),
                              highlightColor: Colors.transparent,
                              child: Container(
                                padding: EdgeInsets.all(8),
                                child: Icon(
                                  Icons.arrow_back,
                                  color: Colors.black,
                                  size: 24,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Title centered in the remaining space
                        Expanded(
                          child: Center(
                            child: Text(
                              title,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24.0,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87,
                                height: 1.0, // Ensure consistent line height
                              ),
                            ),
                          ),
                        ),

                        // Spacer to balance the arrow on the left
                        SizedBox(width: 40), // Matches arrow width + padding
                      ],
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
