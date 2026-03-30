import 'package:flutter/material.dart';

class ProjetoCard extends StatefulWidget {
  final String titulo;

  const ProjetoCard({super.key, required this.titulo});

  @override
  State<ProjetoCard> createState() => _ProjetoCardState();
}

class _ProjetoCardState extends State<ProjetoCard> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 300, // Ajuste este valor para o tamanho desejado
        child: Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Texto com Flexible para evitar erro caso o nome seja muito grande
                Flexible(
                  child: Text(
                    widget.titulo,
                    overflow: TextOverflow.ellipsis, 
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                IconButton(
                  iconSize: 20,
                  icon: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    color: _isLiked 
                        ? const Color.fromARGB(255, 35, 95, 185) 
                        : Colors.grey,
                  ),
                  onPressed: _toggleLike,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}