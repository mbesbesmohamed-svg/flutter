import 'package:flutter/material.dart';

import '../models/annonce.dart';
import '../widgets/annonce_card.dart';
import 'detail_screen.dart';

class FavorisScreen extends StatefulWidget {
  final List<Annonce> annonces;

  const FavorisScreen({super.key, required this.annonces});

  @override
  State<FavorisScreen> createState() => _FavorisScreenState();
}

class _FavorisScreenState extends State<FavorisScreen> {
  List<Annonce> get _favoris =>
      widget.annonces.where((a) => a.estFavori).toList();

  void _retirer(Annonce annonce) {
    setState(() => annonce.estFavori = false);
  }

  void _ouvrirDetail(Annonce annonce) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(annonce: annonce)),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final favoris = _favoris;

    return Scaffold(
      appBar: AppBar(title: const Text('Mes favoris')),
      body: favoris.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  "Aucun favori pour l'instant.\n"
                  "Faites un double appui sur une annonce pour l'ajouter.",
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: favoris.length,
              itemBuilder: (context, index) {
                final annonce = favoris[index];
                return AnnonceCard(
                  annonce: annonce,
                  onTap: () => _ouvrirDetail(annonce),
                  onDoubleTap: () => _retirer(annonce),
                  onLongPress: () => _retirer(annonce),
                );
              },
            ),
    );
  }
}
