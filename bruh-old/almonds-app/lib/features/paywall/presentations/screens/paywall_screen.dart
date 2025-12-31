import 'package:almonds/features/paywall/domain/providers/paywall_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:superwallkit_flutter/superwallkit_flutter.dart';

import '../../../onboarding/presentation/screens/almonds_super_wall_screen.dart';
import '../../data/repositories/paywall_repository.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final provider = context.read<PaywallProvider>();
    provider.showPaywall();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PaywallProvider>();
    return Scaffold(
      body: SafeArea(
        child: Text("data"),
      ),
    );
  }
}
