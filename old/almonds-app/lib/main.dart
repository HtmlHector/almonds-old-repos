import 'package:almonds/constants/api/keys.dart';
import 'package:almonds/constants/api/urls.dart';
import 'package:almonds/core/theme/theme.dart';
import 'package:almonds/features/home/presentation/screens/home_screen.dart';
import 'package:almonds/features/product/domain/viewmodel/product_viewmodel.dart';
import 'package:almonds/features/scanner/domain/viewmodel/scanner_viewmodel.dart';
import 'package:almonds/features/scanner/presentation/screens/scanner_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:superwallkit_flutter/superwallkit_flutter.dart';

import 'features/home/domain/viewmodel/home_viewmodel.dart';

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

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => ScannerViewModel()),
        ChangeNotifierProvider(create: (_) => ProductViewModel()),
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
      theme: theme,
      debugShowMaterialGrid: false,
      home: ScannerScreen(),
    );
  }
}
