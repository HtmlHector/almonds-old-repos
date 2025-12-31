import 'package:almonds/features/home/presentation/screens/home_screen.dart';
import 'package:almonds/features/product/domain/viewmodel/nutrient_viewmodel.dart';
import 'package:almonds/features/product/domain/viewmodel/nutrients_viewmodel.dart';
import 'package:almonds/features/product/domain/viewmodel/product_viewmodel.dart';
import 'package:almonds/features/scanner/domain/viewmodel/scanner_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:superwallkit_flutter/superwallkit_flutter.dart';
import 'constants/api/keys.dart';
import 'constants/api/urls.dart';
import 'core/theme/light_theme.dart';
import 'features/home/domain/viewmodel/home_viewmodel.dart';
import 'features/scanner/presentation/screens/scanner_screen.dart';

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
        ChangeNotifierProvider(create: (_) => NutrientsViewModel()),
        ChangeNotifierProvider(create: (_) => NutrientViewModel()),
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
      debugShowCheckedModeBanner: true,
      theme: lightTheme,
      home: ScannerScreen(),
    );
  }
}
