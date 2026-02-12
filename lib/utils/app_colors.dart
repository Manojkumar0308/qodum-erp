import 'package:flutter/material.dart';

class AppColors {
  // Primary Theme Color
  static const Color primaryColor = Color(0xFF3C5EAB);

  // Secondary Theme Color
  static const Color secondaryColor = Color(0xFF4ED6C1);

  // Background Color
  static const Color backgroundColor = Color(0xFFFFFFFF);
  static const Color blueGrey = Color(0xFFDFEEF6);
  static const Color progressBarColor = Color(0xFF0094DA);
  static const Color iconsBgColor = Color(0xFFDFEEF6);
  static const Color iconsBgContainerColor = Color(0xFFD9D9D9);
  static const Color profilCardColor = Color(0xFFDAE0EF);
  static const Color profilText = Color(0xFF3C5EAB);
  static const Color tabBarBg = Color(0xFFF5F5F8);

  // Text Colors
  static const Color textPrimary = Color(0xFF2D2D2D);
  static const Color textSecondary = Color(0xFF6A6A6A);
  static const Color textSecondaryProgress = Color(0xFF4B4E6D);
  static const Color cardText = Color(0xFF848484);
  static const Color profilegreyText = Color(0xFF8A8A8A);
  static const Color feegreyText = Color(0xFF5A5A5A);
  static const Color cardBorder = Color(0xFFF3F3F3);
  static const Color profileDivider = Color(0xFFECECEC);
  static const Color tabGreyTextColor = Color(0xFF898B8A);

  // Gradient Theme Color
  static const LinearGradient themeGradient = LinearGradient(
    // begin: Alignment.topLeft,
    // end: Alignment.bottomRight,
    colors: [Color(0xFF3C5EAB), Color(0xFF4EA9DD)],
  );

  static const LinearGradient iconGradient = LinearGradient(
    // begin: Alignment.topLeft,
    // end: Alignment.bottomRight,
    colors: [Color(0xFFD9D9D9), Color(0xFFDFEEF6)],
  );
}
