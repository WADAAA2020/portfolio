import 'package:flutter/material.dart';
import '../components/projeto_card.dart';
import 'package:appportfolio/components/topo.dart';

class ProjetosPage extends StatefulWidget {
  const ProjetosPage({super.key});

  @override
  State<ProjetosPage> createState() => _ProjetosPageState();
}

class _ProjetosPageState extends State<ProjetosPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Topo()),
      // ListView é ideal para listas, pois já vem com scroll (rolagem) automático
      body: ListView(
        padding:  EdgeInsets.all(16),
        children:  [
          // Aqui chamamos o nosso componente várias vezes com dados diferentes
          ProjetoCard(
            titulo: "Banco MW20",
          ),
          ProjetoCard(
            titulo: "Personagens Favoritos",
          ),
          ProjetoCard(
            titulo: "Hexatombe Go",
          ),
        ],
      ),
    );
  }
}
