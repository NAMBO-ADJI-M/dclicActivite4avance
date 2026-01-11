# Application Météo D-CLIC 🌦️

Une application Flutter moderne et élégante pour consulter la météo en temps réel, développée dans le cadre de l'Activité 4 (Niveau Approfondi).

## 🚀 Fonctionnalités

*   **Recherche par ville** : Obtenez les prévisions instantanées en saisissant simplement le nom d'une ville.
*   **Données complètes** : Affichage de la température, de la description météo (en français), de l'humidité, de la vitesse du vent et de la température maximale.
*   **Design Moderne** : 
    *   Interface "Glassmorphism" (effet de verre translucide).
    *   Arrière-plan avec dégradé dynamique.
    *   Animations fluides lors du chargement et de l'affichage des données.
    *   Icônes météo officielles d'OpenWeather.
*   **Architecture Modulaire** : Code organisé proprement en modèles, services et widgets.

## 🛠️ Structure du Projet

```text
lib/
├── models/
│   └── weather_model.dart       # Structure des données (WeatherData)
├── services/
│   └── weather_service.dart     # Logique des appels API HTTP
├── widgets/
│   └── weather_card.dart        # Composant UI pour l'affichage météo
└── main.dart                    # Point d'entrée et gestion d'état
```

## 📦 Dépendances

L'application utilise :
*   `http`: Pour effectuer les requêtes vers l'API OpenWeather.
*   `dart:convert`: Pour le décodage des données JSON.

## ⚙️ Configuration

1.  **API Key** : L'application utilise l'API OpenWeatherMap. Une clé API est déjà intégrée dans `lib/main.dart` pour le test, mais vous pouvez la remplacer par la vôtre.
2.  **Installation** :
    ```bash
    flutter pub get
    ```
3.  **Lancement** :
    ```bash
    flutter run
    ```

## 📝 Objectifs Pédagogiques

Cette activité permet de maîtriser :
*   La consommation d'une API REST externe.
*   La gestion d'état asynchrone (`Future`, `async/await`, `setState`).
*   La désérialisation JSON en objets Dart.
*   La création d'interfaces utilisateur avancées avec Flutter (Gradients, Cards, AnimatedSwitcher).
