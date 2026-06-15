import 'package:cloud_firestore/cloud_firestore.dart';

/// Contrôleur centralisant tous les accès Firestore pour les rédacteurs.
/// Les vues appellent uniquement les méthodes de ce contrôleur —
/// aucune vue ne manipule FirebaseFirestore directement.
class RedacteurController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Stream temps-réel sur la collection 'redacteurs'.
  Stream<QuerySnapshot> get redacteursStream =>
      _firestore.collection('redacteurs').snapshots();

  /// [CREATE] Ajoute un nouveau rédacteur dans Firestore.
  Future<void> ajouterRedacteur(String nom, String specialite) async {
    try {
      await _firestore.collection('redacteurs').add({
        'nom': nom,
        'specialite': specialite,
      });
    } on FirebaseException catch (e) {
      throw Exception('Erreur lors de l\'ajout : ${e.message}');
    }
  }

  /// [UPDATE] Met à jour le nom et la spécialité d'un rédacteur existant.
  Future<void> modifierRedacteur(
      String id, String nom, String specialite) async {
    try {
      await _firestore.collection('redacteurs').doc(id).update({
        'nom': nom,
        'specialite': specialite,
      });
    } on FirebaseException catch (e) {
      throw Exception('Erreur lors de la modification : ${e.message}');
    }
  }

  /// [DELETE] Supprime le document Firestore correspondant à l'identifiant.
  Future<void> supprimerRedacteur(String id) async {
    try {
      await _firestore.collection('redacteurs').doc(id).delete();
    } on FirebaseException catch (e) {
      throw Exception('Erreur lors de la suppression : ${e.message}');
    }
  }
}
