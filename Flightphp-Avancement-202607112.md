# Suivi d'avancement du binôme

> Fichier à remplir au fil du projet et à rendre au format Markdown.
> Garder la structure telle quelle : remplacer uniquement les champs `…` et cocher les cases `[x]`.

## Identité du binôme

| Champ | Valeur |
|---|---|
| Membre 1 (nom, prénom) | RALAIADA Fanomezantsoa Miotifitia |
| ETU 1 (numéro étudiant du membre 1) | ETU4232 |
| Membre 2 (nom, prénom) | RAZAKAVOLA Onisoa Fy |
| ETU 2 (numéro étudiant du membre 2) | ETU4189 |
| Contexte choisi (gargote, papeterie, autre) | Papeterie |
| Nom du projet | Papelito |
| Adresse du dépôt Git | https://github.com/Miotifitia/papelito.git |

**Légende des statuts :** `À faire` · `En cours` · `Terminé` · `Bloqué`

---

## Vue d'ensemble

| # | Étape | Statut | Date de fin |
|---|---|---|---|
| 1 | Organisation du binôme | À faire | 07/12/2026 |
| 2 | Environnement installé | À faire | 07/12/2026 |
| 3 | Premier « Hello » avec Flight | À faire | 07/12/2026 |
| 4 | Cahier des charges lu et note de recherche commencée | À faire | 08/12/2026 |
| 5 | Modèle de données et base SQLite | À faire | 08/12/2026 |
| 6 | Première entité de bout en bout (clients) | À faire | 08/12/2026 |
| 7 | Authentification et rôles | À faire | 09/12/2026 |
| 8 | Maquettes et retours visuels | À faire | 09/12/2026 |
| 9 | Jalon de fin de séance | À faire | 09/12/2026 |

---

## Étape 1 : Organisation du binôme

- [terminé] Contexte et nom du projet choisis
- [terminé] Dépôt Git partagé créé, les deux membres y ont accès
- [terminé] `.gitignore` en place (au minimum `vendor/`)
- [terminé] Règles de travail écrites (branches, messages de commit)

**Répartition du travail pour cette étape :** 
- Membre 1 (ETU4232)  --> Contexte et nom du projet choisis 
- Membre 1 (ETU4232)  --> Dépôt Git partagé créé, les deux membres y ont accès 
- Membre 2 (ETU4189)  --> `.gitignore` en place (au minimum `vendor/`)
- Membre 1 (ETU4232)  --> Règles de travail écrites (branches, messages de commit)

**Difficultés rencontrées :** 
Je n'ai pas compris comment je devais rédiger les règles de travail selon les branches, les commit etc (membre 1)

---

## Étape 2 : Environnement

- [terminé] PHP installé (version : …)
- [terminé] Composer installé (version : …)
- [terminé] Extension `pdo_sqlite` présente (vérifiée avec `php -m`)
- [terminé] Environnement identique ou comparable chez les deux membres

**Difficultés rencontrées et solutions trouvées :** chemin des fichier installés

---

## Étape 3 : Premier « Hello » avec Flight

- [terminé] FlightPHP installé
- [À faire] Une première route répond dans le navigateur
- [À faire] Choix de départ : minimal / squelette (barrer la mention inutile)
- [À faire] Le rôle de chaque dossier ou fichier principal est compris

**Explication, en 3 lignes, du chemin parcouru par une requête (navigateur, route, réponse) :**

…

---

## Étape 4 : Cahier des charges et note de recherche

- [terminé] Cahier des charges lu par les deux membres
- [terminé] Rôles et droits de chaque rôle définis (tableau ci-dessous)
- [terminé] Réponses aux pistes de recherche commencées

**Droits par rôle :**

| Action | Visiteur | Utilisateur | Gestionnaire | Administrateur |
|---|---|---|---|---| 
|Consulter les produits|oui|oui|oui|oui|
|Rechercher un produit|oui|oui|oui|oui|
|Consulter les informations personnelles|non|oui (les siennes)|selon autorisation|oui|
|Gérer son compte|non|oui (le sien)|oui|oui|
|Ajouter un produit|non|non|oui|oui|
|Modifier un produit|non|non|oui|oui|
|Supprimer des produits|non|non|oui|oui|
|Gérer les clients|non|non|oui|oui|
|Gérer les commandes|non|selon les commandes|oui|oui|
|Gérer les utilisateurs et leurs rôles|non|non|non|oui|
|Accéder à l'administration|non|non|partiellement|oui|
| | | | |  |

**Pistes de recherche traitées :**

