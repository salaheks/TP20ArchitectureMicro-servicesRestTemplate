-- ============================================
-- Script d'insertion de données de test
-- Base de données: carservicedb
-- Table: car
-- ============================================

USE carservicedb;

-- Vider la table (optionnel - décommenter si nécessaire)
-- TRUNCATE TABLE car;

-- Insertion de voitures de test
-- IMPORTANT: Les client_id doivent correspondre aux IDs des clients dans clientservicedb

INSERT INTO car (brand, model, matricule, client_id) VALUES
-- Voitures pour le client 1 (Ahmed Benali)
('Toyota', 'Corolla', 'A-12345-B', 1),
('Honda', 'Civic', 'A-67890-C', 1),

-- Voitures pour le client 2 (Fatima Zahra)
('Mercedes', 'Classe C', 'B-11111-D', 2),

-- Voitures pour le client 3 (Mohammed Alami)
('BMW', 'Serie 3', 'C-22222-E', 3),
('Audi', 'A4', 'C-33333-F', 3),
('Volkswagen', 'Golf', 'C-44444-G', 3),

-- Voitures pour le client 4 (Salma Idrissi)
('Renault', 'Clio', 'D-55555-H', 4),

-- Voitures pour le client 5 (Youssef Tazi)
('Peugeot', '308', 'E-66666-I', 5),
('Citroen', 'C4', 'E-77777-J', 5),

-- Voitures pour le client 6 (Amina Benjelloun)
('Ford', 'Focus', 'F-88888-K', 6),

-- Voitures pour le client 7 (Karim El Fassi)
('Nissan', 'Qashqai', 'G-99999-L', 7),
('Mazda', 'CX-5', 'G-10101-M', 7),

-- Voitures pour le client 8 (Nadia Chraibi)
('Hyundai', 'Tucson', 'H-20202-N', 8),

-- Voitures pour le client 9 (Omar Lahlou)
('Kia', 'Sportage', 'I-30303-O', 9),

-- Voitures pour le client 10 (Zineb Berrada)
('Dacia', 'Duster', 'J-40404-P', 10),
('Seat', 'Ibiza', 'J-50505-Q', 10);

-- Vérifier les données insérées
SELECT * FROM car;

-- Afficher le nombre de voitures
SELECT COUNT(*) as 'Nombre de voitures' FROM car;

-- Afficher les voitures par client
SELECT client_id, COUNT(*) as 'Nombre de voitures' 
FROM car 
GROUP BY client_id 
ORDER BY client_id;

-- Afficher toutes les informations (avec jointure simulée)
SELECT 
    car.id as 'ID Voiture',
    car.brand as 'Marque',
    car.model as 'Modèle',
    car.matricule as 'Matricule',
    car.client_id as 'ID Client'
FROM car
ORDER BY car.client_id, car.id;
