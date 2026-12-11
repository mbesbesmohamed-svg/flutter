enum TypeLogement { studio, chambre, appartement, colocation }

enum TypeAnnonceur { proprietaire, etudiant }

class Annonce {
  final String id;
  final String titre;
  final String description;
  final double prix;
  final String ville;
  final String adresse;
  final String etablissementProche;
  final TypeLogement type;
  final TypeAnnonceur typeAnnonceur;
  final bool meuble;
  final bool wifi;
  final bool climatisation;
  final List<String> images;
  final String telephone;
  final bool publiee;
  bool estFavori;

  Annonce({
    required this.id,
    required this.titre,
    required this.description,
    required this.prix,
    required this.ville,
    required this.adresse,
    required this.etablissementProche,
    required this.type,
    required this.typeAnnonceur,
    required this.telephone,
    this.meuble = false,
    this.wifi = false,
    this.climatisation = false,
    this.images = const [],
    this.publiee = false,
    this.estFavori = false,
  });

  String get typeLabel {
    switch (type) {
      case TypeLogement.studio:
        return 'Studio';
      case TypeLogement.chambre:
        return 'Chambre';
      case TypeLogement.appartement:
        return 'Appartement';
      case TypeLogement.colocation:
        return 'Colocation';
    }
  }
}
