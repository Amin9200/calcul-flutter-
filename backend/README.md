# Projet 6 — Calculatrice Scientifique SOA

Application web de calculatrice scientifique, avec services SOAP et REST accessibles **sur le même port 8090**.

## Prérequis (choisir une méthode)

### Méthode A — Docker Desktop (recommandée pour lancer simplement)
1. Installer et démarrer Docker Desktop.
2. Extraire le ZIP.
3. Double-cliquer sur `start.bat` (Windows), ou lancer `./start.sh` (Linux/macOS), ou depuis le dossier :
   ```bash
   docker compose up --build
   ```
4. Attendre la fin du build Maven. Ouvrir http://localhost:8090
5. Arrêter avec `Ctrl+C` (ou `docker compose down`).

### Méthode B — Java + Maven
- Java JDK 17 minimum
- Maven 3.8+ installé et disponible dans PATH
- Dans le dossier extrait : `mvn spring-boot:run`
- Ouvrir http://localhost:8090

## URLs des services (port 8090)
- UI : http://localhost:8090
- REST historique : http://localhost:8090/historique
- Swagger UI : http://localhost:8090/swagger-ui.html
- OpenAPI JSON : http://localhost:8090/v3/api-docs
- SOAP WSDL : http://localhost:8090/soap/CalculatriceService?wsdl
- SOAP endpoint : http://localhost:8090/soap/CalculatriceService

## API REST
- `GET /historique` — consulter l'historique
- `POST /historique` — ajouter `{ "expression": "3 + 5", "result": "8" }` (requiert Authorization: Bearer calc-demo-token)
- `DELETE /historique` — vider l'historique (requiert Authorization: Bearer calc-demo-token)
- `DELETE /historique/{id}` — supprimer une ligne (requiert Authorization: Bearer calc-demo-token)

L'historique est conservé en mémoire pour cette version de démonstration; il est réinitialisé si l'application redémarre.

## SOAP
Service `CalculatriceService` (WSDL généré par CXF/JAX-WS) :
- `addition(a,b)`
- `soustraction(a,b)`
- `multiplication(a,b)`
- `division(a,b)` — erreur si le diviseur est zéro
- `puissance(base, exposant)`
- `racine(nombre)` — refuse les nombres négatifs
- `factorielle(nombre)` — accepte 0 à 20
- `sinus(angleDegres)` et `cosinus(angleDegres)` — degrés

## Tests
- REST : Swagger UI ou Postman.
- SOAP : SoapUI, créer un projet SOAP avec le WSDL ci-dessus.
- L'application web teste les opérations de calcul côté navigateur et enregistre les résultats via REST.

## Remarque
La compilation et le lancement n'ont pas pu être vérifiés dans cet environnement de création (Maven n'est pas installé). Docker Compose permet de compiler le projet dans son conteneur Maven si Docker est disponible.

## Persistance de l'historique

L'historique REST est désormais sauvegardé dans `data/history.json` (relatif au dossier depuis lequel l'application est lancée). Il est rechargé au démarrage et réécrit après ajout/suppression. Gardez ce dossier `data` avec votre projet pour conserver les données.
