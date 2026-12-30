-- ============================================================================
-- SÉANCE 10 (SUJET B) : Agence « TunisiTrip » — DONNÉES COMPLÉMENTAIRES
-- Base de données : tunisitrip_db (MariaDB / MySQL - phpMyAdmin)
-- ----------------------------------------------------------------------------
-- À IMPORTER UNIQUEMENT AU DÉBUT DE LA PARTIE 4, sur consigne de l'enseignant.
--
-- État attendu avant import (parties 1 à 3, base vide créée et remplie par
-- l'élève) :
--   * les 4 tables existent déjà (Guide, Voyageur, Excursion, Reservation),
--     avec la colonne Voyageur.email ajoutée en partie 2 (encore à NULL) ;
--   * Guide contient les guides 1 et 2, Voyageur la voyageuse 6
--     (téléphone déjà modifié en 52113355 en partie 3),
--     Excursion l'excursion EXC03 (prixPers déjà porté à 119.000 DT
--     après la remise de 15 % de la partie 3),
--     Reservation est vide (la réservation de la voyageuse 6 pour EXC03
--     a été supprimée en partie 3).
--
-- Ce script ajoute UNIQUEMENT les lignes manquantes : il ne crée aucune
-- table, ne supprime rien et ne duplique aucune ligne de la partie 3.
-- L'excursion EXC05 est ajoutée après la remise de la partie 3 :
-- son prixPers actuel est donc 210.000 DT.
--
-- État attendu après import (état de départ de la partie 4) :
--   Guide 3 lignes, Excursion 5 lignes, Voyageur 6 lignes,
--   Reservation 9 lignes (numRes 1 à 9).
--
-- ENSEIGNANT (ne pas exécuter côté élève) : si la base d'un élève n'est pas
-- dans l'état attendu ci-dessus, ne pas importer ce script tel quel ;
-- reconstruire d'abord l'état des parties 2 et 3 à partir du corrigé,
-- puis importer ce script. Aucune instruction de création de table
-- n'est fournie ici volontairement.
-- ============================================================================

USE tunisitrip_db;

-- Guide manquant (les guides 1 et 2 ont été insérés en partie 3)
INSERT INTO Guide (idGuide, nom, prenom, langue, tel) VALUES
(3, 'Mabrouk', 'Omar', 'Italien', '98550066');

-- Excursions manquantes (EXC03 existe déjà, prixPers = 119.000 après partie 3)
INSERT INTO Excursion (codeExc, titre, destination, niveau, prixPers, idGuide) VALUES
('EXC01', 'Désert et Oasis', 'Tozeur',   'Intermédiaire', 180.000, 1),
('EXC02', 'Circuit Médina',  'Kairouan', 'Débutant',       95.000, 1),
('EXC04', 'Dunes du Sud',    'Douz',     'Intermédiaire', 160.000, 3),
('EXC05', 'Croisière Île',   'Djerba',   'Débutant',      210.000, 2);

-- Voyageurs manquants (la voyageuse 6 existe déjà, téléphone 52113355)
INSERT INTO Voyageur (idVoy, nom, prenom, ville, tel, dateNaiss, dateInscr) VALUES
(1, 'Gharbi',   'Adam',  'Sousse', '22887766', '2008-04-12', '2024-10-05'),
(2, 'Trabelsi', 'Nour',  'Tunis',  '55998877', '2007-09-25', '2025-02-14'),
(3, 'Khelifi',  'Rayen', 'Sousse', NULL,       '2009-01-18', '2025-09-18'),
(4, 'Jaziri',   'Ines',  'Sfax',   '98223344', '2008-06-05', '2024-12-01'),
(5, 'Mansouri', 'Fares', 'Sousse', '29445566', '2007-12-03', '2025-04-22');

-- Réservations du jeu de données de la partie 4
-- (la réservation annulée en partie 3 n'y figure pas)
INSERT INTO Reservation (numRes, idVoy, codeExc, dateDepart, nbPersonnes) VALUES
(1, 1, 'EXC01', '2026-01-15', 2),
(2, 1, 'EXC03', '2026-02-10', 1),
(3, 2, 'EXC04', '2026-01-22', 4),
(4, 3, 'EXC01', '2026-02-18', 1),
(5, 3, 'EXC02', '2026-03-05', 3),
(6, 4, 'EXC05', '2026-03-20', 2),
(7, 5, 'EXC01', '2026-04-08', 3),
(8, 5, 'EXC04', '2026-04-14', 2),
(9, 6, 'EXC04', '2026-05-12', 2);
