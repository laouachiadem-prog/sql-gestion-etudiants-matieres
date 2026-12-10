-- 01_schema.sql
-- Schéma de démonstration reconstitué : gestion d'étudiants et de matières.

CREATE DATABASE IF NOT EXISTS gestion_universitaire_demo
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE gestion_universitaire_demo;

DROP VIEW IF EXISTS v_moyennes_matieres;
DROP VIEW IF EXISTS v_moyennes_generales;
DROP TABLE IF EXISTS notes;
DROP TABLE IF EXISTS inscriptions;
DROP TABLE IF EXISTS matieres;
DROP TABLE IF EXISTS etudiants;

CREATE TABLE etudiants (
    id_etudiant INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(80) NOT NULL,
    prenom VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    date_naissance DATE
);

CREATE TABLE matieres (
    id_matiere INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    libelle VARCHAR(120) NOT NULL,
    coefficient DECIMAL(4,2) NOT NULL,
    CONSTRAINT chk_coefficient CHECK (coefficient > 0)
);

CREATE TABLE inscriptions (
    id_inscription INT AUTO_INCREMENT PRIMARY KEY,
    id_etudiant INT NOT NULL,
    id_matiere INT NOT NULL,
    annee_universitaire VARCHAR(9) NOT NULL,
    CONSTRAINT fk_inscription_etudiant
        FOREIGN KEY (id_etudiant) REFERENCES etudiants(id_etudiant),
    CONSTRAINT fk_inscription_matiere
        FOREIGN KEY (id_matiere) REFERENCES matieres(id_matiere),
    CONSTRAINT uq_inscription UNIQUE (id_etudiant, id_matiere, annee_universitaire)
);

CREATE TABLE notes (
    id_note INT AUTO_INCREMENT PRIMARY KEY,
    id_inscription INT NOT NULL,
    type_evaluation VARCHAR(60) NOT NULL,
    note DECIMAL(4,2) NOT NULL,
    date_evaluation DATE,
    CONSTRAINT fk_note_inscription
        FOREIGN KEY (id_inscription) REFERENCES inscriptions(id_inscription)
        ON DELETE CASCADE,
    CONSTRAINT chk_note CHECK (note >= 0 AND note <= 20)
);
