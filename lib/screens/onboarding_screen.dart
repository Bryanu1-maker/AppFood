import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Cores centrais do app (laranja, textos, etc.)
import '../config/app_colors.dart';

/// Tela de boas-vindas (onboarding)
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // SafeArea evita que o conteúdo fique atrás de barras do sistema
      body: SafeArea(
        child: Padding(
          // Espaçamento geral da tela
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 16),

              // ---------- LOGO / TÍTULO SUPERIOR ----------
              Text(
                'FoodTime',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold, // Títulos = Bold
                  color: AppColors
                      .primary, // nossa cor laranja (#FF6B35) vinda do AppColors
                ),
              ),

              const SizedBox(height: 32),

              // ---------- ILUSTRAÇÃO CENTRAL ----------
              Expanded(
                child: Center(
                  child: Image.asset(
                    // imagem dentro de assets/images/
                    'assets/images/onboarding_woman.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ---------- TÍTULO PRINCIPAL ----------
              Text(
                'Peça sua comida favorita em poucos cliques!',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold, // título destacado
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 8),

              // ---------- TEXTO DESCRITIVO ----------
              Text(
                'Encontre lanches, pizzas e bebidas e receba rapidinho na sua casa.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w400, // Regular
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 24),

              // ---------- BOTÃO "COMEÇAR" ----------
              SizedBox(
                width: double.infinity, // ocupa toda a largura
                child: ElevatedButton(
                  onPressed: () {
                    // Vai para a tela de login
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  child: Text(
                    'Começar',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600, // SemiBold p/ botão
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // ---------- BOTÃO DE TEXTO "PULAR" ----------
              TextButton(
                onPressed: () {
                  // Se quiser pular direto para home
                  Navigator.pushReplacementNamed(context, '/home');
                },
                child: Text(
                  'Pular',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
