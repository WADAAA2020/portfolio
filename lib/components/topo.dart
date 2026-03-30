import 'package:flutter/material.dart';

class Topo extends StatelessWidget {
  const Topo({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color.fromARGB(255, 131, 4, 153),
      foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      centerTitle: true,
      title: Text("Meu Portfólio"),
    );
  }
}
