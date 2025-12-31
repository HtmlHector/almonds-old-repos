import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Selectable card component matching the image style (pill-shaped, numbered badges)
class SelectableCard extends StatefulWidget {
  final Widget? icon;
  final IconData? iconData;
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onToggle;
  final bool multiSelect;
  final int? index; // For numbered badges (1, 2, 3, 4...)
  final bool
  useRedColor; // If true, use red colors (for symptoms screen), otherwise brown/green

  const SelectableCard({
    super.key,
    this.icon,
    this.iconData,
    required this.title,
    this.subtitle,
    required this.selected,
    required this.onToggle,
    this.multiSelect = false,
    this.index,
    this.useRedColor = false, // Default to brown/green for most screens
  });

  @override
  State<SelectableCard> createState() => _SelectableCardState();
}

class _SelectableCardState extends State<SelectableCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onToggle();
  }

  void _handleTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    // Use iconData if provided, otherwise use icon widget
    final iconWidget = widget.iconData != null
        ? Icon(
            widget.iconData,
            size: 20,
            color: widget.selected ? Color(0xFF8B4513) : Color(0xFF6B7280),
          )
        : widget.icon;

    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        child: Container(
          constraints: BoxConstraints(minHeight: 64),
          // Dynamic height with minimum
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: widget.selected
                ? (widget.useRedColor
                      ? Color(0xFFFFEBEE) // Light red background for symptoms
                      : Color(
                          0xFFF5E6D3,
                        )) // Light brown background for other screens
                : Color(0xFFF5F5F5), // Light gray background when not selected
            borderRadius: BorderRadius.circular(9999), // Fully rounded pill
            border: Border.all(
              color: widget.selected
                  ? (widget.useRedColor
                        ? Color(0xFFEF4444) // Red stroke for symptoms
                        : Color(0xFF8B4513)) // Brown stroke for other screens
                  : Colors.grey[300]!,
              width: widget.selected ? 2 : 1,
            ),
            boxShadow: widget.selected
                ? [
                    BoxShadow(
                      color:
                          (widget.useRedColor
                                  ? Color(0xFFEF4444) // Red shadow for symptoms
                                  : Color(0xFF8B4513))
                              .withValues(alpha: 0.3),
                      // Brown shadow for other screens
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ]
                : null, // No shadow for unselected cards
          ),
          child: Row(
            children: [
              // Numbered badge on the left (like in image) - turns into checkmark when selected
              if (widget.index != null)
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.selected
                        ? (widget.useRedColor
                              ? Color(0xFFEF4444) // Red for symptoms
                              : Color(0xFF22C55E)) // Green for other screens
                        : Color(0xFF8B4513).withValues(alpha: 0.2),
                    border: widget.selected
                        ? Border.all(
                            color: widget.useRedColor
                                ? Color(0xFFEF4444) // Red stroke for symptoms
                                : Color(
                                    0xFF22C55E,
                                  ), // Green stroke for other screens
                            width: 2,
                          )
                        : null,
                  ),
                  child: Center(
                    child: widget.selected
                        ? Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 18,
                          )
                        : Text(
                            "${widget.index}",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF8B4513),
                            ),
                          ),
                  ),
                ),
              if (widget.index != null) SizedBox(width: 16),

              // Icon in circle (if provided)
              if (iconWidget != null && widget.index == null) ...[
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.selected
                        ? Color(0xFF8B4513).withValues(alpha: 0.3)
                        : Colors.white.withValues(alpha: 0.1),
                  ),
                  child: Center(child: iconWidget),
                ),
                SizedBox(width: 16),
              ],

              Expanded(
                child: Text(
                  widget.title,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),

              // Checkmark for multi-select (only show if no index badge)
              if (widget.multiSelect && widget.selected && widget.index == null)
                Icon(
                  Icons.check_circle,
                  color: Colors.white,
                  size: 24,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
