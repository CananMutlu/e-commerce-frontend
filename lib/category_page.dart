import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  final String category;

  const CategoryPage({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("$category Kategorisi")),
      body: Center(
        child: Text("Burada $category kategorisine ait ürünler listelenecek."),
      ),
    );
  }
}
