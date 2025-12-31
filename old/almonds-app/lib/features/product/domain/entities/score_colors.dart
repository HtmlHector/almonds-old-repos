import 'package:flutter/material.dart';

class ScoreColors {
  final Map<String, Color> excellent = {
    "background": Color(0xFFDFF6DD), // soft green
    "border": Color(0xFF7CE27C), // bright green
    "text": Color(0xFF0B6623), // deep green
  };

  final Map<String, Color> good = {
    "background": Color(0xFFFFF7CC), // light yellow
    "border": Color(0xFFFFE066), // golden yellow
    "text": Color(0xFFB35B00), // dark orange
  };

  final Map<String, Color> fair = {
    "background": Color(0xFFFFE5CC), // soft orange
    "border": Color(0xFFFFB580), // medium orange
    "text": Color(0xFFCC5500), // strong orange
  };

  final Map<String, Color> poor = {
    "background": Color(0xFFFFD6D6), // light red
    "border": Color(0xFFFF6666), // bright red
    "text": Color(0xFF990000), // deep red
  };

  final Map<String, Color> veryPoor = {
    "background": const Color(0xFFFFEBEE), // light gray
    "border": Color(0xFF8C8C8C), // medium gray
    "text": const Color(0xFFD32F2F), // dark gray
  };
}
