import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';

/// Page permettant d'ajouter un nouveau rédacteur via un formulaire validé.
/// Reçoit le contrôleur par injection de dépendance.
class AjoutRedacteurPage extends StatefulWidget {
  final RedacteurController controller;

  const AjoutRedacteurPage({super.key, required this.controller});

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  // Clé globale pour valider le formulaire
  final _formKey = GlobalKey<FormState>();

  // Contrôleurs des champs de saisie
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();

  bool _isLoading = false;

  /// Style personnalisé pour le bouton d'ajout.
  final ButtonStyle stylebouton = ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFFE91E8C),
    foregroundColor: Colors.white,
    minimumSize: const Size(double.infinity, 50),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );

  /// Appelle le contrôleur pour ajouter le rédacteur, puis affiche un message de succès.
  Future<void> _ajouterRedacteur() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (mounted) _afficherSuccesDialog();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur : ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// Affiche une boîte de dialogue confirmant l'ajout réussi.
  void _afficherSuccesDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text('Succès'),
          ],
        ),
        content: Text(
          'Le rédacteur "${_nomController.text.trim()}" a été ajouté avec succès !',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Ferme la dialog
              Navigator.pop(context); // Retour à la page précédente
            },
            child: const Text('OK', style: TextStyle(color: Color(0xFFE91E8C))),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // Libération des contrôleurs pour éviter les fuites mémoire
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un Rédacteur'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              // Champ : Nom
              TextFormField(
                controller: _nomController,
                decoration: InputDecoration(
                  labelText: 'Nom',
                  hintText: 'Entrez le nom du rédacteur',
                  prefixIcon: const Icon(Icons.person_outline, color: Color(0xFFE91E8C)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE91E8C), width: 2),
                  ),
                ),
                textCapitalization: TextCapitalization.words,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir le nom du rédacteur';
                  }
                  if (value.trim().length < 2) {
                    return 'Le nom doit contenir au moins 2 caractères';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Champ : Spécialité
              TextFormField(
                controller: _specialiteController,
                decoration: InputDecoration(
                  labelText: 'Spécialité',
                  hintText: 'Ex: Sport, Culture, Science...',
                  prefixIcon: const Icon(Icons.work_outline, color: Color(0xFFE91E8C)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE91E8C), width: 2),
                  ),
                ),
                textCapitalization: TextCapitalization.sentences,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir la spécialité du rédacteur';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 32),

              // Bouton d'ajout
              _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Color(0xFFE91E8C)),
                    )
                  : ElevatedButton.icon(
                      style: stylebouton,
                      onPressed: _ajouterRedacteur,
                      icon: const Icon(Icons.save),
                      label: const Text('Ajouter le rédacteur'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
