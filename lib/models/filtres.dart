import 'annonce.dart';

class Filtres {
  static const double prixMaxLimite = 1000;

  String recherche;
  TypeLogement? type; // null = tous les types
  double prixMax;
  bool meubleSeulement;

  Filtres({
    this.recherche = '',
    this.type,
    this.prixMax = prixMaxLimite,
    this.meubleSeulement = false,
  });

  bool accepte(Annonce a) {
    final q = recherche.trim().toLowerCase();
    final okRecherche =
        q.isEmpty ||
        a.ville.toLowerCase().contains(q) ||
        a.etablissementProche.toLowerCase().contains(q) ||
        a.titre.toLowerCase().contains(q);
    final okType = type == null || a.type == type;
    final okPrix = a.prix <= prixMax;
    final okMeuble = !meubleSeulement || a.meuble;
    return okRecherche && okType && okPrix && okMeuble;
  }
}
