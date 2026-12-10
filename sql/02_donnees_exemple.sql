-- 02_donnees_exemple.sql
USE gestion_universitaire_demo;

INSERT INTO etudiants (nom, prenom, email, date_naissance) VALUES
('Martin', 'Lina', 'lina.martin@example.test', '2003-04-12'),
('Bernard', 'Yanis', 'yanis.bernard@example.test', '2002-11-03'),
('Petit', 'Sarah', 'sarah.petit@example.test', '2003-07-21'),
('Robert', 'Amine', 'amine.robert@example.test', '2002-02-15');

INSERT INTO matieres (code, libelle, coefficient) VALUES
('BDD', 'Bases de données', 4.00),
('ALG', 'Algorithmique', 3.00),
('STAT', 'Statistiques', 2.00),
('PROG', 'Programmation', 3.00);

INSERT INTO inscriptions (id_etudiant, id_matiere, annee_universitaire) VALUES
(1, 1, '2026-2027'), (1, 2, '2026-2027'), (1, 3, '2026-2027'), (1, 4, '2026-2027'),
(2, 1, '2026-2027'), (2, 2, '2026-2027'), (2, 3, '2026-2027'),
(3, 1, '2026-2027'), (3, 2, '2026-2027'), (3, 4, '2026-2027'),
(4, 1, '2026-2027'), (4, 3, '2026-2027'), (4, 4, '2026-2027');

INSERT INTO notes (id_inscription, type_evaluation, note, date_evaluation) VALUES
(1, 'TP', 15.00, '2026-10-10'), (1, 'Examen', 16.50, '2026-11-20'),
(2, 'Contrôle', 13.00, '2026-10-18'), (2, 'Examen', 14.00, '2026-11-22'),
(3, 'Examen', 12.50, '2026-11-25'),
(4, 'Projet', 17.00, '2026-11-15'),
(5, 'TP', 11.00, '2026-10-10'), (5, 'Examen', 12.00, '2026-11-20'),
(6, 'Contrôle', 15.00, '2026-10-18'), (6, 'Examen', 14.50, '2026-11-22'),
(7, 'Examen', 13.00, '2026-11-25'),
(8, 'TP', 18.00, '2026-10-10'), (8, 'Examen', 17.00, '2026-11-20'),
(9, 'Contrôle', 16.00, '2026-10-18'), (9, 'Examen', 15.50, '2026-11-22'),
(10, 'Projet', 18.00, '2026-11-15'),
(11, 'TP', 9.50, '2026-10-10'), (11, 'Examen', 11.00, '2026-11-20'),
(12, 'Examen', 14.00, '2026-11-25'),
(13, 'Projet', 12.50, '2026-11-15');
