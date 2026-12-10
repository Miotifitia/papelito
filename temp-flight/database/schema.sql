
-- =====================================================
-- PAPELITO - SCHEMA DE LA BASE DE DONNEES
-- SGBD : SQLite
-- =====================================================

PRAGMA foreign_keys = ON;

-- =====================================================
-- 1. TABLE UTILISATEUR
-- Comptes des employés et gestionnaires
-- =====================================================

CREATE TABLE IF NOT EXISTS utilisateur (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    mot_de_passe TEXT NOT NULL,
    role TEXT NOT NULL
        CHECK (role IN ('utilisateur', 'gestionnaire', 'administrateur')),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 2. TABLE CLIENT
-- Seuls les clients enregistrés peuvent commander
-- =====================================================

CREATE TABLE IF NOT EXISTS client (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    telephone TEXT,
    email TEXT,
    adresse TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 3. TABLE CATEGORIE
-- =====================================================

CREATE TABLE IF NOT EXISTS categorie (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL UNIQUE,
    description TEXT
);

-- =====================================================
-- 4. TABLE PRODUIT
-- Le prix est enregistré en Ariary (nombre entier)
-- Le stock ne peut pas être négatif
-- =====================================================

CREATE TABLE IF NOT EXISTS produit (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    categorie_id INTEGER NOT NULL,
    nom TEXT NOT NULL,
    description TEXT,
    prix INTEGER NOT NULL CHECK (prix >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (categorie_id)
        REFERENCES categorie(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =====================================================
-- 5. TABLE COMMANDE
-- Chaque commande appartient à un client existant
-- et est enregistrée par un utilisateur
-- =====================================================

CREATE TABLE IF NOT EXISTS commande (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    client_id INTEGER NOT NULL,
    utilisateur_id INTEGER NOT NULL,
    date_commande TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    statut TEXT NOT NULL DEFAULT 'en_attente'
        CHECK (statut IN ('en_attente', 'validee', 'annulee')),
    date_validation TEXT,

    FOREIGN KEY (client_id)
        REFERENCES client(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    FOREIGN KEY (utilisateur_id)
        REFERENCES utilisateur(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =====================================================
-- 6. TABLE LIGNE_COMMANDE
-- Chaque ligne correspond à un produit commandé
-- On conserve le prix au moment de la commande
-- =====================================================

CREATE TABLE IF NOT EXISTS ligne_commande (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    commande_id INTEGER NOT NULL,
    produit_id INTEGER NOT NULL,
    quantite INTEGER NOT NULL CHECK (quantite > 0),
    prix_unitaire INTEGER NOT NULL CHECK (prix_unitaire >= 0),

    FOREIGN KEY (commande_id)
        REFERENCES commande(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    FOREIGN KEY (produit_id)
        REFERENCES produit(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    UNIQUE (commande_id, produit_id)
);

-- =====================================================
-- 7. INDEX POUR AMELIORER LES RECHERCHES
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_produit_categorie
ON produit(categorie_id);

CREATE INDEX IF NOT EXISTS idx_commande_client
ON commande(client_id);

CREATE INDEX IF NOT EXISTS idx_commande_utilisateur
ON commande(utilisateur_id);

CREATE INDEX IF NOT EXISTS idx_commande_statut
ON commande(statut);

CREATE INDEX IF NOT EXISTS idx_ligne_commande_commande
ON ligne_commande(commande_id);

CREATE INDEX IF NOT EXISTS idx_ligne_commande_produit
ON ligne_commande(produit_id);
