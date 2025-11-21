import 'package:flutter/material.dart';

class AppTheme {
  // Cor principal do app (laranja do seu design)
  static const Color primaryColor = Color(0xFFFF6B35);

  // Definição do tema completo
  static ThemeData themeData = ThemeData(
    useMaterial3: true, // Ativa Material 3 (mais moderno)
    // Cor primária do aplicativo
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor, // Base das cores
      primary: primaryColor, // Cor principal
      secondary: Colors.orangeAccent, // Cor de destaque
    ),

    // -------------------------------
    // CONFIGURAÇÃO DE FONTES (Poppins)
    // -------------------------------
    fontFamily: "Poppins",

    // Textos globais do app
    textTheme: const TextTheme(
      // Títulos grandes (Bold)
      headlineLarge: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700, // Bold
        color: Colors.black87,
      ),

      // Títulos médios (Bold)
      headlineMedium: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: Colors.black87,
      ),

      // Títulos pequenos (SemiBold)
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),

      // Textos normais (Regular)
      bodyMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: Colors.black87,
      ),

      // Textos pequenos
      bodySmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.black54,
      ),
    ),

    // -------------------------------
    // ESTILO GLOBAL DOS BOTÕES
    // -------------------------------
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(primaryColor),
        foregroundColor: const WidgetStatePropertyAll(Colors.white),
        padding: WidgetStatePropertyAll(
          EdgeInsets.symmetric(vertical: 14, horizontal: 22),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        textStyle: WidgetStatePropertyAll(
          TextStyle(
            fontFamily: "Poppins",
            fontWeight: FontWeight.w600, // SemiBold
            fontSize: 16,
          ),
        ),
      ),
    ),

    // -------------------------------
    // TEXTFIELDS UNIVERSAIS
    // -------------------------------
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black26),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black26),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
    ),

    // -------------------------------
    // APPBAR GLOBAL
    // -------------------------------
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor, // Laranja
      titleTextStyle: TextStyle(
        fontFamily: "Poppins",
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      iconTheme: IconThemeData(color: Colors.white),
      centerTitle: true,
      elevation: 0,
    ),
  );
}
