import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'pt_colors.dart';

abstract final class PtTheme {
  static ThemeData light() {
    final base = GoogleFonts.titilliumWebTextTheme();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: PtColors.frame,
      colorScheme: ColorScheme.fromSeed(
        seedColor: PtColors.button,
        brightness: Brightness.light,
        primary: PtColors.button,
        surface: PtColors.white,
      ),
      textTheme: base.copyWith(
        titleLarge: GoogleFonts.poppins(textStyle: base.titleLarge, fontWeight: FontWeight.w600),
        titleMedium: GoogleFonts.poppins(textStyle: base.titleMedium, fontWeight: FontWeight.w600),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: PtColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
        ),
      ),
    );
  }
}
