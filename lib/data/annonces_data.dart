import '../models/annonce.dart';

final List<Annonce> annoncesInitiales = [
  Annonce(
    id: '1',
    titre: 'Chambre meublée près de la faculté',
    description:
        'Chambre calme et lumineuse, cuisine partagée, '
        'à 10 minutes à pied de la faculté.',
    prix: 280,
    ville: 'Sousse',
    adresse: 'Rue de la Corniche, Sousse',
    etablissementProche: 'Faculté des Sciences Économiques de Sousse',
    type: TypeLogement.chambre,
    typeAnnonceur: TypeAnnonceur.proprietaire,
    meuble: true,
    wifi: true,
    images: ["assets/images/maison.jpg"],
    telephone: '+21620123456',
  ),
  Annonce(
    id: '2',
    titre: 'Studio indépendant S+0',
    description: 'Studio rénové avec kitchenette et salle de bain privée.',
    prix: 450,
    ville: 'Monastir',
    adresse: 'Avenue de l\'Environnement, Monastir',
    etablissementProche: 'ISIMM Monastir',
    type: TypeLogement.studio,
    typeAnnonceur: TypeAnnonceur.proprietaire,
    meuble: true,
    wifi: true,
    climatisation: true,
    images: ["assets/images/studio.png"],
    telephone: '+21621234567',
  ),

  Annonce(
    id: '4',
    titre: 'Appartement S+1 non meublé',
    description: 'Grand S+1 au 2e étage, proche des transports.',
    prix: 380,
    ville: 'Tunis',
    adresse: 'El Manar, Tunis',
    etablissementProche: 'Faculté des Sciences de Tunis',
    type: TypeLogement.appartement,
    typeAnnonceur: TypeAnnonceur.proprietaire,
    images: ["assets/images/appartement.jpg"],
    telephone: '+21623456789',
  ),
];
