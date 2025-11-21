import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/app_bottom_nav.dart';
import '../config/app_colors.dart';

/// Tela principal (Frame 2 do seu design).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar branca com logo
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'FoodTime',
          style: GoogleFonts.poppins(
            color: AppColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),

      // Corpo com busca + categorias + lista de destaques
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barra de busca
            TextField(
              decoration: InputDecoration(
                hintText: 'Buscar',
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 16),

            // Categorias em chips (pizza, bebidas, etc.)
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategoryChip('Pizza', true),
                  _buildCategoryChip('Bebidas', false),
                  _buildCategoryChip('Lanches', false),
                  _buildCategoryChip('Doces', false),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Text(
              'Destaques',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),

            // Lista de itens (mock)
            _buildProductCard(
              context,
              title: 'Picanha',
              description: 'Picanha na chapa, suculenta, perfeita.',
              price: 59.90,
            ),
            _buildProductCard(
              context,
              title: 'X-Burger',
              description: 'Hambúrguer clássico com queijo e salada.',
              price: 19.90,
            ),
            _buildProductCard(
              context,
              title: 'Pão na Chapa',
              description: 'Pão na chapa crocante com manteiga.',
              price: 7.00,
            ),
          ],
        ),
      ),

      // bottom navigation: aba 0 = Home
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
    );
  }

  /// Chip de categoria com estilo padrão
  Widget _buildCategoryChip(String label, bool selected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        labelStyle: GoogleFonts.poppins(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: selected ? Colors.white : AppColors.textPrimary,
        ),
        selectedColor: AppColors.primary,
        backgroundColor: Colors.grey.shade200,
        onSelected: (_) {},
      ),
    );
  }

  /// Card de produto (usando layout aproximado do design)
  Widget _buildProductCard(
    BuildContext context, {
    required String title,
    required String description,
    required double price,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          // Aqui você poderia ir pra tela de detalhes do produto.
          // Exemplo (se tiver essa rota criada):
          // Navigator.pushNamed(context, '/productDetail');
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Imagem fake quadrada
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.fastfood),
              ),
              const SizedBox(width: 12),
              // Textos
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'R\$ ${price.toStringAsFixed(2)}',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
