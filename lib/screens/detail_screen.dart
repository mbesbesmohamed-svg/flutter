import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../models/annonce.dart';
import '../widgets/annonce_image.dart';
import '../widgets/contact_buttons.dart';

class DetailScreen extends StatefulWidget {
  final Annonce annonce;

  const DetailScreen({super.key, required this.annonce});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int _pageActuelle = 0;

  Annonce get annonce => widget.annonce;

  void _toggleFavori() {
    setState(() {
      annonce.estFavori = !annonce.estFavori;
    });
  }

  void _partager() {
    Share.share(
      '${annonce.titre}\n'
      '${annonce.prix.toStringAsFixed(0)} DT / mois - ${annonce.ville}\n'
      '${annonce.adresse}\n'
      'Contact : ${annonce.telephone}\n\n'
      'Vu sur DarEtudiant',
      subject: annonce.titre,
    );
  }

  Widget _photos() {
    if (annonce.images.isEmpty) {
      return Container(
        height: 240,
        color: Colors.grey.shade300,
        child: const Center(
          child: Icon(Icons.home, size: 64, color: Colors.grey),
        ),
      );
    }
    return SizedBox(
      height: 240,
      child: Stack(
        children: [
          PageView.builder(
            itemCount: annonce.images.length,
            onPageChanged: (i) => setState(() => _pageActuelle = i),
            itemBuilder: (context, i) =>
                AnnonceImage(chemin: annonce.images[i]),
          ),
          if (annonce.images.length > 1)
            Positioned(
              bottom: 8,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${_pageActuelle + 1}/${annonce.images.length}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _equipement(IconData icone, String texte, bool actif) {
    return Chip(
      avatar: Icon(icone, size: 18),
      label: Text(texte),
      backgroundColor: actif ? null : Colors.grey.shade200,
    );
  }

  @override
  Widget build(BuildContext context) {
    final couleur = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: Text(annonce.typeLabel),
        actions: [
          IconButton(
            onPressed: _partager,
            icon: const Icon(Icons.share),
            tooltip: 'Partager',
          ),
          IconButton(
            onPressed: _toggleFavori,
            icon: Icon(
              annonce.estFavori ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _photos(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    annonce.titre,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${annonce.prix.toStringAsFixed(0)} DT / mois',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: couleur,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 18),
                      const SizedBox(width: 4),
                      Expanded(child: Text(annonce.adresse)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.school, size: 18),
                      const SizedBox(width: 4),
                      Expanded(child: Text(annonce.etablissementProche)),
                    ],
                  ),
                  const Divider(height: 32),
                  Text(
                    'Description',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(annonce.description),
                  const Divider(height: 32),
                  Text(
                    'Équipements',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      _equipement(Icons.chair, 'Meublé', annonce.meuble),
                      _equipement(Icons.wifi, 'Wi-Fi', annonce.wifi),
                      _equipement(
                        Icons.ac_unit,
                        'Climatisation',
                        annonce.climatisation,
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  Text(
                    annonce.typeAnnonceur == TypeAnnonceur.proprietaire
                        ? 'Publié par un propriétaire'
                        : 'Publié par un étudiant',
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 16),
                  ContactButtons(annonce: annonce),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
