# GUIDE DE LANCEMENT ET DE TEST – CALCULATRICE SOA

**Développée par Amine Ben Romdhane et Adel Mejri**
Ce guide explique comment installer et lancer le projet sur le PC de ton binôme, puis comment tester les services SOAP et REST avec Postman.

---

## Fonctionnement de l’application

L’utilisateur effectue ses opérations depuis l’interface Flutter. Les demandes sont transmises au backend Spring Boot, qui réalise les calculs et expose les fonctionnalités via des services SOAP et REST. Les résultats sont renvoyés à l’application et les opérations peuvent être enregistrées puis consultées dans l’historique, géré côté backend et sauvegardé dans `data/history.json`.

---


---

# 1. TECHNOLOGIES ET PRÉREQUIS

Sur le PC de ton binôme, installer :

- Java JDK 17
- Maven 3.9 ou compatible
- Flutter SDK (pour lancer l'application mobile)
- Android Studio et un émulateur Android, ou un téléphone Android
- Postman
- Git (pour récupérer le projet)

Vérifier les installations dans PowerShell :

```powershell
java -version
mvn -version
flutter --version
adb devices
```

Les commandes Flutter et ADB sont nécessaires uniquement pour l'application mobile.

---

# 2. RÉCUPÉRER LE PROJET BACKEND

Dépôt GitHub backend :

https://github.com/Amin9200/calculatrice-soa

Dans PowerShell :

```powershell
cd $env:USERPROFILE\Desktop
git clone https://github.com/Amin9200/calculatrice-soa.git
cd calculatrice-soa
```

Si le dépôt ne contient pas la dernière version du projet, transférer directement le dossier backend depuis le PC d'origine.

---

# 3. LANCER LE BACKEND SPRING BOOT

Dans PowerShell, depuis le dossier contenant `pom.xml` :

```powershell
mvn spring-boot:run
```

Garder cette fenêtre ouverte pendant toute l'utilisation de l'application.

Le backend fonctionne normalement sur le port :

```text
8090
```

Pour vérifier le service SOAP, ouvrir dans le navigateur :

```text
http://localhost:8090/soap/CalculatriceService?wsdl
```

Pour vérifier l'API REST :

```text
http://localhost:8090/historique
```

L'historique est sauvegardé dans :

```text
data/history.json
```

Ne pas supprimer ce fichier si l'on souhaite conserver les calculs enregistrés.

---

# 4. RÉCUPÉRER ET LANCER L'APPLICATION FLUTTER

Le dossier Flutter utilisé pendant le développement est :

```text
calculatrice-soa-flutter
```

Transférer le dossier complet au binôme ou lui fournir le dépôt Git correspondant s'il a été publié.

Dans PowerShell, ouvrir le dossier Flutter et exécuter :

```powershell
flutter clean
flutter pub get
flutter devices
flutter run
```

## IMPORTANT : CONFIGURATION DE L'ADRESSE DU BACKEND

L'adresse dépend de l'appareil qui exécute Flutter.

**A. Émulateur Android sur le même PC que Spring Boot :**

```text
http://10.0.2.2:8090
```

**B. Téléphone Android physique connecté au même Wi-Fi que le PC serveur :**

```text
http://ADRESSE_IP_DU_PC_SERVEUR:8090
```

**C. Application Flutter lancée directement sur Windows :**

```text
http://localhost:8090
```

Attention : si l'application mobile est sur un autre appareil, `localhost` désigne cet appareil et non le PC serveur.

---

# 5. CONNECTER DEUX PC SUR LE MÊME RÉSEAU

Si ton binôme souhaite lancer l'application depuis son PC alors que le backend fonctionne sur ton PC, les deux ordinateurs doivent être connectés au même réseau local (Wi-Fi ou Ethernet).

## Étape 1 : trouver l'adresse IP du PC serveur

Sur ton PC, ouvrir PowerShell :

```powershell
ipconfig
```

Repérer l'adresse IPv4 de la carte Wi-Fi ou Ethernet.

Exemple fictif :

```text
192.168.1.25
```

Utiliser l'adresse réellement affichée sur ton PC.

## Étape 2 : autoriser la connexion

Sur le PC serveur :

- Vérifier que Spring Boot fonctionne.
- Si Windows Defender Firewall bloque la connexion, autoriser Java/Maven ou créer une règle entrante TCP pour le port 8090 sur le réseau privé.
- Ne pas désactiver complètement le pare-feu.
- Ne pas exposer le port directement sur Internet.

## Étape 3 : tester depuis le PC du binôme

Dans son navigateur, ouvrir :

```text
http://192.168.1.25:8090/soap/CalculatriceService?wsdl
```

Remplacer l'adresse fictive par l'adresse IP réelle du PC serveur.

Si le document WSDL apparaît, la connexion fonctionne.

---

# 6. CONFIGURATION POSTMAN – REST

Base URL sur le PC serveur :

```text
http://localhost:8090
```

Depuis le PC du binôme, remplacer `localhost` par l'adresse IP du PC serveur.

Le contrôleur utilise le token suivant pour POST et DELETE :

```text
Bearer calc-demo-token
```

## A. Récupérer l'historique

Méthode :

```text
GET
```

URL :

```text
http://localhost:8090/historique
```

Aucun body ni token n'est requis par le contrôleur fourni.

Cliquer sur **Send**.

Résultat attendu : une liste JSON contenant les calculs enregistrés.

## B. Ajouter un calcul

Méthode :

```text
POST
```

URL :

```text
http://localhost:8090/historique
```

Dans Headers :

| Key | Value |
|---|---|
| Content-Type | application/json |
| Authorization | Bearer calc-demo-token |

Dans Body → raw → JSON, coller :

```json
{
  "expression": "25 + 15",
  "result": "40"
}
```

Cliquer sur **Send**.

Résultat attendu : un objet JSON contenant :

- id
- expression
- result
- createdAt

L'identifiant et la date sont générés automatiquement.

## C. Supprimer un calcul par son identifiant

Méthode :

```text
DELETE
```

URL :

```text
http://localhost:8090/historique/6
```

Remplacer `6` par l'identifiant réel du calcul à supprimer.

Header :

```text
Authorization: Bearer calc-demo-token
```

Résultat attendu :

```json
{
  "message": "Calcul supprimé"
}
```

## D. Supprimer tout l'historique

Méthode :

```text
DELETE
```

URL :

```text
http://localhost:8090/historique
```

Header :

```text
Authorization: Bearer calc-demo-token
```

ATTENTION : cette requête supprime tous les calculs enregistrés.

Résultat attendu :

```json
{
  "message": "Historique supprimé"
}
```

---

# 7. CONFIGURATION POSTMAN – SOAP

Endpoint SOAP :

```text
http://localhost:8090/soap/CalculatriceService
```

WSDL :

```text
http://localhost:8090/soap/CalculatriceService?wsdl
```

Depuis un autre PC, remplacer `localhost` par l'adresse IP du PC serveur.

Dans Postman :

1. Choisir la méthode POST.
2. Mettre l'URL de l'endpoint SOAP.
3. Aller dans Body.
4. Choisir raw puis XML.
5. Ajouter le Header :

```text
Content-Type: text/xml; charset=utf-8
```

## Exemple : tester l'addition

Coller le XML suivant :

```xml
<?xml version="1.0" encoding="UTF-8"?>
<soapenv:Envelope
    xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/">
    <soapenv:Header/>
    <soapenv:Body>
        <ns2:addition xmlns:ns2="http://soap.calculator.soa.tn/">
            <arg0>25</arg0>
            <arg1>15</arg1>
        </ns2:addition>
    </soapenv:Body>
</soapenv:Envelope>
```

Cliquer sur **Send**.

Résultat attendu :

```text
40
```

IMPORTANT : pendant les tests, le service a indiqué qu'il attendait `arg0` et `arg1`, et non `a` et `b`.

## Exemples de valeurs pour les autres opérations

| Opération | Paramètres | Résultat attendu |
|---|---|---|
| Addition | 25 et 15 | 40 |
| Soustraction | 25 et 15 | 10 |
| Multiplication | 6 et 7 | 42 |
| Division | 20 et 4 | 5 |
| Puissance | 2 et 3 | 8 |
| Racine | 25 | 5 |
| Factorielle | 5 | 120 |
| Sinus | 30 degrés | 0.5 |
| Cosinus | 60 degrés | 0.5 |

Pour chaque opération, consulter le WSDL pour connaître les noms exacts des éléments XML attendus et la structure de la requête.

Le token REST n'est pas demandé par le contrôleur SOAP présenté dans le projet.

---

# 8. IMPORTER LE WSDL DANS SOAPUI

1. Démarrer le backend Spring Boot.
2. Ouvrir SoapUI.
3. Cliquer sur File → New SOAP Project.
4. Nom du projet :

```text
CalculatriceSOA
```

5. Dans Initial WSDL, saisir :

```text
http://localhost:8090/soap/CalculatriceService?wsdl
```

6. Cliquer sur OK.
7. SoapUI récupère automatiquement les opérations décrites dans le WSDL.
8. Ouvrir une opération.
9. Compléter les paramètres XML.
10. Cliquer sur la flèche verte Submit Request.

Depuis un autre PC, remplacer localhost par l'adresse IP du PC serveur.

---

# 9. ORDRE DE DÉMARRAGE POUR UNE DÉMONSTRATION

## Sur le PC serveur

1. Ouvrir le dossier backend.
2. Ouvrir PowerShell.
3. Exécuter :

```powershell
mvn spring-boot:run
```

4. Garder le terminal ouvert.
5. Vérifier que le WSDL est accessible.

## Sur le PC client ou le téléphone

1. Se connecter au même réseau local.
2. Configurer l'adresse du backend avec l'IP du PC serveur.
3. Lancer l'application Flutter ou ouvrir Postman/SoapUI.
4. Effectuer les tests.

---

# 10. DÉPANNAGE RAPIDE

**Erreur : Connection refused**

Causes possibles :
- Le backend n'est pas démarré.
- Le port 8090 est incorrect.
- Le pare-feu bloque la connexion.

**Erreur : WSDL inaccessible depuis l'autre PC**

Vérifier :
- Que les deux appareils sont sur le même réseau.
- Que l'adresse IP du PC serveur est correcte.
- Que le port 8090 est autorisé dans le pare-feu.

**Erreur réseau dans Flutter**

Vérifier l'adresse :
- Émulateur Android sur le PC serveur : `10.0.2.2`.
- Téléphone ou autre PC : adresse IP du PC serveur.
- Flutter Windows sur le PC serveur : `localhost`.

**Erreur HTTP 401 Unauthorized**

Vérifier le Header :

```text
Authorization: Bearer calc-demo-token
```

**Erreur HTTP 400 sur POST**

Vérifier que le JSON contient bien :

```json
{
  "expression": "25 + 15",
  "result": "40"
}
```

**Erreur SOAP : unexpected element**

Vérifier les noms des paramètres et le namespace attendus dans le WSDL. Pour l'addition testée, utiliser `arg0` et `arg1`.

**Port déjà utilisé**

Arrêter l'ancienne instance Spring Boot avant de lancer une nouvelle instance.

---

# 11. RÉCAPITULATIF DES URL

## REST

GET :

```text
http://localhost:8090/historique
```

POST :

```text
http://localhost:8090/historique
```

DELETE par identifiant :

```text
http://localhost:8090/historique/ID
```

DELETE tout l'historique :

```text
http://localhost:8090/historique
```

## SOAP

Endpoint :

```text
http://localhost:8090/soap/CalculatriceService
```

WSDL :

```text
http://localhost:8090/soap/CalculatriceService?wsdl
```

Pour un accès depuis un autre PC, remplacer `localhost` par l'adresse IPv4 du PC qui héberge Spring Boot.

---

FIN DU GUIDE
Calculatrice SOA – Backend Spring Boot / SOAP / REST / Flutter
