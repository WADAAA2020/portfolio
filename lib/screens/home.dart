import 'package:appportfolio/components/botao.dart';
import 'package:appportfolio/components/link.dart';
import 'package:appportfolio/components/topo.dart';
import 'package:appportfolio/screens/projetos.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Topo()),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 20),

            CircleAvatar(
              backgroundImage: NetworkImage(
                "https://metagalaxia.com.br/wp-content/uploads/2022/09/Monkey-D-Luffy-One-Piece.webp",
              ),
              radius: 75,
            ),

            SizedBox(height: 10),

            Text(
              "Mateus Wada",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 5),

            Text("Bio: bla bla bla"),

            SizedBox(height: 20),

            Column(
              children: [
                LinkWidget(
                  nome_projeto: "Banco MW20",
                  link: "https://github.com/WADAAA2020/bank_mw20",
                ),
                LinkWidget(
                  nome_projeto: "Meus personagens favoritos",
                  link:
                      "https://github.com/WADAAA2020/meus_personagens_favoritos",
                ),
                LinkWidget(
                  nome_projeto: "Hexatombe go",
                  link: "https://github.com/WADAAA2020/hexatombe-go",
                ),
              ],
            ),

            SizedBox(height: 20),
            Botao(pagina: ProjetosPage(), titulo: "Todos os projetos"),
          ],
        ),
      ),
    );
  }
}
