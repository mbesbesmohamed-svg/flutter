import 'dart:io';

import 'package:flutter/material.dart';

class AnnonceImage extends StatelessWidget {
  final String chemin;
  final double? height;
  final BoxFit fit;

  const AnnonceImage({
    super.key,
    required this.chemin,
    this.height,
    this.fit = BoxFit.cover,
  });

  Widget _erreur() => Container(
    height: height,
    width: double.infinity,
    color: Colors.grey.shade300,
    child: const Icon(Icons.broken_image, size: 48, color: Colors.grey),
  );

  @override
  Widget build(BuildContext context) {
    if (chemin.startsWith('assets/')) {
      return Image.asset(
        chemin,
        height: height,
        width: double.infinity,
        fit: fit,
        errorBuilder: (_, _, _) => _erreur(),
      );
    }
    return Image.file(
      File(chemin),
      height: height,
      width: double.infinity,
      fit: fit,
      errorBuilder: (_, _, _) => _erreur(),
    );
  }
}
