-- ============================================
-- Script complet d'insertion de données
-- Exécute les insertions dans l'ordre correct
-- ============================================

-- ÉTAPE 1: Insérer les clients d'abord
USE clientservicedb;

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

SELECT 'Clients insérés avec succès!' as 'Statut';
SELECT * FROM client;

-- ÉTAPE 2: Insérer les voitures ensuite
USE carservicedb;

INSERT INTO car (brand, model, matricule, client_id) VALUES
-- Client 1: Ahmed Benali (2 voitures)
('Toyota', 'Corolla', 'A-12345-B', 1),
('Honda', 'Civic', 'A-67890-C', 1),

-- Client 2: Fatima Zahra (1 voiture)
('Mercedes', 'Classe C', 'B-11111-D', 2),

-- Client 3: Mohammed Alami (3 voitures)
('BMW', 'Serie 3', 'C-22222-E', 3),
('Audi', 'A4', 'C-33333-F', 3),
('Volkswagen', 'Golf', 'C-44444-G', 3),

-- Client 4: Salma Idrissi (1 voiture)
('Renault', 'Clio', 'D-55555-H', 4),

-- Client 5: Youssef Tazi (2 voitures)
('Peugeot', '308', 'E-66666-I', 5),
('Citroen', 'C4', 'E-77777-J', 5),

-- Client 6: Amina Benjelloun (1 voiture)
('Ford', 'Focus', 'F-88888-K', 6),

-- Client 7: Karim El Fassi (2 voitures)
('Nissan', 'Qashqai', 'G-99999-L', 7),
('Mazda', 'CX-5', 'G-10101-M', 7),

-- Client 8: Nadia Chraibi (1 voiture)
('Hyundai', 'Tucson', 'H-20202-N', 8),

-- Client 9: Omar Lahlou (1 voiture)
('Kia', 'Sportage', 'I-30303-O', 9),

-- Client 10: Zineb Berrada (2 voitures)
('Dacia', 'Duster', 'J-40404-P', 10),
('Seat', 'Ibiza', 'J-50505-Q', 10);

SELECT 'Voitures insérées avec succès!' as 'Statut';
SELECT * FROM car;

-- RÉSUMÉ
SELECT '=== RÉSUMÉ DES DONNÉES ===' as '';
SELECT COUNT(*) as 'Total Clients' FROM clientservicedb.client;
SELECT COUNT(*) as 'Total Voitures' FROM carservicedb.car;
