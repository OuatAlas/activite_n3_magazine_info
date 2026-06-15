import 'package:cloud_firestore/cloud_firestore.dart';

/// Modèle représentant un rédacteur du magazine.
/// Cette classe n'a aucune dépendance sur l'interface utilisateur.
class Redacteur {
  final String id;
  final String nom;
  final String specialite;

  Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  /// Constructeur factory : crée un Redacteur depuis un document Firestore.
  factory Redacteur.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Redacteur(
      id: doc.id,
      nom: data['nom'] ?? '',
      specialite: data['specialite'] ?? '',
    );
  }

  /// Convertit l'objet en Map pour l'envoi vers Firestore.
  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'specialite': specialite,
    };
  }

  @override
  String toString() => 'Redacteur(id: $id, nom: $nom, specialite: $specialite)';
}
