import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Oasis-style primary button (black background, white text, fully rounded)
class OasisButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isSecondary;
  final Widget? icon;

  const OasisButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isSecondary = false,
    this.icon,
  });

  @override
  State<OasisButton> createState() => _OasisButtonState();
}

class _OasisButtonState extends State<OasisButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed?.call();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: Container(
        width: double.infinity,
        height: 56,
        margin: EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: widget.isSecondary
              ? Colors.white
              : (_isPressed ? Color(0xFF222222) : Colors.black),
          borderRadius: BorderRadius.circular(9999), // Fully rounded
          border: widget.isSecondary
              ? Border.all(color: Colors.black, width: 1.5)
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              widget.icon!,
              SizedBox(width: 12),
            ],
            Text(
              widget.text,
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: widget.isSecondary ? Colors.black : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