| Piste | Réponse en 3 à 5 lignes | Source consultée |
|---|---|---|
|Fonctionnement des routes avec FlightPHP|FlightPHP est un micro-framework PHP permettant de créer des applications web. Les routes associent une URL à une fonction qui traite la requête et renvoie une réponse au navigateur.|Documentation officielle FlightPHP : https://docs.flightphp.com/|
|Connexion à une base de données SQLite avec PDO|PDO permet à PHP de communiquer avec une base de données. Avec le pilote SQLite, il est possible de créer une connexion, d'exécuter des requêtes SQL et de récupérer les résultats.|Documentation PHP : https://www.php.net/manual/fr/book.pdo.php|
|Sécurité de l'authentification|Les mots de passe ne doivent pas être enregistrés en clair. PHP propose password_hash() pour les hacher et password_verify() pour vérifier les identifiants lors de la connexion.|Documentation PHP : https://www.php.net/manual/fr/function.password-hash.php|
|Gestion des sessions et des rôles|Les sessions permettent de conserver l'état de connexion d'un utilisateur. Les rôles permettent de limiter l'accès aux fonctionnalités selon les autorisations attribuées.|Documentation PHP : https://www.php.net/manual/fr/book.session.php|
| … | … | … |

---

## Étape 5 : Modèle de données et base SQLite

- [À faire] Attributs, types, clés et contraintes définis pour chaque entité
- [À faire] Schéma du modèle dessiné (image ou fichier ajouté au dépôt)
- [À faire] Fichier `schema.sql` écrit
- [À faire] Fichier `seed.sql` avec des données de démonstration
- [À faire] Base SQLite créée à partir des scripts
- [À faire] Connexion PDO fonctionnelle

**Entités retenues et choix importants (clés, contraintes, suppression logique ou non) :**

…

**Difficultés rencontrées :** …

---

## Étape 6 : Première entité de bout en bout (clients)

| Fonction | Fait | Date | Réalisé par (ETU 1, ETU 2 ou les deux) |
|---|---|---|---|
| Liste | [ ] | … | Membre 1 (ETU4232) |
| Pagination | [ ] | … | Membre 2 (ETU4189)|
| Détail | [ ] | … | Membre 2 (ETU4189) |
| Page 404 pour un identifiant inexistant | [ ] | … | Membre 1 (ETU4232)|
| Formulaire de création avec validation côté serveur | [ ] | … | Membre 1 (ETU4232)|
| Modification | [ ] | … | Membre 2 (ETU4189)|
| Suppression avec confirmation | [ ] | … | Membre 2 (ETU4189)|

**Choix techniques justifiés (organisation du code, gestion des erreurs, validation) :**

…

---

## Étape 7 : Authentification et rôles

| Fonction | Fait | Date | Réalisé par (ETU 1, ETU 2 ou les deux) |
|---|---|---|---|
| Inscription | [ ] | … | Membre 2 (ETU4189) |
| Connexion avec mot de passe haché | [ ] | … | Membre 1 (ETU4232) |
| Déconnexion | [ ] | … | Membre 2 (ETU4189) |
| Protection des pages selon le rôle | [ ] | … | Membre 1 (ETU4232) |
| Contrôle des droits sur chaque route | [ ] | … | Membre 1 (ETU4232) |

**Test de sécurité réalisé (exemple : changer l'identifiant dans l'adresse) et résultat :**

…

---

## Étape 8 : Maquettes et retours visuels

- [ ] Croquis ou maquettes des écrans principaux ajoutés au dépôt
- [ ] Messages de succès et d'erreur présents
- [ ] État « liste vide » présent
- [ ] Indicateur de chargement ou retour après une action

**Décisions de design prises (couleurs, polices, composants) :** …

---

## Étape 9 : Jalon de fin de séance

- [ ] Dépôt Git propre, avec un historique de commits lisible
- [ ] `README` expliquant comment installer et lancer le projet
- [ ] Base SQLite créée par script
- [ ] Liste des clients affichée depuis la base

**Adresse du dernier commit : …**

---

## Journal de séance

Une ligne par séance de travail.

| Date | Durée | Réalisé | Reste à faire | Blocages | Fait par
|---|---|---|---|---|---|
|07/12/2026|1h30|fichié d'avancement à remplir (etape 1, 2, 3(partie a), 4)|Etape 3 (partie b c et d), 5, 6, 7, 8, 9|installation flight/ composer -v| Membre 1 (ETU4232)
| … | … | … | … | … | …

---

## Répartition globale du travail

| Membre | Principales contributions |
|---|---|
| Membre 1 | … |
| Membre 2 | … |

---

## Bilan du binôme

**Points réussis :** …

**Difficultés principales du projet :** …

**Notions apprises sur les fondamentaux du web (routes, données envoyées, accès à la base) :** …

**Points à reprendre avec l'enseignant :** …
