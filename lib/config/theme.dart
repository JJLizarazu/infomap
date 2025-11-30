import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primaryBlue = Color(0xFF0768b3);
  static const Color secondaryBlue = Color(0xFF729ed4);
  static const Color accentRed = Color(0xFFe31025);
  static const Color gradientDark = Color(0xFF001330);
  static const Color gradientLight = Color(0xFF0866a8);
  static const Color white = Colors.white;
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      textTheme: GoogleFonts.montserratTextTheme().copyWith(
        displayLarge: GoogleFonts.montserrat(
          fontSize: 32,
          fontWeight: FontWeight.w900,
          color: AppColors.white,
          letterSpacing: -1.0,
        ),
        bodyLarge: GoogleFonts.montserrat(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.white.withOpacity(0.9),
          height: 1.5,
        ),
        labelLarge: GoogleFonts.montserrat(
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}