import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/app_bottom_nav.dart';
import '../config/app_colors.dart';

/// Tela de histórico de pedidos (Frame 7).
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Histórico de pedidos',
          style: GoogleFonts.poppins(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Hoje',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          _buildOrderTile(context, status: 'Pedido entregue'),
          const SizedBox(height: 16),
          Text(
            'Semana passada',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          _buildOrderTile(context, status: 'Pedido entregue'),
          _buildOrderTile(context, status: 'Pedido entregue'),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
    );
  }

  /// Card de um pedido no histórico
  Widget _buildOrderTile(BuildContext context, {required String status}) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.fastfood),
        ),
        title: Text(
          'X-Burger',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          status,
          style: GoogleFonts.poppins(fontSize: 12, color: Colors.green),
        ),
        trailing: TextButton(
          onPressed: () {
            // Vai pra tela de avaliação
            Navigator.pushNamed(context, '/review');
          },
          child: Text(
            'Ver detalhes',
            style: GoogleFonts.poppins(fontSize: 12, color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}
