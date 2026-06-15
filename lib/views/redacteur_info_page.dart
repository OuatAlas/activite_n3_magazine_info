import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import 'modifier_redacteur_page.dart';
import 'supprimer_redacteur_page.dart';

/// Page affichant la liste des rédacteurs en temps réel via StreamBuilder.
/// Reçoit le contrôleur par injection — ne touche jamais Firestore directement.
class RedacteurInfoPage extends StatelessWidget {
  final RedacteurController controller;

  const RedacteurInfoPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations des Rédacteurs'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: controller.redacteursStream,
        builder: (context, snapshot) {
          // Indicateur de chargement
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFE91E8C)),
            );
          }

          // Erreur Firestore
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    'Erreur : ${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                ],
              ),
            );
          }

          // Collection vide
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_outline, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Aucun rédacteur trouvé.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Utilisez le menu pour en ajouter un.',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // Conversion des documents en objets Redacteur
          final redacteurs = snapshot.data!.docs
              .map((doc) => Redacteur.fromFirestore(doc))
              .toList();

          return Column(
            children: [
              // Compteur
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                color: const Color(0xFFE91E8C).withOpacity(0.08),
                child: Text(
                  '${redacteurs.length} rédacteur(s) enregistré(s)',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFFE91E8C),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // Liste des rédacteurs
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  itemCount: redacteurs.length,
                  itemBuilder: (context, index) {
                    final redacteur = redacteurs[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFFE91E8C).withOpacity(0.15),
                          child: const Icon(Icons.person, color: Color(0xFFE91E8C)),
                        ),
                        title: Text(
                          redacteur.nom,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        subtitle: Text(
                          redacteur.specialite,
                          style: TextStyle(color: Colors.grey[600], fontSize: 13),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Icône Modifier
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.orange),
                              tooltip: 'Modifier',
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ModifierRedacteurPage(
                                      redacteur: redacteur,
                                      controller: controller,
                                    ),
                                  ),
                                );
                              },
                            ),
                            // Icône Supprimer
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              tooltip: 'Supprimer',
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => SupprimerRedacteurPage(
                                      redacteur: redacteur,
                                      controller: controller,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFE91E8C),
        foregroundColor: Colors.white,
        tooltip: 'Ajouter un rédacteur',
        onPressed: () {
          // Navigue vers la page d'ajout en conservant le même contrôleur
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => RedacteurInfoPage(controller: controller),
            ),
          );
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
