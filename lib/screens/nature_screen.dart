import 'package:flutter/material.dart';

class NatureScreen extends StatelessWidget {
  const NatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nature")),
      body: const Center(child: Text("Nature Screen")),
    );
  }
}
