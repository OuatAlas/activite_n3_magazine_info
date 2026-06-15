import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../widgets/section_titre.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

/// Page d'accueil de l'application Magazine Infos.
/// Instancie le RedacteurController et le partage par injection de dépendance.
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    // Instanciation unique du contrôleur partagé avec les pages filles
    final RedacteurController controller = RedacteurController();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Magazine Infos',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFE91E8C)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Icon(Icons.menu_book, color: Colors.white, size: 40),
                  const SizedBox(height: 8),
                  const Text(
                    'Magazine Infos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Gestion des rédacteurs',
                    style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add, color: Color(0xFFE91E8C)),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AjoutRedacteurPage(controller: controller),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.people, color: Color(0xFFE91E8C)),
              title: const Text('Informations des Rédacteurs'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RedacteurInfoPage(controller: controller),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bannière d'image de couverture
            Container(
              width: double.infinity,
              height: 200,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE91E8C), Color(0xFF7B1FA2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Opacity(
                    opacity: 0.15,
                    child: GridView.count(
                      crossAxisCount: 6,
                      physics: const NeverScrollableScrollPhysics(),
                      children: List.generate(
                        36,
                        (_) => const Icon(Icons.article, color: Colors.white, size: 30),
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.menu_book, color: Colors.white, size: 60),
                      const SizedBox(height: 8),
                      Text(
                        'MAGAZINE INFOS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                          shadows: [
                            Shadow(color: Colors.black26, blurRadius: 4),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            const SectionTitre(
              titre: 'Bienvenue au Magazine Infos',
              sousTitre: 'Votre magazine numérique, votre source d\'inspiration',
            ),

            const SectionTexte(
              texte:
                  'Magazine Infos est bien plus qu\'un simple magazine d\'informations. '
                  'C\'est votre passerelle vers le monde, une source inestimable de '
                  'connaissances et d\'actualités soigneusement sélectionnées pour vous '
                  'éclairer sur les enjeux mondiaux, la culture, la science, et même '
                  'le divertissement.',
            ),

            const SectionIcone(),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                'Nos rubriques',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ),

            const SectionService(),

            const SizedBox(height: 20),

            // Raccourcis vers les fonctionnalités rédacteurs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.person_add),
                      label: const Text('Ajouter'),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AjoutRedacteurPage(controller: controller),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.people, color: Color(0xFFE91E8C)),
                      label: const Text(
                        'Rédacteurs',
                        style: TextStyle(color: Color(0xFFE91E8C)),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFE91E8C)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RedacteurInfoPage(controller: controller),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
