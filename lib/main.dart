// =============================================================================
// Activité n°1 — Application d'émissions de streaming (VERSION CLASSIQUE)
// -----------------------------------------------------------------------------
// Tout le code est volontairement dans un seul fichier, comme demandé dans
// l'énoncé : MonApplication, MapremierePage, partieGrilleImage,
// IdentificationStreaming et AlbumStreaming.
// =============================================================================

import 'dart:math';

import 'package:flutter/material.dart';
// Package de grille réactive (pub.dev) : flutter pub add responsive_grid
import 'package:responsive_grid/responsive_grid.dart';

/// Point d'entrée : on lance l'application MonApplication.
void main() {
  runApp(const MonApplication());
}

// -----------------------------------------------------------------------------
// MonApplication : configure le MaterialApp (titre, thème, page d'accueil).
// -----------------------------------------------------------------------------
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vos émissions en streaming',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.amber,
      ),
      // La page d'accueil de l'application.
      home: const MapremierePage(),
    );
  }
}

// -----------------------------------------------------------------------------
// MapremierePage : page d'accueil (AppBar + grille + BottomNavigationBar).
// StatefulWidget car on mémorise l'onglet sélectionné de la barre du bas.
// -----------------------------------------------------------------------------
class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePageState();
}

class _MapremierePageState extends State<MapremierePage> {
  // Index de l'onglet actif (Accueil = 0). La navigation entre onglets
  // n'est pas implémentée, on change seulement l'onglet mis en évidence.
  int _indexSelectionne = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre d'application ambre : bouton recherche, titre, bouton liste.
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {},
        ),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.list), onPressed: () {}),
        ],
      ),
      // Corps : la grille d'émissions, centrée verticalement.
      body: const Center(child: partieGrilleImage()),
      // Barre de navigation inférieure (Accueil, Recherche, Profil).
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexSelectionne,
        onTap: (index) => setState(() => _indexSelectionne = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// partieGrilleImage : grille réactive d'émissions (ResponsiveGridList).
// Le nom en minuscule respecte l'énoncé (d'où la directive ci-dessous).
// -----------------------------------------------------------------------------
// ignore: camel_case_types
class partieGrilleImage extends StatelessWidget {
  const partieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveGridList(
      desiredItemWidth: 150, // largeur souhaitée d'un élément (pixels)
      minSpacing: 12, // espace minimal entre deux éléments
      children: [
        IdentificationStreaming(
          tagStream: 'Streaming Documentaires',
          imageStream: 'assets/images/documentaires.jpg',
          NomStream: 'Documentaires',
          ChaineRadio: 'Radio 4',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Mode',
          imageStream: 'assets/images/mode.jpg',
          NomStream: 'Tendances Mode',
          ChaineRadio: 'Radio 3',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Enquetes',
          imageStream: 'assets/images/enquetes.jpg',
          NomStream: 'Enquêtes Criminelles',
          ChaineRadio: 'Radio 2',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Foot',
          imageStream: 'assets/images/foot.jpg',
          NomStream: 'Match de Foot',
          ChaineRadio: 'Radio 5',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Meteo',
          imageStream: 'assets/images/meteo.jpg',
          NomStream: 'Streaming Météo',
          ChaineRadio: 'Radio 1',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming News',
          imageStream: 'assets/images/news.jpg',
          NomStream: 'Que des news',
          ChaineRadio: 'Radio 4',
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// IdentificationStreaming : carte réutilisable d'une émission.
// Un appui ouvre la page de détails (AlbumStreaming) avec une animation Hero.
// Les noms de paramètres (NomStream, ChaineRadio) suivent l'énoncé.
// -----------------------------------------------------------------------------
class IdentificationStreaming extends StatelessWidget {
  final String tagStream; // étiquette unique pour l'animation Hero
  final String imageStream; // chemin de l'image dans les assets
  // ignore: non_constant_identifier_names
  final String NomStream; // nom de l'émission
  // ignore: non_constant_identifier_names
  final String ChaineRadio; // nom de la chaîne radio

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    // ignore: non_constant_identifier_names
    required this.NomStream,
    // ignore: non_constant_identifier_names
    required this.ChaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    // Conteneur avec coins arrondis et ombre (effet de relief).
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        // GestureDetector : détecte l'appui et navigue vers les détails.
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AlbumStreaming(
                  tagStream: tagStream,
                  imageStream: imageStream,
                  NomStream: NomStream,
                  ChaineRadio: ChaineRadio,
                ),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image avec Hero : transition fluide vers la page de détails.
              Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  height: 110,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              // Nom de l'émission + chaîne radio.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      NomStream,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      ChaineRadio,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// AlbumStreaming : page de détails d'une émission.
// Image Hero en haut, bandeau nom/chaîne, puis liste de diffusions aléatoires
// (numéro, icône volume, date lisible et durée).
// -----------------------------------------------------------------------------
class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  // ignore: non_constant_identifier_names
  final String NomStream;
  // ignore: non_constant_identifier_names
  final String ChaineRadio;

  /// Diffusions générées une seule fois à la création de la page
  /// (elles ne changent donc pas à chaque reconstruction).
  final List<Map<String, String>> diffusions;

  AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    // ignore: non_constant_identifier_names
    required this.NomStream,
    // ignore: non_constant_identifier_names
    required this.ChaineRadio,
  }) : diffusions = _genererDiffusions(5);

  /// Génère [nombre] diffusions avec une date et une durée aléatoires,
  /// triées de la plus récente à la plus ancienne.
  static List<Map<String, String>> _genererDiffusions(int nombre) {
    final aleatoire = Random();
    final maintenant = DateTime.now();
    final liste = List.generate(nombre, (i) {
      return (
        date: maintenant.subtract(Duration(days: aleatoire.nextInt(365))),
        minutes: 20 + aleatoire.nextInt(100),
      );
    });
    liste.sort((a, b) => b.date.compareTo(a.date));
    return List.generate(liste.length, (index) {
      final diffusion = liste[index];
      final date = diffusion.date;
      final min = diffusion.minutes;
      String deux(int n) => n.toString().padLeft(2, '0');
      final duree = min >= 60 ? '${min ~/ 60} h ${deux(min % 60)}' : '$min min';
      return {
        'numero': '${index + 1}',
        'date': '${deux(date.day)}/${deux(date.month)}/${date.year}',
        'duree': duree,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // L'image passe sous l'AppBar transparente.
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Image de fond avec la même étiquette Hero que la carte.
          Hero(
            tag: tagStream,
            child: Image.asset(
              imageStream,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Bandeau violet : nom de l'émission et chaîne radio.
          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(NomStream,
                    style: const TextStyle(color: Colors.white, fontSize: 24)),
                Text(ChaineRadio,
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          // Liste des diffusions.
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              itemCount: diffusions.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final d = diffusions[index];
                return ListTile(
                  leading: IconButton(
                    icon: const Icon(Icons.volume_up),
                    onPressed: () {},
                  ),
                  title: Text('Diffusion ${d['numero']}'),
                  subtitle: Text('Date : ${d['date']}'),
                  trailing: Text(d['duree']!,
                      style: TextStyle(color: Colors.grey[700])),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
