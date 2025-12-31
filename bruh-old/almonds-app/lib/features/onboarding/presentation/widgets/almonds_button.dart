import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Almonds-style primary button (black background, white text, fully rounded)
class AlmondsButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isSecondary;
  final Widget? icon;
  final Color? backgroundColor;

  const AlmondsButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isSecondary = false,
    this.icon,
    this.backgroundColor,
  });

  @override
  State<AlmondsButton> createState() => _AlmondsButtonState();
}

class _AlmondsButtonState extends State<AlmondsButton> {
  bool _isPressed = false;
  
  bool get _isDisabled => widget.onPressed == null;

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null;
    
    return IgnorePointer(
      ignoring: isDisabled,
      child: GestureDetector(
        onTapDown: isDisabled ? null : (_) => setState(() => _isPressed = true),
        onTapUp: isDisabled ? null : (_) {
          setState(() => _isPressed = false);
          widget.onPressed?.call();
        },
        onTapCancel: isDisabled ? null : () => setState(() => _isPressed = false),
        child: Opacity(
          opacity: isDisabled ? 0.5 : 1.0,
          child: Container(
            width: double.infinity,
            height: 56,
            margin: EdgeInsets.symmetric(horizontal: widget.backgroundColor != null ? 0 : 24),
            decoration: BoxDecoration(
              color: isDisabled
                  ? Colors.grey[300] // Light grey when disabled
                  : widget.backgroundColor ?? (widget.isSecondary
                      ? Colors.white
                      : (_isPressed ? Color(0xFF222222) : Colors.black)),
              borderRadius: BorderRadius.circular(9999), // Fully rounded
              border: widget.isSecondary && !isDisabled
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
                    color: isDisabled
                        ? Colors.grey[500] // Lighter grey text when disabled
                        : widget.isSecondary
                            ? Colors.black
                            : Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

