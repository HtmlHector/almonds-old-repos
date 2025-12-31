import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Oasis-style header with back button and logo
class OasisHeader extends StatelessWidget {
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const OasisHeader({
    super.key,
    this.showBackButton = false,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          if (showBackButton)
            IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
            )
          else
            SizedBox(width: 48),
          Expanded(
            child: Center(
              child: Text(
                "Oasis",
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF8B4513), // Oasis brown
                ),
              ),
            ),
          ),
          SizedBox(width: 48), // Balance the back button
        ],
      ),
    );
  }
}

