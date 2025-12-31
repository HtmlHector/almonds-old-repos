import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:superwallkit_flutter/superwallkit_flutter.dart';

class AlmondsSuperWallScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AlmondsSuperWallScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  // Static method to check subscription status
  static Future<bool> hasActiveSubscription() async {
    try {
      final subscriptionStatus = await Superwall.shared.getSubscriptionStatus();
      return subscriptionStatus == SubscriptionStatus.active;
    } catch (e) {
      print('[SUPERWALL] Error checking subscription: $e');
      return false;
    }
  }

  @override
  State<AlmondsSuperWallScreen> createState() => _AlmondsSuperWallScreenState();
}

class _AlmondsSuperWallScreenState extends State<AlmondsSuperWallScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _showPaywall();
  }

  Future<void> _showPaywall() async {
    try {
      print('[SUPERWALL] Presenting paywall');

      // Create a handler for paywall presentation callbacks
      final handler = PaywallPresentationHandler();

      handler.onPresent((paywallInfo) {
        print('[SUPERWALL] Paywall was presented');
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      });

      handler.onDismiss((paywallInfo) async {
        print('[SUPERWALL] Paywall was dismissed');

        // Check if user now has an active subscription (successful purchase)
        final hasSubscription =
            await AlmondsSuperWallScreen.hasActiveSubscription();
        print(
          '[SUPERWALL] Subscription status after dismiss: $hasSubscription',
        );

        if (mounted) {
          if (hasSubscription) {
            // User purchased successfully, continue to home
            print('[SUPERWALL] ✅ Purchase successful, navigating to home');
            widget.onContinue();
          } else {
            // User dismissed without purchasing, go back
            print('[SUPERWALL] ❌ No purchase, going back');
            widget.onBack();
          }
        }
      });

      handler.onError((message) {
        print('[SUPERWALL] Error: $message');
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error loading paywall: $message'),
              backgroundColor: Colors.red,
            ),
          );
        }
      });

      handler.onSkip((reason) {
        print('[SUPERWALL] Paywall skipped: $reason');
        // Loop back to previous screen (hard paywall behavior)
        if (mounted) {
          widget.onBack();
        }
      });

      // Show the Superwall paywall by registering the event
      await Superwall.shared.registerEvent(
        'onboarding_main_paywall',
        handler: handler,
      );

      print('[SUPERWALL] Paywall event registered');
    } catch (e) {
      print('[SUPERWALL] Error showing paywall: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });

        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading paywall: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // COMMENTED OUT: Discount paywall functionality (hard paywall loops back instead)
  // Future<void> _showDiscountPaywall() async {
  //   try {
  //     print('[SUPERWALL] Presenting discount paywall');
  //
  //     final discountHandler = PaywallPresentationHandler();
  //
  //     discountHandler.onPresent((paywallInfo) {
  //       print('[SUPERWALL] Discount paywall was presented');
  //       if (mounted) {
  //         setState(() {
  //           _isLoading = false;
  //         });
  //       }
  //     });
  //
  //     discountHandler.onDismiss((paywallInfo) {
  //       print('[SUPERWALL] Discount paywall was dismissed');
  //       // User dismissed discount paywall too, now continue to main app
  //       if (mounted) {
  //         widget.onContinue();
  //       }
  //     });
  //
  //     discountHandler.onError((message) {
  //       print('[SUPERWALL] Discount paywall error: $message');
  //       // On error, just continue to main app
  //       if (mounted) {
  //         widget.onContinue();
  //       }
  //     });
  //
  //     discountHandler.onSkip((reason) {
  //       print('[SUPERWALL] Discount paywall skipped: $reason');
  //       if (mounted) {
  //         widget.onContinue();
  //       }
  //     });
  //
  //     // Show the discount paywall
  //     await Superwall.shared.registerEvent(
  //       'onboarding_paywall_discount',
  //       handler: discountHandler,
  //     );
  //
  //     print('[SUPERWALL] Discount paywall event registered');
  //   } catch (e) {
  //     print('[SUPERWALL] Error showing discount paywall: $e');
  //     // On error, continue to main app
  //     if (mounted) {
  //       widget.onContinue();
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Back button
            Positioned(
              top: 16,
              left: 16,
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black),
                onPressed: widget.onBack,
              ),
            ),

            // Loading indicator while Superwall initializes
            if (_isLoading)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF8B4513),
                      ),
                    ),
                    SizedBox(height: 24),
                    Text(
                      "Loading your premium options...",
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Color(0xFF808080),
                      ),
                    ),
                  ],
                ),
              ),

            // Skip button at bottom
            if (!_isLoading)
              Positioned(
                bottom: 32,
                left: 24,
                right: 24,
                child: TextButton(
                  onPressed: widget.onContinue,
                  child: Text(
                    "Continue without premium",
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: Color(0xFF808080),
                      fontWeight: FontWeight.w500,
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
