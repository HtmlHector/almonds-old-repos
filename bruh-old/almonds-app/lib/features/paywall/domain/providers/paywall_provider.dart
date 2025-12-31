import 'package:almonds/features/paywall/data/repositories/paywall_repository.dart';
import 'package:flutter/cupertino.dart';

class PaywallProvider extends ChangeNotifier {
  bool _isLoading = true;
  PaywallRepository repository = PaywallRepository();

  // Checks if a user has an active subscription
  Future<void> hasActiveSubscription() async {
    bool hasActiveSubscription = await repository
        .hasActiveSubscriptionHandler();
  }

  Future<void> showPaywall() async {
    await repository.showPaywallHandler();
  }
}
