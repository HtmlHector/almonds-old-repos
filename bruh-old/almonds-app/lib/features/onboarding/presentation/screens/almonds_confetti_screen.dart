import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/almonds_button.dart';
import '../widgets/almonds_header.dart';
import '../../domain/models/onboarding_state.dart';
import 'dart:math' as math;

class AlmondsConfettiScreen extends StatefulWidget {
  final OnboardingState state;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsConfettiScreen({
    super.key,
    required this.state,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<AlmondsConfettiScreen> createState() => _AlmondsConfettiScreenState();
}

class _AlmondsConfettiScreenState extends State<AlmondsConfettiScreen>
    with TickerProviderStateMixin {
  late AnimationController _confettiController;
  late AnimationController _textController;
  late Animation<double> _textAnimation;
  List<ConfettiParticle> particles = [];

  @override
  void initState() {
    super.initState();
    
    _confettiController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    );
    
    _textController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    
    _textAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.elasticOut),
    );
    
    _generateParticles();
    _confettiController.forward();
    _textController.forward();
  }

  void _generateParticles() {
    final random = math.Random();
    for (int i = 0; i < 50; i++) {
      particles.add(ConfettiParticle(
        x: random.nextDouble(),
        y: -0.1,
        color: [Colors.brown, Colors.green, Colors.yellow, Colors.red, Colors.purple][random.nextInt(5)],
        size: random.nextDouble() * 8 + 4,
        velocity: random.nextDouble() * 2 + 1,
        rotation: random.nextDouble() * 2 * math.pi,
      ));
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Confetti animation
            AnimatedBuilder(
              animation: _confettiController,
              builder: (context, child) {
                return CustomPaint(
                  painter: ConfettiPainter(particles, _confettiController.value),
                  size: Size.infinite,
                );
              },
            ),
            
            Column(
              children: [
                AlmondsHeader(showBackButton: true, onBackPressed: widget.onBack),
                
                SizedBox(height: 60),
                
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AnimatedBuilder(
                          animation: _textAnimation,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: _textAnimation.value,
                              child: Column(
                                children: [
                                  Text(
                                    "🎉",
                                    style: TextStyle(fontSize: 80),
                                  ),
                                  
                                  SizedBox(height: 24),
                                  
                                  Text(
                                    "Congratulations!",
                                    style: GoogleFonts.inter(
                                      fontSize: 36,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF8B4513),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  
                                  SizedBox(height: 16),
                                  
                                  Text(
                                    "You're now equipped with the most powerful food analysis tool available",
                                    style: GoogleFonts.inter(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        
                        SizedBox(height: 40),
                        
                        Container(
                          padding: EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF8B4513).withValues(alpha: 0.1),
                                Color(0xFF9C88FF).withValues(alpha: 0.1),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Color(0xFF8B4513).withValues(alpha: 0.3)),
                          ),
                          child: Column(
                            children: [
                              Text(
                                "What you've unlocked:",
                                style: GoogleFonts.inter(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              
                              SizedBox(height: 20),
                              
                              _buildFeatureItem("📱", "Instant product scanning"),
                              _buildFeatureItem("🧪", "Lab-grade ingredient analysis"),
                              _buildFeatureItem("⚠️", "Real-time toxin alerts"),
                              _buildFeatureItem("🔄", "Smart product alternatives"),
                              _buildFeatureItem("📊", "Personalized health insights"),
                            ],
                          ),
                        ),
                        
                        SizedBox(height: 60),
                      ],
                    ),
                  ),
                ),
                
                Padding(
                  padding: EdgeInsets.only(bottom: 32),
                  child: AlmondsButton(
                    text: "Let's Continue!",
                    onPressed: widget.onContinue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String emoji, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(emoji, style: TextStyle(fontSize: 20)),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.inter(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ConfettiParticle {
  double x;
  double y;
  Color color;
  double size;
  double velocity;
  double rotation;

  ConfettiParticle({
    required this.x,
    required this.y,
    required this.color,
    required this.size,
    required this.velocity,
    required this.rotation,
  });
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;
  final double animationValue;

  ConfettiPainter(this.particles, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      final paint = Paint()
        ..color = particle.color
        ..style = PaintingStyle.fill;

      final x = particle.x * size.width;
      final y = particle.y * size.height + (animationValue * size.height * particle.velocity);

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(particle.rotation * animationValue);
      canvas.drawRect(
        Rect.fromCenter(center: Offset.zero, width: particle.size, height: particle.size),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
