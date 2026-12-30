import 'package:flutter/material.dart';

extension ColorExtension on Color {
  
  /// Scurisce il colore di una certa percentuale (default 10%)
  Color darken([int percent = 10]) {
    assert(1 <= percent && percent <= 100);
    final f = 1 - percent / 100;

    // Usiamo i nuovi getter .a, .r, .g, .b (che sono double tra 0.0 e 1.0)
    // e li riconvertiamo in interi (0-255) per Color.fromARGB
    return Color.fromARGB(
      (a * 255).round(),
      (r * 255 * f).round(),
      (g * 255 * f).round(),
      (b * 255 * f).round(),
    );
  }

  /// Schiarisce il colore di una certa percentuale (default 10%)
  Color lighten([int percent = 10]) {
    assert(1 <= percent && percent <= 100);
    final p = percent / 100;

    return Color.fromARGB(
      (a * 255).round(),
      ((r * 255) + ((255 - (r * 255)) * p)).round(),
      ((g * 255) + ((255 - (g * 255)) * p)).round(),
      ((b * 255) + ((255 - (b * 255)) * p)).round(),
    );
  }
}