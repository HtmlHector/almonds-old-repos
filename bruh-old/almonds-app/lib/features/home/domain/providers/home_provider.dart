import 'package:almonds/core/routes/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../onboarding/presentation/screens/almonds_onboarding_flow_new.dart';
import '../../../onboarding/presentation/screens/almonds_super_wall_screen.dart';
import '../../presentation/screens/home_screen.dart';

class AppProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool _hasActiveSubscription = false;
  bool _hasSeenOnboarding = false;
  bool _showPaywallOnly = false;

  Future<void> checkUserState() async {
    print('🔍 [VIEWMODEL] checkUserState() started');

    // Check SharedPreferences for onboarding status
    final prefs = await SharedPreferences.getInstance();

    // Gets locally stored variable to see if a user has been through onboarding
    final hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;

    // Check Superwall subscription status
    bool hasSubscription = false;

    try {
      // Checks if a user has an active superwall subscription through API
      hasSubscription = await AlmondsSuperWallScreen.hasActiveSubscription();
      print('📋 [VIEWMODEL] hasActiveSubscription: $hasSubscription');
    } catch (e) {
      print('⚠️ [VIEWMODEL] Error checking subscription: $e');
    }

    // Notifies if a user has seen
    _hasSeenOnboarding = hasSeenOnboarding;
    _hasActiveSubscription = hasSubscription;
    _isLoading = false;

    print(
      '✅ [VIEWMODEL] State set: hasSeenOnboarding=$_hasSeenOnboarding, hasSubscription=$_hasActiveSubscription',
    );

    notifyListeners();
  }

  Future<void> completePaywallOnly() async {
    print('═══════════════════════════════════════════');
    print('🎉 [VIEWMODEL] completePaywallOnly() called!');
    print('➡️ [VIEWMODEL] User dismissed paywall (returning user)');
    print('═══════════════════════════════════════════');

    _showPaywallOnly = false;
    _hasActiveSubscription = true; // They're through, let them in

    print('✅ [VIEWMODEL] Updated state, will now show HomeScreen');

    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    print('═══════════════════════════════════════════');
    print('🎉 [VIEWMODEL] completeOnboarding() called!');
    print('➡️ [VIEWMODEL] User completed onboarding flow');
    print('═══════════════════════════════════════════');

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_seen_onboarding', true);
    print('💾 [VIEWMODEL] Saved has_seen_onboarding = true');

    _hasSeenOnboarding = true;
    _hasActiveSubscription = true; // User went through paywall, assume success

    print('✅ [VIEWMODEL] Updated state, will now show HomeScreen');

    notifyListeners();
  }

  void setShowPaywallOnly(bool value) {
    _showPaywallOnly = value;
    notifyListeners();
  }

  Widget buildHome(BuildContext context) {
    // Show loading while checking state
    if (_isLoading) {
      print('⏳ [MAIN] Still loading, showing splash');
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    // 1. User has active subscription - go straight to home
    if (_hasActiveSubscription) {
      print('💎 [MAIN] User has active subscription, showing HomeScreen');
      return HomeScreen();
    }

    // 2. User showing paywall only (returning user without subscription)
    if (_showPaywallOnly) {
      print('💰 [MAIN] Showing paywall only for returning user');
      return AlmondsSuperWallScreen(
        onContinue: () => completePaywallOnly(),
        onBack: () {},
      );
    }

    // 3. User has seen onboarding but no subscription - show paywall
    if (_hasSeenOnboarding && _hasActiveSubscription) {
      print('💰 [MAIN] Returning user without subscription, showing paywall');
      // Set flag and show paywall
      Future.microtask(() {
        if (_showPaywallOnly) {
          setShowPaywallOnly(true);
        }
      });
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // 4. First time user - show full onboarding flow
    print('📱 [MAIN] First time user, showing full onboarding');
    return AlmondsOnboardingFlowNew(
      onComplete: () => completeOnboarding(),
    );
  }
}
