import 'package:flutter/material.dart';

// ============================================================
// POINT D'ENTREE DE L'APPLICATION
// ============================================================
void main() {
  runApp(const MonAppli());
}

// ============================================================
// WIDGET RACINE : configuration generale de l'application
// ============================================================
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false, // cache la banniere DEBUG
      home: const PageAccueil(),
    );
  }
}

// ============================================================
// ECRAN D'ACCUEIL : assemble toutes les parties de l'interface
// ============================================================
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ---- Barre du haut ----
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),

      // ---- Contenu principal : assemble toutes les classes ----
      body: const Column(
        children: [
          Image(
            image: AssetImage('assets/images/magazineInfos.jpg'),
            width: double.infinity,
            height: 200,
          ),
          PartieTitre(),
          PartieTexte(),
          PartieIcone(),
          PartieRubrique(),
        ],
      ),

      // ---- Bouton flottant ----
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        onPressed: () {
          const Text('Tu as cliqué dessus');
        },
        child: const Text('Click'),
      ),
    );
  }
}

// ============================================================
// CLASSE PartieTitre
// Affiche le titre principal et le sous-titre du magazine
// ============================================================
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Bienvenue au Magazine Infos',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(
            'Votre magazine numérique, votre source d\'inspiration',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CLASSE PartieTexte
// Affiche un paragraphe descriptif presentant le magazine
// ============================================================
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: const Text(
        'Magazine Infos est bien plus qu\'un simple magazine '
        'd\'informations. C\'est votre passerelle vers le monde, une '
        'source inestimable de connaissances et d\'actualités '
        'soigneusement sélectionnées pour vous éclairer sur les '
        'enjeux mondiaux, la culture, la science, la, et même le '
        'divertissement (le jeux).',
        style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.4),
      ),
    );
  }
}

// ============================================================
// CLASSE PartieIcone
// Affiche 3 actions : telephone, mail et partage
// ============================================================
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // ---- Bloc 1 : TEL ----
          Column(
            children: const [
              Icon(Icons.phone, color: Colors.pink),
              SizedBox(height: 5),
              Text(
                'TEL',
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          // ---- Bloc 2 : MAIL ----
          Column(
            children: const [
              Icon(Icons.mail, color: Colors.pink),
              SizedBox(height: 5),
              Text(
                'MAIL',
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          // ---- Bloc 3 : PARTAGE ----
          Column(
            children: const [
              Icon(Icons.share, color: Colors.pink),
              SizedBox(height: 5),
              Text(
                'PARTAGE',
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CLASSE PartieRubrique
// Affiche 2 images cote a cote pour illustrer des rubriques
// ============================================================
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // ---- Image 1 : Presse ----
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/presse.png',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),

          // ---- Image 2 : Mode ----
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/mode.jpg',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
