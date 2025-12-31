import 'dart:ffi';

import 'package:flutter/material.dart';

import '../../features/home/presentation/screens/home_screen.dart';

class AppRoutes {
  static const home = '/';
  static const scan = '/scan';
}

Map<String, WidgetBuilder> routes = {
  '/': (context) => HomeScreen(),
};
