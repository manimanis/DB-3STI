-- ============================================================================
-- SÉANCE 10 (SUJET A) : Club Sportif « FitZone » — DONNÉES COMPLÉMENTAIRES
-- Base de données : fitzone_db (MariaDB / MySQL - phpMyAdmin)
-- ----------------------------------------------------------------------------
-- À IMPORTER UNIQUEMENT AU DÉBUT DE LA PARTIE 4, sur consigne de l'enseignant.
--
-- État attendu avant import (parties 1 à 3, base vide créée et remplie par
-- l'élève) :
--   * les 4 tables existent déjà (Coach, Adherent, Activite, Inscription),
--     avec la colonne Adherent.email ajoutée en partie 2 (encore à NULL) ;
--   * Coach contient les coachs 1 et 2, Adherent l'adhérente 6
--     (téléphone déjà modifié en 52998877 en partie 3),
--     Activite l'activité ACT03 (tarifSeance déjà porté à 19.800 DT),
--     Inscription est vide (l'inscription de l'adhérente 6 à ACT03
--     a été supprimée en partie 3).
--
-- Ce script ajoute UNIQUEMENT les lignes manquantes : il ne crée aucune
-- table, ne supprime rien et ne duplique aucune ligne de la partie 3.
--
-- État attendu après import (état de départ de la partie 4) :
--   Coach 3 lignes, Activite 5 lignes, Adherent 6 lignes,
--   Inscription 9 lignes (numInscr 1 à 9).
--
-- ENSEIGNANT (ne pas exécuter côté élève) : si la base d'un élève n'est pas
-- dans l'état attendu ci-dessus, ne pas importer ce script tel quel ;
-- reconstruire d'abord l'état des parties 2 et 3 à partir du corrigé,
-- puis importer ce script. Aucune instruction de création de table
-- n'est fournie ici volontairement.
-- ============================================================================

USE fitzone_db;

-- Coach manquant (les coachs 1 et 2 ont été insérés en partie 3)
INSERT INTO Coach (idCoach, nom, prenom, specialite, tel) VALUES
(3, 'Gharbi', 'Sami', 'Arts Martiaux', '98500600');

-- Activités manquantes (ACT03 existe déjà, tarifSeance = 19.800 après partie 3)
INSERT INTO Activite (codeAct, libelle, salle, niveau, tarifSeance, idCoach) VALUES
('ACT01', 'CrossFit Intense',  'Salle A', 'Avancé',        30.000, 1),
('ACT02', 'Musculation Libre', 'Salle A', 'Débutant',      20.000, 1),
('ACT04', 'Boxe Anglaise',     'Salle C', 'Intermédiaire', 28.000, 3),
('ACT05', 'Natation Fitness',  'Piscine', 'Débutant',      35.000, 2);

-- Adhérents manquants (l'adhérente 6 existe déjà, téléphone 52998877)
INSERT INTO Adherent (idAdh, nom, prenom, ville, tel, dateNaiss, dateInscr) VALUES
(1, 'Khelifi',  'Youssef', 'Sousse',   '22445566', '2008-05-14', '2024-09-15'),
(2, 'Mansouri', 'Meriem',  'Tunis',    '55778899', '2007-11-02', '2025-01-20'),
(3, 'Jaziri',   'Amine',   'Sousse',   NULL,       '2009-02-20', '2025-09-05'),
(4, 'Bouazizi', 'Sarra',   'Monastir', '98112233', '2008-08-30', '2024-11-10'),
(5, 'Ben Ali',  'Rami',    'Sousse',   '29667788', '2007-03-10', '2025-03-12');

-- Inscriptions du jeu de données de la partie 4
-- (l'inscription annulée en partie 3 n'y figure pas)
INSERT INTO Inscription (numInscr, idAdh, codeAct, dateDebut, nbSeances) VALUES
(1, 1, 'ACT01', '2026-01-10', 12),
(2, 1, 'ACT03', '2026-02-05',  8),
(3, 2, 'ACT04', '2026-01-18', 24),
(4, 3, 'ACT01', '2026-02-12',  4),
(5, 3, 'ACT02', '2026-03-01', 12),
(6, 4, 'ACT05', '2026-03-15',  8),
(7, 5, 'ACT01', '2026-04-02', 16),
(8, 5, 'ACT04', '2026-04-10',  8),
(9, 6, 'ACT04', '2026-05-12',  8);
