-- ============================================
-- Script d'insertion de données de test
-- Base de données: clientservicedb
-- Table: client
-- ============================================

USE clientservicedb;

-- Vider la table (optionnel - décommenter si nécessaire)
-- TRUNCATE TABLE client;

-- Insertion de clients de test
INSERT INTO client (nom, age) VALUES
('Ahmed Benali', 28.0),
('Fatima Zahra', 35.0),
('Mohammed Alami', 42.0),
('Salma Idrissi', 31.0),
('Youssef Tazi', 45.0),
('Amina Benjelloun', 29.0),
('Karim El Fassi', 38.0),
('Nadia Chraibi', 33.0),
('Omar Lahlou', 50.0),
('Zineb Berrada', 27.0);

-- Vérifier les données insérées
SELECT * FROM client;

-- Afficher le nombre de clients
SELECT COUNT(*) as 'Nombre de clients' FROM client;
