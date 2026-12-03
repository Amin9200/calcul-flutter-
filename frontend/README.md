# Calculatrice SOA — Flutter

Ce frontend Flutter se connecte au backend Spring Boot fourni dans l'archive :
- SOAP : addition, soustraction, multiplication, division, puissance, racine, factorielle, sinus, cosinus.
- REST : GET/POST/DELETE `/historique`, avec le token de démonstration prévu par le backend.

## Préparation Android (une fois)
À la racine du projet, exécuter :
```bash
flutter create --platforms=android .
```
Puis dans `android/app/src/main/AndroidManifest.xml`, ajouter `android:usesCleartextTraffic="true"` dans la balise `<application>` (le manifeste modèle est dans `android-template/AndroidManifest.xml`).

## Lancement
1. Démarrer le backend Java depuis son dossier avec `mvn spring-boot:run`.
2. Démarrer un émulateur Android.
3. Dans ce dossier Flutter :
```bash
flutter pub get
flutter run
```

L'adresse `10.0.2.2:8090` permet à l'émulateur Android d'accéder au serveur `localhost:8090` du PC. Pour un téléphone réel, remplacez `10.0.2.2` par l'IP locale du PC dans `lib/services/soa_service.dart` et `lib/services/history_service.dart`.

Le backend fourni n'a pas d'API REST de calcul : les calculs sont donc appelés en SOAP et les enregistrements passent par REST. Le SDK Flutter n'était pas installé dans l'environnement de génération, donc la compilation Android doit être vérifiée sur votre PC avec `flutter doctor` puis `flutter run`.
