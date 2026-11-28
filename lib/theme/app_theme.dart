import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primario = Color.fromARGB(255, 102, 80, 164);
  static const Color fondo = Color(0xFFF3EFFA);

  static ThemeData get tema {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: primario),

      // SCAFFOLD
      scaffoldBackgroundColor: fondo,

      appBarTheme: AppBarTheme(
        backgroundColor: primario,
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: GoogleFonts.abel(fontSize: 24, color: Colors.white),
      ),

      // TEXTOS
      textTheme: TextTheme(
        displayLarge: GoogleFonts.pacifico(fontSize: 32, color: Colors.indigo),
        headlineMedium: GoogleFonts.robotoMono(
          fontSize: 20,
          color: Colors.blueAccent,
          decoration: TextDecoration.underline,
        ),
        bodyLarge: GoogleFonts.abel(fontSize: 18, color: Colors.black87),
        bodyMedium: GoogleFonts.abel(fontSize: 16, color: Colors.black87),
      ),
    );
  }
}
