import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

class AlmondsNotificationsScreen extends StatefulWidget {
  const AlmondsNotificationsScreen({super.key});

  @override
  State<AlmondsNotificationsScreen> createState() =>
      _AlmondsNotificationsScreenState();
}

class _AlmondsNotificationsScreenState extends State<AlmondsNotificationsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _chevronController;
  late final Animation<double> _chevronAnimation;

  bool _permissionRequested = false;

  @override
  void initState() {
    super.initState();

    _chevronController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);

    _chevronAnimation =
        Tween<double>(
          begin: 0,
          end: 8,
        ).animate(
          CurvedAnimation(
            parent: _chevronController,
            curve: Curves.easeInOut,
          ),
        );

    /// IMPORTANT: Wait for first frame before requesting permission
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 3));
      if (mounted) _requestNotificationPermission();
    });
  }

  @override
  void dispose() {
    _chevronController.dispose();
    super.dispose();
  }

  Future<void> _requestNotificationPermission() async {
    if (_permissionRequested) return;
    _permissionRequested = true;

    try {
      final status = await Permission.notification.status;

      if (status.isGranted) return;

      final result = await Permission.notification.request();

      if (result.isPermanentlyDenied) {
        debugPrint('Notification permission permanently denied.');
      }
    } catch (e) {
      debugPrint('Permission error: $e');
    }
  }

  void _handleContinue() async {
    print("Hello World");
    final status = await Permission.notification.status;

    if (status.isGranted) {
      debugPrint("Already granted");
      return;
    }

    final result = await Permission.notification.request();

    if (result.isGranted) {
      debugPrint("✅ Permission granted");
    } else if (result.isDenied) {
      debugPrint("❌ Permission denied");
    } else if (result.isPermanentlyDenied) {
      debugPrint("⚠️ Permanently denied — opening settings");
      await openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            /// BACK BUTTON
            Positioned(
              top: 8,
              left: 8,
              child: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            /// MAIN CONTENT
            Column(
              children: [
                const SizedBox(height: 72),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    'Get gentle reminders\nto create habits that stick',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  'Tap Allow when prompted',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'You can turn notifications off anytime in Settings',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),

                const Spacer(),

                /// IMAGE
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Image.asset(
                    'assets/notif.png',
                    height: height * 0.32,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Container(
                      height: 220,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Notification Preview',
                        style: GoogleFonts.inter(color: Colors.grey),
                      ),
                    ),
                  ),
                ),

                const Spacer(),

                /// CHEVRON ANIMATION
                AnimatedBuilder(
                  animation: _chevronAnimation,
                  builder: (_, __) => Transform.translate(
                    offset: Offset(0, _chevronAnimation.value),
                    child: const Icon(
                      Icons.keyboard_arrow_up,
                      size: 48,
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                /// CTA BUTTON
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _handleContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      child: Text(
                        'Keep me motivated',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
