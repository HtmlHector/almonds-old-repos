import 'package:almonds/features/authentication/presentation/screens/registration_screen.dart';
import 'package:almonds/features/community/presentation/screens/community_screen.dart';
import 'package:flutter/material.dart';

import '../../features/history/presentation/screens/history_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/scanner/presentation/screens/scanner_screen.dart';

PageRouteBuilder appNavigation(RouteSettings settings) {
  WidgetBuilder builder;

  switch (settings.name) {
    case '/':
      builder = (BuildContext context) => HomeScreen();
      break;
    case '/register':
      builder = (BuildContext context) => RegistrationScreen(onContinue: () {});
      break;
    case '/scan':
      builder = (BuildContext context) => ScannerScreen();
      break;
    case '/community':
      builder = (BuildContext context) => CommunityScreen();
      break;
    case '/history':
      builder = (BuildContext context) => HistoryScreen();
      break;
    default:
      throw Exception('Invalid route: ${settings.name}');
  }

  // Return a PageRouteBuilder for dynamic transition
  // Zero-duration transition
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
    settings: settings,
  );
}
