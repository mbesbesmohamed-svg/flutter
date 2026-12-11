import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/annonce.dart';

class ContactButtons extends StatelessWidget {
  final Annonce annonce;

  const ContactButtons({super.key, required this.annonce});

  Future<void> _ouvrir(BuildContext context, Uri uri) async {
    bool ok = false;
    try {
      ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      ok = false;
    }
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Impossible d'ouvrir ce lien")),
      );
    }
  }

  void _appeler(BuildContext context) {
    _ouvrir(context, Uri(scheme: 'tel', path: annonce.telephone));
  }

  void _whatsapp(BuildContext context) {
    // wa.me attend le numéro sans le "+"
    final numero = annonce.telephone.replaceAll('+', '');
    final message = Uri.encodeComponent(
      "Bonjour, je suis intéressé(e) par votre annonce "
      "« ${annonce.titre} » sur DarEtudiant.",
    );
    _ouvrir(context, Uri.parse('https://wa.me/$numero?text=$message'));
  }

  void _maps(BuildContext context) {
    final recherche = Uri.encodeComponent(annonce.adresse);
    _ouvrir(
      context,
      Uri.parse('https://www.google.com/maps/search/?api=1&query=$recherche'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _appeler(context),
                icon: const Icon(Icons.call),
                label: const Text('Appeler'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _whatsapp(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.chat),
                label: const Text('WhatsApp'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _maps(context),
            icon: const Icon(Icons.map),
            label: const Text("Voir l'itinéraire sur Google Maps"),
          ),
        ),
      ],
    );
  }
}
