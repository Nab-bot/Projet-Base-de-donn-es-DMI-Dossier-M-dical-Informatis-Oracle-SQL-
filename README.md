# Projet-Base-de-données-DMI-Dossier-Médical-Informatisé-Oracle-SQL-
Ce dépôt contient l’ensemble des scripts SQL permettant de créer, peupler, exploiter et supprimer un schéma Oracle complet dédié à la gestion nationale des Dossiers Médicaux Informatisés (DMI).

Ce projet a été réalisé dans le cadre du Master 2 PISE – Université Paris Cité.


#1. Description du projet

L’objectif est de mettre en place une base de données relationnelle centralisée permettant :
-la gestion des patients et de leurs informations médicales
-le suivi des hospitalisations, actes médicaux et prescriptions
-la gestion des professionnels de santé et des établissements
-la traçabilité des vaccinations, traitements et actions préventives
-l’exploitation des données pour répondre à des besoins métiers courants
Le schéma repose sur de nombreuses entités et relations, inspirées du fonctionnement réel du secteur médical.


2. Contenu du dépôt

Le dépôt contient uniquement des scripts SQL, organisés comme suit :
create_schema.sql        -- Création du schéma Oracle
create_tbs.sql           -- Création des tablespaces
create_table.sql         -- Création des tables + PK/FK
insert_tables.sql        -- Insertion des données de test
exploitation.sql         -- Requêtes d’exploitation
desinstall.sql           -- Suppression du schéma et tablespaces


3. Installation et utilisation

Les commandes suivantes doivent être exécutées dans SQL*Plus.

Étape 1 — Création du schéma
@create_schema.sql

Étape 2 — Création des tablespaces
@create_tbs.sql

Étape 3 — Création des tables et contraintes
@create_table.sql

Étape 4 — Ajout des données de test
@insert_tables.sql

Étape 5 — Exécution des requêtes d'exploitation
@exploitation.sql

Étape 6 — Désinstallation
@desinstall.sql


4. Ce que j'ai appris :
-Modélisation relationnelle (MERISE) : Modèle Conceptuel de Données, Modèle Logique de Données et Modèle Physique de Données
-Création de schéma Oracle, tablespaces et tables
-Gestion des relations, contraintes et dépendances
-Ecriture de requêtes d’exploitation adaptées à un contexte métier réel.

