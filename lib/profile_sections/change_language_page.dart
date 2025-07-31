import 'package:flutter/material.dart';

class ChangeLanguagePage extends StatelessWidget {
  const ChangeLanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Change Language")),
      body: ListView(
        children: const [
          ListTile(title: Text("Türkçe")),
          ListTile(title: Text("İngilizce")),
          ListTile(title: Text("Fransızca")),
          ListTile(title: Text("Almanca")),
        ],
      ),
    );
  }
}
