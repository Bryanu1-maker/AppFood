import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/app_bottom_nav.dart';
import '../config/app_colors.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tela de pagamento',
          style: GoogleFonts.poppins(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Resumo do pedido
            Card(
              child: ListTile(
                title: Text(
                  'X-Burger x1\nPicanha x1',
                  style: GoogleFonts.poppins(fontSize: 13),
                ),
                trailing: Text(
                  'R\$ 48,00',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Formas de pagamento (simples)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Forma de pagamento',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            RadioListTile(
              value: 'credito',
              groupValue: 'credito',
              onChanged: (_) {},
              title: Text(
                'Cartão de crédito',
                style: GoogleFonts.poppins(fontSize: 13),
              ),
            ),
            RadioListTile(
              value: 'debito',
              groupValue: 'credito',
              onChanged: (_) {},
              title: Text(
                'Cartão de débito (placeholder)',
                style: GoogleFonts.poppins(fontSize: 13),
              ),
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Depois de pagar -> rastreamento
                  Navigator.pushNamed(context, '/rastreio');
                },
                child: const Text('Finalizar compra'),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 2),
    );
  }
}
