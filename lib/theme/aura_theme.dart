import 'package:flutter/material.dart';

class AuraColors {
  static const background = Color(0xFF09090B);
  static const surface = Color(0xFF18181B);

  static const primary = Color(0xFF7B2FF7);
  static const secondary = Color(0xFFA855F7);

  static const text = Colors.white;
  static const textSecondary = Colors.white70;
}

class AuraGradients {
  static const LinearGradient background = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF09090B),
      Color(0xFF111827),
      Color(0xFF09090B),
    ],
  );
}