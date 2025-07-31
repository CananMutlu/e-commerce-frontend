import 'package:flutter/material.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Change Password")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: const [
            TextField(decoration: InputDecoration(labelText: "Eski Şifre")),
            TextField(decoration: InputDecoration(labelText: "Yeni Şifre")),
            TextField(decoration: InputDecoration(labelText: "Yeni Şifre (Tekrar)")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: null, child: Text("Şifreyi Güncelle")),
          ],
        ),
      ),
    );
  }
}
