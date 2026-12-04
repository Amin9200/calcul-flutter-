# 🧮 CALCULATRICE SOA – SOAP & REST

**Développée par : Amine Ben Romdhane et Adel Mejri**

## 📌 Présentation du projet

Cette application est une calculatrice basée sur une architecture orientée services (SOA). Elle permet d'effectuer des opérations mathématiques à travers des services SOAP et REST, avec une interface utilisateur mobile développée en Flutter.

## ⚙️ Fonctionnement de l'application

L'application repose sur trois composants principaux :

- **Frontend Flutter :** fournit une interface graphique permettant à l'utilisateur de saisir des opérations, d'effectuer des calculs et de consulter les résultats.
- **Backend Spring Boot :** traite les opérations mathématiques, expose les services SOAP et REST et gère l'historique des calculs.
- **Services SOAP et REST :** permettent au frontend de communiquer avec le backend et d'exécuter les opérations.

### 🔄 Déroulement d'une opération

1. L'utilisateur saisit une opération depuis l'interface Flutter.
2. La requête est transmise au backend Spring Boot.
3. Le backend effectue le calcul demandé.
4. Le résultat est retourné à l'application.
5. L'opération peut être enregistrée dans l'historique.
6. L'utilisateur peut consulter les calculs précédents.

## 🛠️ Technologies utilisées

- Flutter / Dart
- Java
- Spring Boot
- SOAP
- REST API
- Maven
- Docker

---

# GUIDE DE LANCEMENT ET DE TEST – CALCULATRICE SOA
