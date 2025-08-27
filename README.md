# Application Compte à Rebours pour Événements

Une application Flutter permettant de créer et de suivre des comptes à rebours pour vos événements importants.

## 📱 Fonctionnalités

- ✅ Création d'événements personnalisés avec titre, description et date
- ✅ Choix de couleur pour personnaliser chaque événement
- ✅ Compte à rebours en temps réel (jours, heures, minutes, secondes)
- ✅ Sauvegarde persistante des événements
- ✅ Interface utilisateur intuitive et moderne
- ✅ Page "À Propos" avec informations détaillées
- ✅ Support multi-plateforme (iOS, Android)

## 🚀 Installation

### Prérequis

- Flutter SDK (version 3.35.1 ou supérieure)
- Dart SDK (version 3.9.0 ou supérieure)
- Un émulateur ou appareil physique

### Étapes d'installation

1. **Cloner le projet**
   ```bash
   git clone <url-du-projet>
   cd countdown_app
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Lancer l'application**
   ```bash
   flutter run
   ```

## 📦 Dépendances

Le projet utilise les packages Flutter suivants :

- `shared_preferences:` - Pour la sauvegarde locale des données
- `url_launcher:` - Pour ouvrir des liens externes
- `package_info_plus` - Pour récupérer les informations de l'application
- `flutter_launcher_icons` - Pour automatiser la création et l’intégration des icônes de lancement pour Android et iOS.
- `flutter_native_splash` - Pour gérer l’écran de démarrage (splash screen) de ton app

## 🏗️ Structure du projet

```
lib/
├── main.dart                 # Point d'entrée de l'application
├── screens/
│   ├── home_screen.dart     # Écran principal avec liste des événements
│   ├── add_event_screen.dart # Écran de création d'événement
│   └── about_screen.dart    # Écran À Propos
├── models/
│   └── event.dart           # Modèle de données Event
├── widgets/
│   └── countdown_card.dart  # Widget d'affichage du compte à rebours
└── utils/
    └── date_utils.dart      # Utilitaires de manipulation de dates
```

## 🎨 Utilisation

### Créer un événement

1. Appuyez sur le bouton ➕ en bas à droite
2. Renseignez le titre de l'événement (obligatoire)
3. Ajoutez une description optionnelle
4. Sélectionnez la date et l'heure de l'événement
5. Choisissez une couleur pour personnaliser l'événement
6. Appuyez sur "Créer l'événement"

### Consulter les événements

- La liste des événements s'affiche sur l'écran principal
- Chaque événement montre le temps restant en temps réel
- Les événements sont triés par date

### Supprimer un événement

- Appuyez sur l'icône 🗑️ sur la carte de l'événement
- Confirmez la suppression

### Informations de l'application

- Appuyez sur le menu ⋮ dans l'AppBar
- Sélectionnez "À Propos"
- Consultez les informations sur l'application et le développeur

## 🔧 Configuration

### Android

Assurez-vous que le `android/app/build.gradle` contient :

```gradle
defaultConfig {
    applicationId "com.example.countdown_app"
    minSdkVersion 21
    targetSdkVersion 33
    versionCode 1
    versionName "1.0.0"
}
```

### iOS

Vérifiez que `ios/Runner/Info.plist` contient :

```xml
<key>CFBundleShortVersionString</key>
<string>1.0.0</string>
<key>CFBundleVersion</key>
<string>1</string>
```



## 🚀 Build et déploiement

### Build Android

```bash
flutter build apk --release
```

### Build iOS

```bash
flutter build ios --release
```

## 🤝 Contribution

Les contributions sont les bienvenues ! Pour contribuer :

1. Fork le projet
2. Créez votre branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrez une Pull Request

## 📝 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 📞 Support

Pour toute question ou problème :

- 📧 Email : support@example.com
- 🐛 Issues : [Ouvrir un ticket](https://github.com/christer77/tikatime/issues)
- 💬 Discussions : [Forum de discussion](https://github.com/christer77/tikatime/discussions)

## 🙏 Remerciements

- L'équipe Flutter pour le framework exceptionnel
- La communauté Dart pour le support
- Les contributeurs des packages utilisés

---

**Développé avec ❤️ en Flutter/Dart**