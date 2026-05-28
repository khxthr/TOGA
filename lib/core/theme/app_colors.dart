import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Palette — Deep Space Aviation
  static const Color background = Color(0xFF080C18);
  static const Color surface = Color(0xFF0D1226);
  static const Color surfaceVariant = Color(0xFF131929);
  static const Color surfaceElevated = Color(0xFF192035);
  static const Color cardBg = Color(0xFF0F1829);

  // Brand Colors
  static const Color primary = Color(0xFF1E8EFF);       // Avionics Blue
  static const Color primaryDark = Color(0xFF1565C0);
  static const Color primaryLight = Color(0xFF4DABFF);
  static const Color accent = Color(0xFFF5A623);         // Amber/Gold – cockpit instruments
  static const Color accentDark = Color(0xFFE08C00);
  static const Color accentLight = Color(0xFFFFBD54);

  // Secondary
  static const Color success = Color(0xFF00D4AA);        // Runway green
  static const Color successDark = Color(0xFF00A885);
  static const Color warning = Color(0xFFFFB300);
  static const Color error = Color(0xFFFF4757);
  static const Color errorDark = Color(0xFFCC3344);
  static const Color info = Color(0xFF7B7FF0);

  // Text
  static const Color textPrimary = Color(0xFFEEF2FF);
  static const Color textSecondary = Color(0xFF8B9DC3);
  static const Color textMuted = Color(0xFF4A5578);
  static const Color textHint = Color(0xFF2E3A55);

  // Borders & Dividers
  static const Color border = Color(0xFF1E2847);
  static const Color borderActive = Color(0xFF2D4070);
  static const Color divider = Color(0xFF141E35);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1E8EFF), Color(0xFF0055CC)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFF5A623), Color(0xFFE05800)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF0D1226), Color(0xFF080C18)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF131929), Color(0xFF0D1627)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF00D4AA), Color(0xFF00897B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Feature-specific
  static const Color logbookAccent = Color(0xFF00D4AA);
  static const Color studyAccent = Color(0xFF7B7FF0);
  static const Color preflightAccent = Color(0xFF1E8EFF);
  static const Color profileAccent = Color(0xFFF5A623);
}
