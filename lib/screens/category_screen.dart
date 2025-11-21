import 'package:flutter/material.dart';
import '../config/app_theme.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Aqui pegamos o nome da categoria enviada pela Home
    final categoria = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(
        title: Text(categoria),
        backgroundColor: AppTheme.primaryColor,
      ),

      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          children: [
            _item("Pizza Calabresa", "assets/images/pizza.png", "39.90"),
            _item("Pizza Portuguesa", "assets/images/pizza.png", "42.50"),
            _item("Pizza 4 Queijos", "assets/images/pizza.png", "46.00"),
            _item("Pizza Bacon", "assets/images/pizza.png", "44.90"),
          ],
        ),
      ),
    );
  }

  // Card de produto
  Widget _item(String name, String img, String price) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Image.asset(img, height: 55),
          const SizedBox(height: 8),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            "R\$ $price",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
