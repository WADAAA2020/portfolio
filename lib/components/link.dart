import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LinkWidget extends StatelessWidget {
  final String nome_projeto;
  final String link;

  const LinkWidget({super.key, required this.nome_projeto, required this.link});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final Uri urlConvertido = Uri.parse(link);

        if (await canLaunchUrl(urlConvertido)) {
          await launchUrl(urlConvertido);
        }
      },

      child: Container(
        color: const Color.fromARGB(255, 221, 189, 221),
        width: 330,
        height: 110,
        padding: const EdgeInsets.all(15),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              nome_projeto,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
