import 'package:flutter/material.dart';

import '../models/annonce.dart';
import '../models/filtres.dart';

class FiltreBar extends StatelessWidget {
  final Filtres filtres;
  final VoidCallback onChanged;

  const FiltreBar({super.key, required this.filtres, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Column(
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: 'Ville, établissement ou titre',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              filtres.recherche = value;
              onChanged();
            },
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<TypeLogement?>(
                  initialValue: filtres.type,
                  decoration: const InputDecoration(
                    labelText: 'Type',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem<TypeLogement?>(
                      value: null,
                      child: Text('Tous'),
                    ),
                    DropdownMenuItem(
                      value: TypeLogement.studio,
                      child: Text('Studio'),
                    ),
                    DropdownMenuItem(
                      value: TypeLogement.chambre,
                      child: Text('Chambre'),
                    ),
                    DropdownMenuItem(
                      value: TypeLogement.appartement,
                      child: Text('Appartement'),
                    ),
                  ],
                  onChanged: (value) {
                    filtres.type = value;
                    onChanged();
                  },
                ),
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('Meublé'),
                selected: filtres.meubleSeulement,
                onSelected: (value) {
                  filtres.meubleSeulement = value;
                  onChanged();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
