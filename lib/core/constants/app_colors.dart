import 'package:flutter/material.dart';

class AppColors {

  // Base
  static const Color background = Color(0xFF050505);
  static const Color surface = Color(0xFF111111);
  static const Color card = Color(0xFF1A1A1A);

  // Neon
  static const Color neonGreen = Color(0xFF39FF14);
  static const Color neonBlue = Color(0xFF00E5FF);
  static const Color neonYellow = Color(0xFFFFD600);
  static const Color neonRed = Color(0xFFFF1744);

  // Text
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFBDBDBD);

  // Status
  static const Color success = neonGreen;
  static const Color warning = neonYellow;
  static const Color danger = neonRed;

  // Buzzer
  static const Color buzzerIdle = Color(0xFF424242);
  static const Color buzzerActive = neonRed;
  static const Color buzzerWinner = neonGreen;
  static const Color buzzerLocked = Color(0xFF616161);

  // Timer
  static const Color timerNormal = neonGreen;
  static const Color timerWarning = neonYellow;
  static const Color timerDanger = neonRed;
}