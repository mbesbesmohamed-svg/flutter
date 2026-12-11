import 'package:flutter/material.dart';

import '../data/annonces_data.dart';
import '../models/annonce.dart';
import '../models/filtres.dart';
import '../widgets/annonce_card.dart';
import '../widgets/filtre_bar.dart';
import 'detail_screen.dart';
import 'favoris_screen.dart';
import 'publier_screen.dart';

class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  final List<Annonce> _annonces = List.of(annoncesInitiales);
  final Filtres _filtres = Filtres();

  List<Annonce> get _annoncesFiltrees =>
      _annonces.where(_filtres.accepte).toList();

  void _toggleFavori(Annonce annonce) {
    setState(() => annonce.estFavori = !annonce.estFavori);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          annonce.estFavori ? 'Ajouté aux favoris' : 'Retiré des favoris',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _ouvrirDetail(Annonce annonce) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(annonce: annonce)),
    ).then((_) => setState(() {}));
  }

  void _ouvrirFavoris() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FavorisScreen(annonces: _annonces),
      ),
    ).then((_) => setState(() {}));
  }

  Future<void> _publierAnnonce() async {
    final nouvelle = await Navigator.push<Annonce>(
      context,
      MaterialPageRoute(builder: (context) => const PublierScreen()),
    );

    if (nouvelle != null && mounted) {
      setState(() => _annonces.insert(0, nouvelle));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Annonce publiée avec succès')),
      );
    }
  }

  Future<bool> _confirmerSuppression(Annonce annonce) async {
    final reponse = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Supprimer l'annonce ?"),
        content: Text(annonce.titre),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    return reponse ?? false;
  }

  void _supprimer(Annonce annonce) {
    final index = _annonces.indexOf(annonce);
    setState(() => _annonces.remove(annonce));
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Annonce supprimée'),
        action: SnackBarAction(
          label: 'Annuler',
          onPressed: () => setState(() => _annonces.insert(index, annonce)),
        ),
      ),
    );
  }

  Widget _carte(Annonce annonce) {
    final carte = AnnonceCard(
      annonce: annonce,
      onTap: () => _ouvrirDetail(annonce),
      onDoubleTap: () => _toggleFavori(annonce),
      onLongPress: () => _toggleFavori(annonce),
    );

    // Seules les annonces publiées par l'utilisateur sont supprimables
    if (!annonce.publiee) return carte;

    return Dismissible(
      key: ValueKey(annonce.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.only(right: 24),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (_) => _confirmerSuppression(annonce),
      onDismissed: (_) => _supprimer(annonce),
      child: carte,
    );
  }

  @override
  Widget build(BuildContext context) {
    final resultats = _annoncesFiltrees;

    return Scaffold(
      appBar: AppBar(
        title: const Text('DarEtudiant'),
        actions: [
          IconButton(
            onPressed: _ouvrirFavoris,
            icon: const Icon(Icons.favorite),
            tooltip: 'Favoris',
          ),
        ],
      ),
      body: Column(
        children: [
          FiltreBar(filtres: _filtres, onChanged: () => setState(() {})),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('${resultats.length} annonce(s)'),
            ),
          ),
          Expanded(
            child: resultats.isEmpty
                ? const Center(child: Text('Aucune annonce ne correspond.'))
                : LayoutBuilder(
                    builder: (context, contraintes) {
                      // Grand écran (tablette, paysage) : grille
                      if (contraintes.maxWidth >= 600) {
                        return GridView.builder(
                          padding: const EdgeInsets.only(bottom: 80),
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 420,
                                mainAxisExtent: 290,
                              ),
                          itemCount: resultats.length,
                          itemBuilder: (context, i) => _carte(resultats[i]),
                        );
                      }
                      // Téléphone : liste
                      return ListView.builder(
                        padding: const EdgeInsets.only(bottom: 80),
                        itemCount: resultats.length,
                        itemBuilder: (context, i) => _carte(resultats[i]),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _publierAnnonce,
        icon: const Icon(Icons.add),
        label: const Text('Publier'),
      ),
    );
  }
}
