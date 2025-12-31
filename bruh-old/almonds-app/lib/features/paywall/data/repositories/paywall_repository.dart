import 'dart:ui';

import 'package:superwallkit_flutter/superwallkit_flutter.dart';

class PaywallRepository {
  // Static method to check subscription status
  Future<bool> hasActiveSubscriptionHandler() async {
    try {
      final subscriptionStatus = await Superwall.shared.getSubscriptionStatus();
      return subscriptionStatus == SubscriptionStatus.active;
    } catch (e) {
      print('[SUPERWALL] Error checking subscription: $e');
      return false;
    }
  }

  Future<void> showPaywallHandler() async {
    print("Hello world!");
    // Create a handler (even if you don't set callbacks)
    final handler = PaywallPresentationHandler();

    // Show the Superwall paywall by registering the event
    await Superwall.shared.registerEvent(
      'onboarding_main_paywall',
      handler: handler,
    );
  }
}
