import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/progressive_blur_header.dart';
import '../widgets/almonds_button.dart';
import 'dart:ui' as ui;

class AlmondsSignCommitmentScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsSignCommitmentScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<AlmondsSignCommitmentScreen> createState() => _AlmondsSignCommitmentScreenState();
}

class _AlmondsSignCommitmentScreenState extends State<AlmondsSignCommitmentScreen> {
  final ScrollController _scrollController = ScrollController();
  double _scrollViewOffset = 0.0;
  final List<Offset> _points = <Offset>[];
  bool _hasSignature = false;

  @override
  void initState() {
    super.initState();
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
      setState(() {
        _scrollViewOffset = -_scrollController.offset;
      });
    }
  }

  void _clearSignature() {
    setState(() {
      _points.clear();
      _hasSignature = false;
    });
  }

  void _onPanUpdate(DragUpdateDetails details, Size signatureBoxSize, Offset signatureBoxPosition) {
    setState(() {
      // Convert global position to local position relative to signature box
      final localPosition = details.localPosition;
      if (localPosition.dx >= 0 && localPosition.dx <= signatureBoxSize.width &&
          localPosition.dy >= 0 && localPosition.dy <= signatureBoxSize.height) {
        _points.add(localPosition);
        _hasSignature = true;
      }
    });
  }

  void _onPanEnd(DragEndDetails details) {
    setState(() {
      _points.add(Offset.zero); // Add sentinel point to indicate end of stroke
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(height: 0),
                
                // Subtitle
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "Finally, promise yourself to use Almonds and check your foods to avoid harmful ingredients.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                ),
                
                // Expand to push signature to middle
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Signature box
                          LayoutBuilder(
                            builder: (context, constraints) {
                              return Container(
                                width: double.infinity,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: Colors.grey[50],
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.grey[300]!,
                                    width: 1,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: GestureDetector(
                                    onPanUpdate: (details) => _onPanUpdate(
                                      details,
                                      Size(constraints.maxWidth, 200),
                                      Offset.zero,
                                    ),
                                    onPanEnd: _onPanEnd,
                                    child: CustomPaint(
                                      painter: SignaturePainter(_points),
                                      size: Size(constraints.maxWidth, 200),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          
                          SizedBox(height: 8),
                          
                          // Clear button at bottom left
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton(
                              onPressed: _clearSignature,
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                              ),
                              child: Text(
                                "Clear",
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ),
                          
                          SizedBox(height: 16),
                          
                          // Instruction text
                          Text(
                            "Draw on the open space above",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          
          // Header
          ProgressiveBlurHeader(
            title: "Sign your commitment",
            onBackPressed: widget.onBack,
            scrollViewOffset: _scrollViewOffset,
          ),
          
          // Finish button anchored at bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _hasSignature ? widget.onContinue : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _hasSignature ? Colors.black : Colors.grey[300],
                      foregroundColor: _hasSignature ? Colors.white : Colors.grey[500],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      "Finish",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
        ),
      ),
    );
  }
}

class SignaturePainter extends CustomPainter {
  final List<Offset> points;

  SignaturePainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    final paint = Paint()
      ..color = Colors.black87
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.0;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != Offset.zero && points[i + 1] != Offset.zero) {
        canvas.drawLine(points[i], points[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(SignaturePainter oldDelegate) {
    return oldDelegate.points != points;
  }
}

