-- 03_requetes.sql
USE gestion_universitaire_demo;

-- 1. Jointure multi-tables : notes détaillées par étudiant et matière.
SELECT e.nom, e.prenom, m.code, m.libelle,
       n.type_evaluation, n.note, n.date_evaluation
FROM notes n
JOIN inscriptions i ON i.id_inscription = n.id_inscription
JOIN etudiants e ON e.id_etudiant = i.id_etudiant
JOIN matieres m ON m.id_matiere = i.id_matiere
ORDER BY e.nom, m.code, n.date_evaluation;

-- 2. Agrégation : moyenne obtenue dans chaque matière par étudiant.
SELECT e.id_etudiant, e.nom, e.prenom, m.libelle,
       ROUND(AVG(n.note), 2) AS moyenne_matiere
FROM etudiants e
JOIN inscriptions i ON i.id_etudiant = e.id_etudiant
JOIN matieres m ON m.id_matiere = i.id_matiere
JOIN notes n ON n.id_inscription = i.id_inscription
GROUP BY e.id_etudiant, e.nom, e.prenom, m.id_matiere, m.libelle
ORDER BY e.nom, m.libelle;

-- 3. Moyenne générale pondérée par le coefficient des matières.
SELECT e.id_etudiant, e.nom, e.prenom,
       ROUND(SUM(mm.moyenne_matiere * mm.coefficient) /
             NULLIF(SUM(mm.coefficient), 0), 2) AS moyenne_generale
FROM etudiants e
JOIN (
    SELECT i.id_etudiant, i.id_matiere, m.coefficient,
           AVG(n.note) AS moyenne_matiere
    FROM inscriptions i
    JOIN matieres m ON m.id_matiere = i.id_matiere
    JOIN notes n ON n.id_inscription = i.id_inscription
    GROUP BY i.id_etudiant, i.id_matiere, m.coefficient
) AS mm ON mm.id_etudiant = e.id_etudiant
GROUP BY e.id_etudiant, e.nom, e.prenom
ORDER BY moyenne_generale DESC;

-- 4. Sous-requête : étudiants dont la moyenne générale dépasse la moyenne
--    générale de l'ensemble des étudiants (moyennes pondérées).
SELECT resultats.nom, resultats.prenom, resultats.moyenne_generale
FROM (
    SELECT e.id_etudiant, e.nom, e.prenom,
           SUM(mm.moyenne_matiere * mm.coefficient) /
           NULLIF(SUM(mm.coefficient), 0) AS moyenne_generale
    FROM etudiants e
    JOIN (
        SELECT i.id_etudiant, i.id_matiere, m.coefficient,
               AVG(n.note) AS moyenne_matiere
        FROM inscriptions i
        JOIN matieres m ON m.id_matiere = i.id_matiere
        JOIN notes n ON n.id_inscription = i.id_inscription
        GROUP BY i.id_etudiant, i.id_matiere, m.coefficient
    ) mm ON mm.id_etudiant = e.id_etudiant
    GROUP BY e.id_etudiant, e.nom, e.prenom
) AS resultats
WHERE resultats.moyenne_generale > (
    SELECT AVG(moyennes.moyenne_generale)
    FROM (
        SELECT e2.id_etudiant,
               SUM(mm2.moyenne_matiere * mm2.coefficient) /
               NULLIF(SUM(mm2.coefficient), 0) AS moyenne_generale
        FROM etudiants e2
        JOIN (
            SELECT i2.id_etudiant, i2.id_matiere, m2.coefficient,
                   AVG(n2.note) AS moyenne_matiere
            FROM inscriptions i2
            JOIN matieres m2 ON m2.id_matiere = i2.id_matiere
            JOIN notes n2 ON n2.id_inscription = i2.id_inscription
            GROUP BY i2.id_etudiant, i2.id_matiere, m2.coefficient
        ) mm2 ON mm2.id_etudiant = e2.id_etudiant
        GROUP BY e2.id_etudiant
    ) AS moyennes
)
ORDER BY resultats.moyenne_generale DESC;

-- 5. HAVING : matières dont la moyenne de classe est au moins 13/20.
SELECT m.code, m.libelle, ROUND(AVG(n.note), 2) AS moyenne_classe
FROM matieres m
JOIN inscriptions i ON i.id_matiere = m.id_matiere
JOIN notes n ON n.id_inscription = i.id_inscription
GROUP BY m.id_matiere, m.code, m.libelle
HAVING AVG(n.note) >= 13
ORDER BY moyenne_classe DESC;

-- 6. Vues SQL : moyenne par matière pour chaque étudiant.
CREATE OR REPLACE VIEW v_moyennes_matieres AS
SELECT e.id_etudiant, e.nom, e.prenom, m.id_matiere, m.libelle,
       m.coefficient, ROUND(AVG(n.note), 2) AS moyenne_matiere
FROM etudiants e
JOIN inscriptions i ON i.id_etudiant = e.id_etudiant
JOIN matieres m ON m.id_matiere = i.id_matiere
JOIN notes n ON n.id_inscription = i.id_inscription
GROUP BY e.id_etudiant, e.nom, e.prenom,
         m.id_matiere, m.libelle, m.coefficient;

-- 7. Vue SQL : moyenne générale pondérée.
CREATE OR REPLACE VIEW v_moyennes_generales AS
SELECT id_etudiant, nom, prenom,
       ROUND(SUM(moyenne_matiere * coefficient) /
             NULLIF(SUM(coefficient), 0), 2) AS moyenne_generale
FROM v_moyennes_matieres
GROUP BY id_etudiant, nom, prenom;

-- Consultation des vues.
SELECT * FROM v_moyennes_matieres ORDER BY nom, libelle;
SELECT * FROM v_moyennes_generales ORDER BY moyenne_generale DESC;
