import 'package:flutter/material.dart';

class Botao extends StatelessWidget {
  Widget pagina;
  String titulo;
  Botao({super.key, required this.pagina, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        fixedSize: Size(180, 90),
        backgroundColor: const Color.fromARGB(255, 131, 4, 153),
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => pagina),
        );
      },
      child: Text(titulo),
    );
  }
}
