// Les noms NomStream, ChaineRadio, partieGrilleImage... viennent de l'énoncé.
// L'énoncé demande aussi flutter/material.dart (déprécié sur les Flutter récents)
// ignore_for_file: non_constant_identifier_names, camel_case_types, deprecated_member_use

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

void main() {
  runApp(const MonApplication());
}

// Point d'entrée de l'application
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Émissions en streaming',
      home: MapremierePage(),
    );
  }
}

// La page d'accueil
class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePageState();
}

class _MapremierePageState extends State<MapremierePage> {
  // icône sélectionnée dans la barre du bas
  int indexChoisi = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {}, // pas demandé pour le moment
        ),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.list), onPressed: () {}),
        ],
      ),
      body: const Center(child: partieGrilleImage()),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexChoisi,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          // on change seulement l'icône active, pas de page pour l'instant
          setState(() {
            indexChoisi = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// La grille avec toutes les émissions
class partieGrilleImage extends StatelessWidget {
  const partieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 150,
      minSpacing: 10,
      shrinkWrap: true, // pour que la grille reste centrée
      children: const [
        IdentificationStreaming(
          tagStream: 'documentaires',
          imageStream: 'assets/images/documentaires.jpg',
          NomStream: 'Documentaires',
          ChaineRadio: 'Radio 4',
        ),
        IdentificationStreaming(
          tagStream: 'mode',
          imageStream: 'assets/images/mode.jpg',
          NomStream: 'Tendances Mode',
          ChaineRadio: 'Radio 3',
        ),
        IdentificationStreaming(
          tagStream: 'enquetes',
          imageStream: 'assets/images/enquetes.jpg',
          NomStream: 'Enquêtes Criminelles',
          ChaineRadio: 'Radio 2',
        ),
        IdentificationStreaming(
          tagStream: 'foot',
          imageStream: 'assets/images/foot.jpg',
          NomStream: 'Match de Foot',
          ChaineRadio: 'Radio 5',
        ),
        IdentificationStreaming(
          tagStream: 'meteo',
          imageStream: 'assets/images/meteo.jpg',
          NomStream: 'Streaming Météo',
          ChaineRadio: 'Radio 1',
        ),
        IdentificationStreaming(
          tagStream: 'news',
          imageStream: 'assets/images/news.jpg',
          NomStream: 'Que des news',
          ChaineRadio: 'Radio 4',
        ),
      ],
    );
  }
}

// Une carte de la grille (widget réutilisable)
class IdentificationStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String NomStream;
  final String ChaineRadio;

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // forme de la carte avec une ombre
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0, 2)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: GestureDetector(
          onTap: () {
            // ouverture de la page de détails
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AlbumStreaming(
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
              Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      NomStream,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      ChaineRadio,
                      style: const TextStyle(color: Colors.grey),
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

// La page de détails d'une émission
class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String NomStream;
  final String ChaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  // crée 5 diffusions avec une date et une durée au hasard
  List<Map<String, String>> creerDiffusions() {
    final hasard = Random();
    final numeros = [1, 2, 3, 4, 5];
    numeros.shuffle();

    final diffusions = <Map<String, String>>[];
    for (final numero in numeros) {
      final mois = hasard.nextInt(12) + 1;
      final jour = hasard.nextInt(28) + 1; // 28 pour éviter le 30 février
      final duree = hasard.nextInt(46) + 15; // entre 15 et 60 minutes
      final jourTexte = jour.toString().padLeft(2, '0');

      diffusions.add({
        'nom': 'Diffusion $numero',
        'date': '2023-$mois-$jourTexte',
        'duree': '$duree min',
      });
    }
    return diffusions;
  }

  @override
  Widget build(BuildContext context) {
    final diffusions = creerDiffusions();

    return Scaffold(
      // l'image passe derrière la barre du haut
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black38,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Hero(
            tag: tagStream,
            child: Image.asset(
              imageStream,
              height: 340,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // le bandeau violet avec le nom et la radio
          Container(
            color: Colors.deepPurple[700],
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  NomStream,
                  style: const TextStyle(fontSize: 24, color: Colors.white),
                ),
                Text(
                  ChaineRadio,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          // une ligne par diffusion
          for (final diffusion in diffusions)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              // Wrap passe à la ligne si l'écran est trop petit
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text('${diffusion['nom']} - '),
                  const Icon(Icons.volume_up),
                  Text('  Date: ${diffusion['date']} (${diffusion['duree']})'),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
