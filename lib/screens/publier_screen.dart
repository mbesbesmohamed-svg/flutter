import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/annonce.dart';

class PublierScreen extends StatefulWidget {
  const PublierScreen({super.key});

  @override
  State<PublierScreen> createState() => _PublierScreenState();
}

class _PublierScreenState extends State<PublierScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titreCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  final _prixCtrl = TextEditingController();
  final _villeCtrl = TextEditingController();
  final _adresseCtrl = TextEditingController();
  final _etablissementCtrl = TextEditingController();
  final _telephoneCtrl = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  final List<String> _photos = [];
  static const int _maxPhotos = 5;

  TypeLogement _type = TypeLogement.chambre;
  TypeAnnonceur _annonceur = TypeAnnonceur.proprietaire;
  bool _meuble = false;
  bool _wifi = false;
  bool _climatisation = false;

  @override
  void dispose() {
    _titreCtrl.dispose();
    _descriptionCtrl.dispose();
    _prixCtrl.dispose();
    _villeCtrl.dispose();
    _adresseCtrl.dispose();
    _etablissementCtrl.dispose();
    _telephoneCtrl.dispose();
    super.dispose();
  }

  String? _obligatoire(String? v, String champ) {
    if (v == null || v.trim().isEmpty) return '$champ est obligatoire';
    return null;
  }

  String? _validerPrix(String? v) {
    if (v == null || v.trim().isEmpty) return 'Le prix est obligatoire';
    final prix = double.tryParse(v.replaceAll(',', '.'));
    if (prix == null || prix <= 0) return 'Entrez un prix valide';
    return null;
  }

  String? _validerTelephone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Le téléphone est obligatoire';
    final nettoye = v.replaceAll(' ', '');
    if (!RegExp(r'^(\+216)?\d{8}$').hasMatch(nettoye)) {
      return 'Format attendu : 8 chiffres (ex. 20123456)';
    }
    return null;
  }

  String _normaliserTelephone(String v) {
    final nettoye = v.replaceAll(' ', '');
    return nettoye.startsWith('+') ? nettoye : '+216$nettoye';
  }

  void _message(String texte) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texte)));
  }

  Future<void> _choisirPhoto(ImageSource source) async {
    if (_photos.length >= _maxPhotos) {
      _message('Maximum $_maxPhotos photos');
      return;
    }
    try {
      final fichier = await _picker.pickImage(
        source: source,
        maxWidth: 1280,
        imageQuality: 80,
      );
      if (fichier != null) {
        setState(() => _photos.add(fichier.path));
      }
    } catch (_) {
      _message("Impossible d'accéder à la photo");
    }
  }

  void _ouvrirChoixPhoto() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Galerie'),
              onTap: () {
                Navigator.pop(context);
                _choisirPhoto(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Prendre une photo'),
              onTap: () {
                Navigator.pop(context);
                _choisirPhoto(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _publier() {
    if (!_formKey.currentState!.validate()) return;

    final annonce = Annonce(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      titre: _titreCtrl.text.trim(),
      description: _descriptionCtrl.text.trim(),
      prix: double.parse(_prixCtrl.text.replaceAll(',', '.')),
      ville: _villeCtrl.text.trim(),
      adresse: _adresseCtrl.text.trim(),
      etablissementProche: _etablissementCtrl.text.trim(),
      type: _type,
      typeAnnonceur: _annonceur,
      meuble: _meuble,
      wifi: _wifi,
      climatisation: _climatisation,
      telephone: _normaliserTelephone(_telephoneCtrl.text),
      publiee: true,
      images: List.of(_photos),
    );

    // Retourne l'annonce à l'écran précédent
    Navigator.pop(context, annonce);
  }

  Widget _titreSection(String texte) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 4),
    child: Text(texte, style: Theme.of(context).textTheme.titleMedium),
  );

  String _labelType(TypeLogement t) {
    switch (t) {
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

  Widget _sectionPhotos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titreSection('Photos (${_photos.length}/$_maxPhotos)'),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              InkWell(
                onTap: _ouvrirChoixPhoto,
                child: Container(
                  width: 100,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_a_photo, size: 32),
                      SizedBox(height: 4),
                      Text('Ajouter'),
                    ],
                  ),
                ),
              ),
              ..._photos.map(
                (chemin) => Stack(
                  children: [
                    Container(
                      width: 100,
                      margin: const EdgeInsets.only(right: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(chemin),
                          fit: BoxFit.cover,
                          height: 100,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 8,
                      child: GestureDetector(
                        onTap: () => setState(() => _photos.remove(chemin)),
                        child: const CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.black54,
                          child: Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Publier une annonce')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _titreSection('Vous êtes'),
              RadioGroup<TypeAnnonceur>(
                groupValue: _annonceur,
                onChanged: (v) => setState(() => _annonceur = v!),
                child: Column(
                  children: [
                    RadioListTile<TypeAnnonceur>(
                      title: const Text('Propriétaire'),
                      value: TypeAnnonceur.proprietaire,
                    ),
                    RadioListTile<TypeAnnonceur>(
                      title: const Text('Étudiant (je cherche un colocataire)'),
                      value: TypeAnnonceur.etudiant,
                    ),
                  ],
                ),
              ),
              _sectionPhotos(),
              _titreSection('Informations'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _titreCtrl,
                decoration: const InputDecoration(
                  labelText: 'Titre',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: (v) => _obligatoire(v, 'Le titre'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionCtrl,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText:
                      'Décrivez le logement, le quartier, les conditions...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                maxLength: 500,
                validator: (v) {
                  if (v == null || v.trim().length < 20) {
                    return 'Décrivez en au moins 20 caractères';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prixCtrl,
                decoration: const InputDecoration(
                  labelText: 'Prix par mois (DT)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                validator: _validerPrix,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _villeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Ville',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: (v) => _obligatoire(v, 'La ville'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _adresseCtrl,
                decoration: const InputDecoration(
                  labelText: 'Adresse',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: (v) => _obligatoire(v, "L'adresse"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _etablissementCtrl,
                decoration: const InputDecoration(
                  labelText: 'Établissement proche',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: (v) => _obligatoire(v, "L'établissement"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _telephoneCtrl,
                decoration: const InputDecoration(
                  labelText: 'Téléphone',
                  prefixText: '+216 ',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                validator: _validerTelephone,
              ),
              _titreSection('Type de logement'),
              RadioGroup<TypeLogement>(
                groupValue: _type,
                onChanged: (v) => setState(() => _type = v!),
                child: Column(
                  children: TypeLogement.values
                      .map(
                        (t) => RadioListTile<TypeLogement>(
                          title: Text(_labelType(t)),
                          value: t,
                        ),
                      )
                      .toList(),
                ),
              ),
              _titreSection('Équipements'),
              CheckboxListTile(
                title: const Text('Meublé'),
                value: _meuble,
                onChanged: (v) => setState(() => _meuble = v!),
              ),
              CheckboxListTile(
                title: const Text('Wi-Fi'),
                value: _wifi,
                onChanged: (v) => setState(() => _wifi = v!),
              ),
              CheckboxListTile(
                title: const Text('Climatisation'),
                value: _climatisation,
                onChanged: (v) => setState(() => _climatisation = v!),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _publier,
                  icon: const Icon(Icons.check),
                  label: const Text("Publier l'annonce"),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Center(child: Text('Annuler')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
