import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Almonds-style header with back button and logo
class AlmondsHeader extends StatelessWidget {
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const AlmondsHeader({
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
            child: SizedBox.shrink(),
          ),
          SizedBox(width: 48), // Balance the back button
        ],
      ),
    );
  }
}

