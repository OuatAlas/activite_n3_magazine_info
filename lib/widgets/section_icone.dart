import 'package:flutter/material.dart';

/// Widget réutilisable affichant des icônes d'action avec étiquettes (Tel, Mail, Partage).
class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  @override
  Widget build(BuildContext context) {
    final icones = [
      {'icon': Icons.phone, 'label': 'TEL'},
      {'icon': Icons.email, 'label': 'MAIL'},
      {'icon': Icons.share, 'label': 'PARTAGE'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: icones.map((item) {
          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE91E8C).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item['icon'] as IconData,
                  color: const Color(0xFFE91E8C),
                  size: 26,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item['label'] as String,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF555555),
                  letterSpacing: 1,
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
