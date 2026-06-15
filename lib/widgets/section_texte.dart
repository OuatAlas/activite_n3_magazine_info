import 'package:flutter/material.dart';

/// Widget réutilisable affichant un paragraphe descriptif.
class SectionTexte extends StatelessWidget {
  final String texte;

  const SectionTexte({super.key, required this.texte});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        texte,
        textAlign: TextAlign.justify,
        style: const TextStyle(
          fontSize: 14,
          height: 1.6,
          color: Color(0xFF333333),
        ),
      ),
    );
  }
}
