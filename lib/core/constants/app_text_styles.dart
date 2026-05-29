import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyles {

  static TextStyle scoreboard = GoogleFonts.orbitron(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle videotronTitle = GoogleFonts.orbitron(
    fontSize: 72,
    fontWeight: FontWeight.bold,
    color: AppColors.neonGreen,
  );

  static TextStyle teamName = GoogleFonts.orbitron(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static TextStyle score = GoogleFonts.orbitron(
    fontSize: 42,
    fontWeight: FontWeight.bold,
    color: AppColors.neonYellow,
  );

  static TextStyle timer = GoogleFonts.orbitron(
    fontSize: 120,
    fontWeight: FontWeight.bold,
    color: AppColors.neonGreen,
  );

  static TextStyle body = GoogleFonts.poppins(
    fontSize: 16,
    color: Colors.white,
  );

  static TextStyle caption = GoogleFonts.poppins(
    fontSize: 12,
    color: AppColors.textSecondary,
  );
}