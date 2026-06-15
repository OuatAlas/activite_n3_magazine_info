import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';

/// Page de confirmation avant suppression d'un rédacteur.
/// La suppression effective passe toujours par le contrôleur.
class SupprimerRedacteurPage extends StatelessWidget {
  final Redacteur redacteur;
  final RedacteurController controller;

  const SupprimerRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  /// Lance la suppression via le contrôleur puis affiche un dialog de confirmation.
  Future<void> _supprimerEtConfirmer(BuildContext context) async {
    try {
      await controller.supprimerRedacteur(redacteur.id);
      if (context.mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: const Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green),
                SizedBox(width: 8),
                Text('Suppression réussie'),
              ],
            ),
            content: Text(
              'Le rédacteur "${redacteur.nom}" a été supprimé.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Ferme la dialog
                  Navigator.pop(context); // Retour à la liste
                },
                child: const Text('OK', style: TextStyle(color: Color(0xFFE91E8C))),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur : ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Style personnalisé pour le bouton de suppression
    final ButtonStyle styleSupprimer = ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
      minimumSize: const Size(double.infinity, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Supprimer le Rédacteur'),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icône d'avertissement
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.warning_amber_rounded,
                  color: Colors.red, size: 60),
            ),

            const SizedBox(height: 24),

            // Message de confirmation
            Text(
              'Voulez-vous vraiment supprimer le rédacteur "${redacteur.nom}" ?',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 8),

            // Détails du rédacteur
            Text(
              'Spécialité : ${redacteur.specialite}',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),

            const SizedBox(height: 12),

            const Text(
              'Cette action est irréversible.',
              style: TextStyle(fontSize: 13, color: Colors.red),
            ),

            const SizedBox(height: 36),

            // Bouton de suppression
            ElevatedButton.icon(
              style: styleSupprimer,
              onPressed: () => _supprimerEtConfirmer(context),
              icon: const Icon(Icons.delete_forever),
              label: const Text('Supprimer le rédacteur'),
            ),

            const SizedBox(height: 14),

            // Bouton Annuler
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                side: const BorderSide(color: Colors.grey),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Annuler',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
