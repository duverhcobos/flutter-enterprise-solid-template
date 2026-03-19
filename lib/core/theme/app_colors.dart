import 'package:flutter/material.dart';

/// Paleta de Colores Centralizada
///
/// SOLID (SRP): Ningún TextBox o Pantalla debe tener un color quemado ("hardcoded").
/// Las pantallas son "ciegas" a los colores reales. Solo conocen nombres abstractos.
/// Esto permite que si el gerente de diseño cambia el rojo por naranja,
/// modificamos solo una línea de código y toda la aplicación se rediseña.
class AppColors {
  // --- TEMA CLARO (LIGHT THEME) ---
  static const Color primaryLight = Color(0xFF6200EE);
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color surfaceLight = Colors.white;
  static const Color textLight = Color(0xFF1F1F1F);
  static const Color errorLight = Color(0xFFB00020);

  // --- TEMA OSCURO (DARK THEME) ---
  static const Color primaryDark = Color(0xFFBB86FC);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color textDark = Color(0xFFE0E0E0);
  static const Color errorDark = Color(0xFFCF6679);

  // --- COLORES NEUTROS Y COMPARTIDOS ---
  static const Color grey = Colors.grey;
  static const Color transparent = Colors.transparent;
}
