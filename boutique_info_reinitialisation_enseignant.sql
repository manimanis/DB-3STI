-- ============================================================================
-- SCRIPT ENSEIGNANT — RÉINITIALISATION COMPLÈTE DE boutique_info (TechStore)
-- ----------------------------------------------------------------------------
-- ⚠ DESTRUCTEUR : ce script SUPPRIME la base boutique_info si elle existe,
-- avec toutes ses tables et toutes ses données, puis la recrée dans l'état
-- de référence de la fin de la séance 5 (schéma final des séances 3 et 4).
-- À réserver à l'enseignant : ne pas distribuer aux élèves, ne pas exécuter
-- sur une base contenant un travail à conserver.
--
-- État attendu après exécution :
--   Client 6 lignes (idClt 1 à 6, e-mails fictifs uniques renseignés),
--   Produit 8 lignes (P01 à P08, P06 en rupture : qteStock = 0,
--   prix des accessoires revenus aux valeurs initiales),
--   Commande 6 lignes (numCmd 1 à 6 ; le client 6 n'a aucune commande),
--   LigneCommande 13 lignes.
-- ============================================================================

DROP DATABASE IF EXISTS boutique_info;
CREATE DATABASE boutique_info
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE boutique_info;

-- ----------------------------------------------------------------------------
-- Schéma final (référentiel TechStore)
-- ----------------------------------------------------------------------------

CREATE TABLE Client (
    idClt     INT AUTO_INCREMENT,
    nom       VARCHAR(40) NOT NULL,
    prenom    VARCHAR(40) NOT NULL,
    ville     VARCHAR(30) NOT NULL,
    tel       VARCHAR(20) NULL,
    dateInscr DATE        NOT NULL,
    email     VARCHAR(80) NULL,
    CONSTRAINT pk_client       PRIMARY KEY (idClt),
    CONSTRAINT uq_client_email UNIQUE (email)
);

CREATE TABLE Produit (
    refProd     VARCHAR(10),
    designation VARCHAR(80)   NOT NULL,
    categorie   ENUM('Ordinateur','Accessoire','Stockage','Périphérique') NOT NULL,
    prixUnit    DECIMAL(10,3) NOT NULL,
    qteStock    INT           NOT NULL DEFAULT 0,
    CONSTRAINT pk_produit PRIMARY KEY (refProd),
    CONSTRAINT chk_prix   CHECK (prixUnit > 0),
    CONSTRAINT chk_stock  CHECK (qteStock >= 0)
);

CREATE TABLE Commande (
    numCmd  INT AUTO_INCREMENT,
    dateCmd DATE NOT NULL,
    idClt   INT  NOT NULL,
    CONSTRAINT pk_commande   PRIMARY KEY (numCmd),
    CONSTRAINT fk_cmd_client FOREIGN KEY (idClt)
        REFERENCES Client(idClt)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE LigneCommande (
    numCmd  INT,
    refProd VARCHAR(10),
    qteCmd  INT NOT NULL,
    CONSTRAINT pk_ligne    PRIMARY KEY (numCmd, refProd),
    CONSTRAINT chk_qte_cmd CHECK (qteCmd > 0),
    CONSTRAINT fk_lig_cmd  FOREIGN KEY (numCmd)
        REFERENCES Commande(numCmd)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_lig_prod FOREIGN KEY (refProd)
        REFERENCES Produit(refProd)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ----------------------------------------------------------------------------
-- Données de la séance 5 (identifiants explicites : état exact reproductible)
-- ----------------------------------------------------------------------------

INSERT INTO Client (idClt, nom, prenom, ville, tel, dateInscr, email) VALUES
(1, 'Ben Salem', 'Sami',    'Sousse',   '22451200', '2025-09-12', 'sami.bensalem@exemple.tn'),
(2, 'Trabelsi',  'Ines',    'Tunis',    '55890123', '2025-10-03', 'ines.trabelsi@exemple.tn'),
(3, 'Khelifi',   'Mehdi',   'Sfax',     '98741258', '2025-11-20', 'mehdi.khelifi@exemple.tn'),
(4, 'Mansouri',  'Aya',     'Sousse',   NULL,       '2026-01-15', 'aya.mansouri@exemple.tn'),
(5, 'Jaziri',    'Yassine', 'Monastir', '29654321', '2026-02-08', 'yassine.jaziri@exemple.tn'),
(6, 'Bouazizi',  'Nour',    'Tunis',    '50112233', '2026-03-10', 'nour.bouazizi@exemple.tn');

INSERT INTO Produit (refProd, designation, categorie, prixUnit, qteStock) VALUES
('P01', 'PC Portable Lenovo ThinkPad E15', 'Ordinateur',   2450.000,  8),
('P02', 'PC Portable Dell Inspiron 15',    'Ordinateur',   1890.000,  5),
('P03', 'Souris sans fil Logitech M185',   'Accessoire',     45.500, 35),
('P04', 'Clavier mécanique RGB',           'Accessoire',    165.000, 14),
('P05', 'Disque SSD NVMe 1 To',            'Stockage',      230.000, 20),
('P06', 'Clé USB 3.2 128 Go',              'Stockage',       38.000,  0),
('P07', 'Écran 24 pouces Full HD IPS',     'Périphérique',  480.000, 10),
('P08', 'Imprimante Jet d encre Wi-Fi',    'Périphérique',  520.000,  4);

INSERT INTO Commande (numCmd, dateCmd, idClt) VALUES
(1, '2026-01-20', 1),
(2, '2026-02-05', 2),
(3, '2026-02-14', 1),
(4, '2026-03-02', 3),
(5, '2026-03-18', 4),
(6, '2026-04-04', 5);

INSERT INTO LigneCommande (numCmd, refProd, qteCmd) VALUES
(1, 'P01', 1), (1, 'P03', 2),
(2, 'P02', 1), (2, 'P05', 1), (2, 'P07', 2),
(3, 'P04', 1), (3, 'P05', 2),
(4, 'P08', 1), (4, 'P03', 3),
(5, 'P01', 1), (5, 'P07', 1),
(6, 'P04', 2), (6, 'P03', 1);
