# TP2 - Développement Mobile avec Flutter

Ce dépôt contient les travaux réalisés pour le TP2 du module IoT & Mobile. Il est composé de trois exercices explorant la gestion d'état (Provider, BLoC) et l'intégration d'API REST.

## Auteurs
**Binôme :** Wail Kouicem & Malek Amine

## Structure du Projet

Le dépôt est organisé en trois projets Flutter distincts :

1.  **`q1-provider`** : Application Quiz utilisant `Provider`.
2.  **`q2-bloc`** : Application Quiz utilisant `BLoC`.
3.  **`exo2`** : Application Météo utilisant l'API OpenWeatherMap.

---

## Exercice 1 : Quiz avec Provider (`q1-provider`)

Une application de quiz interactive refactorisée pour utiliser le package `provider` pour la gestion d'état.

### Fonctionnalités
-   Architecture MVVM.
-   Gestion du score et de la progression.
-   Support des images pour chaque question.
-   Feedback visuel immédiat (SnackBar).

### Installation et Exécution
```bash
cd q1-provider
flutter pub get
flutter run
```

---

## Exercice 2 : Quiz avec BLoC (`q2-bloc`)

La même application de quiz, mais implémentée avec le pattern BLoC (Business Logic Component) pour une séparation stricte entre la logique métier et l'interface.

### Fonctionnalités
-   Architecture basée sur les événements et les états (`flutter_bloc`).
-   Mêmes fonctionnalités que la version Provider.

### Installation et Exécution
```bash
cd q2-bloc
flutter pub get
flutter run
```

---

## Exercice 3 : Application Météo (`exo2`)

Une application météo moderne permettant de consulter les conditions actuelles et les prévisions pour n'importe quelle ville.

### Fonctionnalités
-   Recherche de ville.
-   Affichage de la météo actuelle (Température, Description, Humidité, Vent).
-   Prévisions météorologiques.
-   Interface utilisateur animée avec dégradés.
-   Utilisation de l'API OpenWeatherMap.

### Installation et Exécution
> [!IMPORTANT]
> Avant de lancer l'application, vous devez ajouter votre clé API OpenWeatherMap.
> Ouvrez le fichier `lib/services/weather_service.dart` et remplacez `'API_KEY'` par votre propre clé.

```bash
cd exo2
flutter pub get
flutter run
```

---

