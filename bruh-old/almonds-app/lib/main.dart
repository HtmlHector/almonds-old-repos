import 'package:almonds/constants/config/app_config.dart';
import 'package:almonds/core/routes/app_routes.dart';
import 'package:almonds/features/authentication/domain/providers/auth_provider.dart';
import 'package:almonds/features/community/domain/providers/community_provider.dart';
import 'package:almonds/features/home/domain/providers/home_provider.dart';
import 'package:almonds/features/home/presentation/screens/home_screen.dart';
import 'package:almonds/features/paywall/domain/providers/paywall_provider.dart';
import 'package:almonds/features/paywall/presentations/screens/paywall_screen.dart';
import 'package:almonds/features/product/domain/providers/nutrients_provider.dart';
import 'package:almonds/features/product/domain/providers/product_provider.dart';
import 'package:almonds/features/scanner/domain/providers/scanner_provider.dart';
import 'package:almonds/features/scanner/presentation/screens/scanner_screen.dart';
import 'package:almonds/widgets/navigation/navigation_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:superwallkit_flutter/superwallkit_flutter.dart';

import 'constants/api/keys.dart';
import 'constants/api/urls.dart';
import 'core/ui/theme/light_theme.dart';
import 'features/product/domain/providers/nutrient_provider.dart';

Future<void> main() async {
  // Binds Flutter before rendering
  WidgetsFlutterBinding.ensureInitialized();

  // Initializes Supabase
  await Supabase.initialize(
    url: APIUrls.Supabase,
    anonKey: APIKeys.Supabase,
  );

  // Initialize Superwall with options to prevent stuck loading screen
  final options = SuperwallOptions();

  // CRITICAL FIX: Remove the transaction background spinner that gets stuck
  options.paywalls.transactionBackgroundView = TransactionBackgroundView.none;

  // Disable preloading to test if that's causing issues
  options.paywalls.shouldPreload = false;

  // Ensure paywall auto-dismisses after purchase
  options.paywalls.automaticallyDismiss = true;

  await Superwall.configure(APIKeys.Superwall, options: options);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ScannerProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => NutrientsProvider()),
        ChangeNotifierProvider(create: (_) => NutrientProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CommunityProvider()),
        ChangeNotifierProvider(create: (_) => AppProvider()),
        ChangeNotifierProvider(create: (_) => PaywallProvider()),
        // Add more providers here if needed
      ],
      child: const MyApp(), // MaterialApp moved inside MyApp
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppProvider>().checkUserState();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return MaterialApp(
      debugShowCheckedModeBanner: AppConfig.isDevelopmentEnabled ? true : false,
      theme: lightTheme,
      home: provider.buildHome(context),
    );
  }
}
