import 'package:almonds/features/home/home_exports.dart';
import 'package:almonds/features/authentication/authentication_exports.dart';
import 'package:almonds/features/scanner/scanner_exports.dart';
import 'package:flutter/material.dart';

PageRouteBuilder generateRoutes(RouteSettings settings) {
  WidgetBuilder builder;

  switch (settings.name) {
    case '/':
      builder = (BuildContext context) => HomeScreen();
      break;
    case '/scan':
      builder = (BuildContext context) => ScannerScreen();
      break;
    case '/register':
      builder = (BuildContext context) => RegistrationScreen();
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
