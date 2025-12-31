import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

class AlmondsNotificationsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsNotificationsScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<AlmondsNotificationsScreen> createState() => _AlmondsNotificationsScreenState();
}

class _AlmondsNotificationsScreenState extends State<AlmondsNotificationsScreen>
    with SingleTickerProviderStateMixin {
  AnimationController? _chevronController;
  Animation<double>? _chevronAnimation;
  Timer? _permissionTimer;
  bool _permissionRequested = false;

  @override
  void initState() {
    super.initState();
    _chevronController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
    
    _chevronAnimation = Tween<double>(
      begin: 0.0,
      end: 8.0,
    ).animate(CurvedAnimation(
      parent: _chevronController!,
      curve: Curves.easeInOut,
    ));
    
    // Request notification permission after 3 seconds
    _permissionTimer = Timer(Duration(seconds: 3), () {
      _requestNotificationPermission();
    });
  }

  @override
  void dispose() {
    _chevronController?.dispose();
    _permissionTimer?.cancel();
    super.dispose();
  }

  Future<void> _requestNotificationPermission() async {
    if (_permissionRequested) {
      print('Permission already requested, skipping');
      return;
    }
    _permissionRequested = true;
    
    try {
      print('Checking notification permission status...');
      final status = await Permission.notification.status;
      print('Current notification permission status: $status');
      
      if (status.isGranted) {
        print('Notification permission already granted');
        return;
      }
      
      // Try requesting permission - this should show the iOS dialog
      print('Requesting notification permission...');
      final result = await Permission.notification.request();
      print('Notification permission request result: $result');
      
      if (result.isGranted) {
        print('✅ Notification permission granted!');
      } else if (result.isDenied) {
        print('⚠️ Notification permission denied by user');
      } else if (result.isPermanentlyDenied) {
        print('❌ Notification permission permanently denied');
        print('   The permission dialog may not have shown.');
        print('   To fix: Delete and reinstall the app, or go to Settings > [App Name] > Notifications');
        
        // Optionally open Settings (but we won't do this automatically)
        // await openAppSettings();
      }
    } catch (e, stackTrace) {
      // Plugin might not be properly linked - need full rebuild
      print('❌ Notification permission request failed: $e');
      print('Stack trace: $stackTrace');
      print('   Make sure you did a full rebuild (flutter clean, flutter pub get, rebuild)');
      // Continue anyway, permission can be requested later
    }
  }

  void _handleContinue() {
    // Continue to next screen
    // (permission was already requested after 3 seconds)
    widget.onContinue();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Back button
            Positioned(
              top: 0,
              left: 0,
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: widget.onBack,
                  ),
                ),
              ),
            ),
            
            // Title - Anchored to top middle
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(32, 60, 32, 16),
                  child: Text(
                    'Get gentle reminders to create habits that stick',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 24.0,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ),
            
            // Notification asset image - Centered vertically
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Image.asset(
                  'assets/notif.png',
                  fit: BoxFit.contain,
                  height: screenHeight * 0.35,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback if asset doesn't exist
                    return Container(
                      height: 300,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          'Notification Preview',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            
            // Instruction text - In the middle between title and image
            Positioned(
              top: screenHeight * 0.22,
              left: 0,
              right: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 48),
                child: Column(
                  children: [
                    Text(
                      'Tap Allow when prompted',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Turn off notifications anytime in Settings',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Animated chevrons at fixed coordinates
            if (_chevronAnimation != null) ...[
              Positioned(
                left: 280,
                top: 530,
                child: AnimatedBuilder(
                  animation: _chevronAnimation!,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _chevronAnimation!.value),
                      child: Icon(
                        Icons.keyboard_arrow_up,
                        size: 60,
                        color: Colors.red,
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                left: 280,
                top: 540,
                child: AnimatedBuilder(
                  animation: _chevronAnimation!,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _chevronAnimation!.value),
                      child: Icon(
                        Icons.keyboard_arrow_up,
                        size: 60,
                        color: Colors.red,
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                left: 280,
                top: 550,
                child: AnimatedBuilder(
                  animation: _chevronAnimation!,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _chevronAnimation!.value),
                      child: Icon(
                        Icons.keyboard_arrow_up,
                        size: 60,
                        color: Colors.red,
                      ),
                    );
                  },
                ),
              ),
            ],
            
            // CTA Button - Anchored to middle bottom
            Positioned(
              bottom: 32,
              left: 0,
              right: 0,
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 400),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _handleContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 0,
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}







