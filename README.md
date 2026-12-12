# Émissions de streaming (version classique)

Activité 1 du cours de développement mobile. L'application affiche une grille
d'émissions. Quand on appuie sur une émission, on voit sa page de détails avec
des diffusions générées au hasard.

## Classes (dans lib/main.dart)

- `MonApplication` : point d'entrée
- `MapremierePage` : page d'accueil (barre du haut, grille, barre du bas)
- `partieGrilleImage` : la grille, avec le package `responsive_grid`
- `IdentificationStreaming` : la carte d'une émission
- `AlbumStreaming` : la page de détails

## Lancer l'application

```
flutter pub get
flutter run
```

## Tester

```
flutter test
```

À la main : vérifier que les 6 émissions s'affichent, appuyer sur une carte
(l'image doit glisser vers la page de détails), puis revenir avec la flèche.

## Images

Les photos viennent de Wikimedia Commons (licence CC0 ou domaine public).
