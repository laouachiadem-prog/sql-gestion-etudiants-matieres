# Base de données – Gestion des étudiants et des matières

Projet SQL reconstitué à partir des notions et travaux réalisés en cours à l'université.  
Il s'agit d'une version de démonstration reconstruite : le schéma, les données d'exemple et les requêtes ont été recréés et ne constituent pas une copie des fichiers originaux du TP.

## Objectif

Concevoir une base de données relationnelle simple pour gérer des étudiants, des matières, leurs inscriptions et leurs notes, puis exploiter ces données avec SQL.

## Contenu

- `sql/01_schema.sql` : création de la base et des tables, avec clés primaires et étrangères.
- `sql/02_donnees_exemple.sql` : jeu de données fictif pour tester les requêtes.
- `sql/03_requetes.sql` : exemples de jointures multi-tables, agrégations, sous-requêtes et vues SQL.

## Modèle de données

- **etudiants** : informations des étudiants.
- **matieres** : catalogue des matières et leurs coefficients.
- **inscriptions** : association entre un étudiant et une matière pour une année universitaire.
- **notes** : notes obtenues par un étudiant dans une matière.

Les relations sont assurées par des clés primaires et étrangères. Une inscription relie un étudiant à une matière ; plusieurs notes peuvent être enregistrées pour une même inscription.

## Fonctionnalités SQL illustrées

- Création de tables et définition des contraintes (`PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`).
- Jointures entre étudiants, inscriptions, matières et notes.
- Calcul de moyennes par matière.
- Calcul de moyennes générales pondérées par coefficient.
- Agrégations avec `GROUP BY` et filtrage avec `HAVING`.
- Sous-requêtes pour comparer les résultats.
- Création et interrogation de vues SQL.

## Lancer le projet

Le projet est prévu pour **MySQL 8.0+**.

1. Ouvrir MySQL Workbench ou un client MySQL.
2. Exécuter les fichiers dans l'ordre :
   - `sql/01_schema.sql`
   - `sql/02_donnees_exemple.sql`
   - `sql/03_requetes.sql`
3. Les résultats des requêtes s'affichent dans le client SQL.

Les scripts créent une base nommée `gestion_universitaire_demo`. Si nécessaire, adapte les droits de ton utilisateur MySQL.

## Exemple de calcul

La moyenne générale pondérée d'un étudiant est calculée selon la formule :

`SUM(note_moyenne_matiere * coefficient) / SUM(coefficient)`

Seules les matières pour lesquelles l'étudiant possède des notes sont prises en compte.

## Technologies

MySQL, SQL, modélisation relationnelle, MCD, clés primaires et étrangères, jointures, agrégations, sous-requêtes, vues SQL.

## Remarque

Les noms, données et résultats présents dans cette version sont fictifs et servent uniquement à illustrer les concepts SQL. Le projet est une reconstitution pédagogique, pas l'archive originale du travail universitaire.
