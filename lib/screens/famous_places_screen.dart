import 'package:flutter/material.dart';

class FamousPlacesScreen extends StatelessWidget {
  const FamousPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Famous Places")),
      body: const Center(child: Text("Famous Places Screen")),
    );
  }
}
