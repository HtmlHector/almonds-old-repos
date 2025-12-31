import 'package:almonds/core/config/app_config.dart';
import 'package:almonds/core/theme/light_theme.dart';
import 'package:almonds/features/authentication/domain/providers/auth_provider.dart';
import 'package:almonds/features/home/domain/providers/home_provider.dart';
import 'package:almonds/features/onboarding/domain/providers/onboarding_provider.dart';
import 'package:almonds/features/product/domain/providers/product_provider.dart';
import 'package:almonds/features/scanner/domain/providers/scanner_provider.dart';
import 'package:almonds/services/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'constants/api/keys.dart';
import 'constants/api/urls.dart';

Future<void> main() async {
  // Binds Flutter before rendering
  WidgetsFlutterBinding.ensureInitialized();

  // Initializes Supabase
  await Supabase.initialize(
    url: APIUrls.Supabase,
    anonKey: APIKeys.Supabase,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => ScannerProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => OnboardingProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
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
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: lightTheme,
      debugShowCheckedModeBanner: AppConfig.isDevelopmentEnabled ? true : false,
      initialRoute: "/",
      onGenerateRoute: generateRoutes,
    );
  }
}
