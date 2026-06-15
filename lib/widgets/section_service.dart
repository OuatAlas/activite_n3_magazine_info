import 'package:flutter/material.dart';

/// Widget réutilisable affichant les rubriques/services du magazine sous forme de cartes colorées.
class SectionService extends StatelessWidget {
  const SectionService({super.key});

  @override
  Widget build(BuildContext context) {
    final rubriques = [
      {'titre': 'Actualités', 'icone': Icons.newspaper, 'couleur': const Color(0xFF1565C0)},
      {'titre': 'Culture', 'icone': Icons.theater_comedy, 'couleur': const Color(0xFF6A1B9A)},
      {'titre': 'Science', 'icone': Icons.science, 'couleur': const Color(0xFF00695C)},
      {'titre': 'Sport', 'icone': Icons.sports_soccer, 'couleur': const Color(0xFFE65100)},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.2,
        children: rubriques.map((r) {
          return Container(
            decoration: BoxDecoration(
              color: (r['couleur'] as Color).withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: (r['couleur'] as Color).withOpacity(0.3),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(r['icone'] as IconData, color: r['couleur'] as Color, size: 22),
                const SizedBox(width: 8),
                Text(
                  r['titre'] as String,
                  style: TextStyle(
                    color: r['couleur'] as Color,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
