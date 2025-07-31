import 'package:flutter/material.dart';

class RefundPage extends StatelessWidget {
  const RefundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Refund")),
      body: const Center(child: Text("İade talepleri burada listelenecek.")),
    );
  }
}
