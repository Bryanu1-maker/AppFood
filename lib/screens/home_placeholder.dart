import 'package:flutter/material.dart';

class HomePlaceholder extends StatelessWidget {
  const HomePlaceholder({super.key});
  static const primary = Color(0xFFFF6B35);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home (placeholder)'),
        backgroundColor: primary,
      ),
      body: const Center(child: Text('Aqui será a Home — fluxo OK!')),
    );
  }
}
