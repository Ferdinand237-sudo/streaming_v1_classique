# Activité 1 — Version 1 : émissions de streaming (version classique)

Application Flutter qui affiche une grille réactive d'émissions de streaming. Un appui sur une émission ouvre sa page de détail avec une animation Hero, un bandeau (nom + chaîne) et 5 diffusions aléatoires (icône volume, date, durée).

Tout le code est dans `lib/main.dart`, organisé selon les classes demandées :

| Classe | Rôle |
|---|---|
| `MonApplication` | `StatelessWidget` lancé par `main()`, crée le `MaterialApp` (titre, thème, page d'accueil) |
| `MapremierePage` | `StatefulWidget` : AppBar ambre (recherche, titre, liste), grille au centre, `BottomNavigationBar` (Accueil, Recherche, Profil) |
| `partieGrilleImage` | `ResponsiveGridList` (`desiredItemWidth`, `minSpacing`, `children`) de 6 émissions |
| `IdentificationStreaming` | carte réutilisable : `Container` avec ombre, `ClipRRect`, `GestureDetector` + `Navigator.push`, image dans un `Hero` |
| `AlbumStreaming` | page de détail : image Hero, bandeau violet, liste de diffusions aléatoires lisibles |

## Exécuter

```bash
git clone https://github.com/Ferdinand237-sudo/streaming_v1_classique.git
cd streaming_v1_classique
flutter pub get
flutter run
```

## Tester

```bash
flutter test
```

Le test vérifie que l'accueil s'affiche et qu'un appui sur « Match de Foot » ouvre la page de détail avec 5 diffusions.

Les images de `assets/images/` sont des images d'exemple ; remplacez-les par vos propres photos en gardant les mêmes noms.

## GitHub Actions

À chaque push ou pull request vers `main` ou `master`, GitHub Actions installe les dépendances, analyse le code, lance les tests et compile l'APK Android en mode debug. L'APK est disponible dans les artefacts du workflow sous `streaming-v1-classique-debug-apk`. Le workflow peut aussi être lancé manuellement depuis l'onglet Actions.
