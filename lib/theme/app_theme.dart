import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../config/app_colors.dart';

/// Centraliza o tema visual do FoodTime.
class AppTheme {
  /// Tema global usado no MaterialApp (main.dart)
  static ThemeData get themeData {
    // Tema base do Flutter
    final base = ThemeData(
      useMaterial3: false,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
      ),
    );

    // Copiamos o tema base e sobrescrevemos o que interessa
    return base.copyWith(
      // ---- TEXTOS (Poppins) ----
      textTheme: _buildTextTheme(base.textTheme),

      // ---- APP BAR ----
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),

      // ---- BOTÃO ELEVATED (principal) ----
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          minimumSize: const Size(double.infinity, 50),
          textStyle: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600, // SemiBold para botões
          ),
        ),
      ),

      // ---- BOTTOM NAVIGATION (barra de baixo) ----
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
      ),

      // ---- CAMPOS DE TEXTO (inputs) ----
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.6),
        ),
        labelStyle: TextStyle(
          color: AppColors.textSecondary,
          fontFamily: GoogleFonts.poppins().fontFamily,
        ),
      ),
    );
  }

  /// Monta o TextTheme usando Poppins (GoogleFonts).
  static TextTheme _buildTextTheme(TextTheme base) {
    // Aplica Poppins em todo o textTheme
    final poppins = GoogleFonts.poppinsTextTheme(base);

    return poppins.copyWith(
      // Título grande (ex: "FoodTime", "Lanches")
      titleLarge: GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.w700, // Bold
        color: AppColors.textPrimary,
      ),

      // Títulos médios (ex: cabeçalhos de seções)
      titleMedium: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600, // SemiBold
        color: AppColors.textPrimary,
      ),

      // Texto normal (descrições)
      bodyMedium: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400, // Regular
        color: AppColors.textPrimary,
      ),

      // Texto menor
      bodySmall: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
      ),
    );
  }
}
